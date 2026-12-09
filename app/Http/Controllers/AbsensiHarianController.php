<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\AbsensiHarian;
use App\Models\Guru;
use App\Models\Setting;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Carbon;
use Intervention\Image\ImageManager;

class AbsensiHarianController extends Controller
{
    public function index()
    {
        $user = Auth::user();

        $absen = AbsensiHarian::where('guru_id', $user->guru_id)
            ->whereDate(
                'tanggal',
                Carbon::now(config('sekolah.timezone'))->toDateString()
            )
            ->latest()
            ->first();

        return view('absenh', compact('absen'));
    }

    public function data(Request $request)
    {
        $user = Auth::user();

        $query = AbsensiHarian::with([
            'guru',
            'guru.jabatan'
        ])->latest('tanggal');

        if ($user->jabatan->jabatan !== 'admin') {
            $query->where('guru_id', $user->guru_id);
        }

        if ($request->filled('search')) {

            $search = $request->search;

            $query->where(function ($q) use ($search) {

                $q->where('status', 'like', "%{$search}%")
                    ->orWhere('tanggal', 'like', "%{$search}%")
                    ->orWhereHas('guru', function ($guru) use ($search) {

                        $guru->where('nama', 'like', "%{$search}%");
                    });
            });
        }

        if ($request->filled('bulan') && $request->filled('tahun')) {

            $query->whereMonth('tanggal', $request->bulan)
                ->whereYear('tanggal', $request->tahun);
        }

        return response()->json(
            $query->paginate(10)
        );
    }

    public function izinStore(Request $request)
    {
        
        $request->validate([

            'tanggal' => 'required|date',

            'status' => 'required|in:Izin,Sakit',

            'foto' => 'required|image|max:2048',

            'keterangan' => 'required|string',

        ]);

        if ($response = $this->validasiHariLibur(
            Carbon::parse(
                $request->tanggal,
                config('sekolah.timezone')
            )
        )) {
            return $response;
        }

        $user = Auth::user();

        try {

            $exists = AbsensiHarian::where('guru_id', $user->guru_id)
                ->whereDate('tanggal', $request->tanggal)
                ->exists();

            if ($exists) {

                return response()->json([

                    'success' => false,

                    'message' => 'Absensi pada tanggal tersebut sudah ada.'

                ], 422);
            }

            $fotoPath = null;

            if ($request->hasFile('foto')) {

                $fotoPath = $this->uploadFoto(
                    $request->file('foto')
                );
            }

            AbsensiHarian::create([

                'guru_id' => $user->guru_id,

                'tanggal' => $request->tanggal,

                'status' => $request->status,

                'foto' => $fotoPath,

                'keterangan' => $request->keterangan,

            ]);

            return response()->json([

                'success' => true,

                'message' => 'Pengajuan izin berhasil dikirim.'

            ]);
        } catch (\Throwable $th) {

            return response()->json([

                'success' => false,

                'message' => $th->getMessage()

            ], 500);
        }
    }

    private function validasiHariLibur(
        Carbon $tanggal
    ): ?\Illuminate\Http\JsonResponse {
        $libur = cekHariLibur($tanggal);

        if ($libur['libur']) {

            return response()->json([

                'success' => false,

                'message' => "Hari ini merupakan hari libur ({$libur['nama']})."

            ], 422);
        }

        return null;
    }

    private function validasiWifiSekolah(
        string $ip
    ): ?\Illuminate\Http\JsonResponse {
        $ipPrefix = Setting::where('key', 'alamat_ip')->value('value');

        if (!str_starts_with($ip, $ipPrefix)) {

            return response()->json([

                'status' => 'error',

                'message' => 'Anda harus terhubung ke WiFi sekolah!'

            ], 403);
        }

        return null;
    }

    public function validateScanGuru(Request $request)
    {
        $request->validate([
            'token'  => 'required|string',
            'ip_lan' => 'required|string',
        ]);

        if ($response = $this->validasiWifiSekolah($request->ip_lan)) {
            return $response;
        }

        $now = Carbon::now(config('sekolah.timezone'));

        if ($response = $this->validasiHariLibur($now)) {
            return $response;
        }

        $result = $this->getQrGuruAktif($request->token);

        if (!$result['success']) {
            return $result['response'];
        }

        $guru = $result['guru'];

        if (Auth::user()->guru_id !== $guru->id) {
            return response()->json([
                'status' => 'error',
                'message' => 'QR ini bukan milik Anda.'
            ], 403);
        }

        return response()->json([
            'status' => 'ok',
            'guru' => [
                'id'   => $guru->id,
                'nama' => $guru->nama,
                'nik'  => $guru->nik,
            ]
        ]);
    }

    public function absenDatang(Request $request)
    {
        if (!$request->qr_token) {

            return response()->json([
                'status' => 'error',
                'message' => 'QR tidak terbaca!'
            ], 422);
        }

        if (!$request->foto) {

            return response()->json([
                'status' => 'error',
                'message' => 'Foto wajib diambil!'
            ], 422);
        }

        $now = Carbon::now(config('sekolah.timezone'));

        if ($response = $this->validasiHariLibur($now)) {
            return $response;
        }

        $today = $now->toDateString();
        $result = $this->getQrGuruAktif($request->qr_token);

        if (!$result['success']) {
            return $result['response'];
        }

        $guru = $result['guru'];

        if ($guru->id !== Auth::user()->guru_id) {
            return response()->json([
                'status' => 'error',
                'message' => 'QR bukan milik Anda.'
            ], 403);
        }
        
        $absensi = AbsensiHarian::firstOrNew([
            'guru_id' => Auth::user()->guru_id,
            'tanggal' => $today,
        ]);

        if ($absensi->jam_datang) {

            return response()->json([
                'status' => 'error',
                'message' => 'Anda sudah absen datang hari ini!'
            ], 409);
        }

        if ($request->hasFile('foto')) {

            $file = $request->file('foto');

            $filename = time() . '_' . uniqid() . '.jpg';

            $path = 'uploads/absensi_harian/' . $filename;

            $file->move(public_path('uploads/absensi_harian'), $filename);

            $absensi->foto = $path;
        } elseif (str_starts_with($request->foto, 'data:image')) {

            $raw = base64_decode(explode(',', $request->foto)[1]);

            $filename = time() . '_' . uniqid() . '.jpg';

            $path = 'uploads/absensi_harian/' . $filename;

            file_put_contents(public_path($path), $raw);

            $absensi->foto = $path;
        }

        $absensi->jam_datang = $now->toTimeString();

        $absensi->status = 'Hadir';

        $absensi->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Absen datang berhasil!'
        ]);
    }

    public function absenPulang(Request $request)
    {
        $now = Carbon::now(config('sekolah.timezone'));

        if ($response = $this->validasiHariLibur($now)) {
            return $response;
        }

        $today = $now->toDateString();

        $absensi = AbsensiHarian::where('guru_id', Auth::user()->guru_id)
            ->whereDate('tanggal', $today)
            ->first();

        if (!$absensi || !$absensi->jam_datang) {

            return response()->json([
                'success' => false,
                'message' => 'Anda belum absen datang.'
            ]);
        }

        if ($absensi->jam_pulang) {

            return response()->json([
                'success' => false,
                'message' => 'Anda sudah absen pulang.'
            ]);
        }

        $absensi->jam_pulang = $now->toTimeString();

        $absensi->save();

        return response()->json([
            'success' => true,
            'message' => 'Absen pulang berhasil.'
        ]);
    }

    function destroy($id)
    {
        try {
            $absensi = AbsensiHarian::findOrFail($id);
            if ($absensi->foto && $absensi->foto !== 'assets/img/blank.jpg' && file_exists(public_path($absensi->foto))) {
                unlink(public_path($absensi->foto));
            }
            $absensi->delete();

            return response()->json([
                'success' => true,
                'message' => "Absensi deleted successfully",
            ]);
        } catch (\Throwable $th) {
            return response()->json([
                'success' => false,
                'message' => "Error deleting absensi: " . $th->getMessage(),
            ]);
        }
    }

    private function getQrGuruAktif(string $guruId): array
    {
        $guru = Guru::find($guruId);

        if (!$guru) {
            return [
                'success' => false,
                'response' => response()->json([
                    'status' => 'error',
                    'message' => 'QR Guru tidak valid.'
                ], 422),
            ];
        }

        return [
            'success' => true,
            'guru' => $guru,
        ];
    }

    private function uploadFoto($file)
    {
        $manager = new ImageManager(new \Intervention\Image\Drivers\Gd\Driver());
        $resized = $manager->read($file->getPathname())->toJpeg(60);
        $imageName = time() . '_' . uniqid() . '.webp';
        $savePath = 'uploads/absensi_harian/' . $imageName;
        if (!file_exists(public_path('uploads/absensi_harian'))) {
            mkdir(public_path('uploads/absensi_harian'), 0777, true);
        }
        file_put_contents(public_path($savePath), (string) $resized);
        return $savePath;
    }
}
