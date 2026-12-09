<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Support\Carbon;
use Illuminate\Database\QueryException;
use App\Models\Absensi;
use App\Models\Jadwal;
use App\Models\Ruangan;
use App\Models\AbsensiHarian;
use Intervention\Image\ImageManager;
use Illuminate\Support\Facades\Auth;
use App\Models\Setting;

class absenqrController extends Controller
{
    function index()
    {
        return view('absensiqr');
    }
    public function scanKelas(Request $request)
    {

        $request->validate([
            'token' => 'required|string',
            'foto'  => 'required|image|max:4096',
            'ip_lan' => 'required|string',
            'lat'   => 'nullable|numeric',
            'lng'   => 'nullable|numeric',
        ]);

        if ($response = $this->validasiWifiSekolah($request->ip_lan)) {
            return $response;
        }

        $user = Auth::user();
        $now = Carbon::now(config('sekolah.timezone'));

        if ($response = $this->validasiHariLibur($now)) {
            return $response;
        }

        $tanggal = $now->toDateString();
        $result = $this->getJadwalAktif($request->token, $now);

        if (!$result['success']) {
            return $result['response'];
        }

        $jadwal = $result['jadwal'];
        $guruIdAktif = $jadwal->guru_id;
        if ($user->guru_id !== $guruIdAktif) {
            return response()->json(['message' => 'Anda bukan guru yang dijadwalkan pada pertemuan ini.'], 403);
        }
        $exists = Absensi::where('jadwal_id', $jadwal->id)
            ->whereDate('tanggal', $tanggal)
            ->exists();

        if ($exists) {
            return response()->json(['message' => 'Absensi untuk jadwal ini sudah tercatat.']);
        }
        if ($request->hasFile('foto')) {
            $fotoPath = $this->uploadFoto($request->file('foto'));
        }
        DB::beginTransaction();
        try {
            $absensi = Absensi::create([
                'id' => (string) Str::uuid(),
                'jadwal_id' => $jadwal->id,
                'mapel_id' => $jadwal->mapel_id,
                'guru_id' => $user->guru_id,
                'tanggal' => $tanggal,
                'jam_absen' => $now->format('H:i:s'),
                'status' => $this->hitungStatus($now, $jadwal->jam_selesai),
                'keterangan' => null,
                'foto' => $fotoPath,
            ]);
            DB::commit();
            return response()->json(['message' => 'Absensi tersimpan', 'data' => $absensi], 201);
        } catch (QueryException $e) {
            DB::rollBack();
            $isDuplicate = isset($e->errorInfo[1]) && $e->errorInfo[1] == 1062;
            if ($isDuplicate) {
                $existing = Absensi::where('jadwal_id', $jadwal->id)
                    ->whereDate('tanggal', $tanggal)
                    ->first();
                return response()->json(['message' => 'Absensi sudah tercatat (race condition terdeteksi).', 'data' => $existing]);
            }
            throw $e;
        }
    }

    private function hitungStatus($nowCarbon, $jamSelesaiString)
    {
        $jamSelesai = Carbon::createFromFormat(
            'H:i:s',
            $jamSelesaiString,
            config('sekolah.timezone')
        );

        $toleransiMenit = config('sekolah.absensi.toleransi_terlambat_menit');

        return $nowCarbon->lte(
            $jamSelesai->copy()->addMinutes($toleransiMenit)
        )
            ? 'Hadir'
            : 'Terlambat';
    }

    private function uploadFoto($file)
    {
        $manager = new ImageManager(new \Intervention\Image\Drivers\Gd\Driver());
        $resized = $manager->read($file->getPathname())->toJpeg(60);
        $imageName = time() . '_' . uniqid() . '.webp';
        $savePath = 'uploads/bukti/' . $imageName;
        if (!file_exists(public_path('uploads/bukti'))) {
            mkdir(public_path('uploads/bukti'), 0777, true);
        }
        file_put_contents(public_path($savePath), (string) $resized);
        return $savePath;
    }

    public function validateScan(Request $request)
    {
        $today = Carbon::now(config('sekolah.timezone'));

        $absen = AbsensiHarian::where('guru_id', Auth::user()->guru_id)
            ->whereDate('tanggal', $today->toDateString())
            ->first();

        if (!$absen) {
            return response()->json(['message' => 'Lakukan absen kehadiran hari ini']);
        }

        if (in_array($absen->status, ['Izin', 'Sakit'])) {

            return response()->json([
                'message' => "Anda absen {$absen->status} hari ini!"
            ]);
        }

        $request->validate([
            'token'  => 'required|string',
            'ip_lan' => 'required|string',
        ]);

        // Validasi IP LAN sekolah
        if ($response = $this->validasiWifiSekolah($request->ip_lan)) {
            return $response;
        }

        $user = Auth::user();
        $now = Carbon::now(config('sekolah.timezone'));
        if ($response = $this->validasiHariLibur($now)) {
            return $response;
        }
        $tanggal = $now->toDateString();

        $result = $this->getJadwalAktif($request->token, $now);

        if (!$result['success']) {
            return $result['response'];
        }

        $jadwal = $result['jadwal'];

        if ($user->guru_id !== $jadwal->guru_id) {
            return response()->json(['status' => 'error', 'message' => 'Anda bukan guru yang dijadwalkan pada pertemuan ini.'], 403);
        }

        $exists = Absensi::where('jadwal_id', $jadwal->id)->whereDate('tanggal', $tanggal)->exists();
        if ($exists) {
            return response()->json(['status' => 'warning', 'message' => 'Absensi untuk jadwal ini sudah tercatat.']);
        }
        $jam_mulai = Carbon::parse(
            $jadwal->jam_mulai,
            config('sekolah.timezone')
        )->format('H:i');

        $jam_selesai = Carbon::parse(
            $jadwal->jam_selesai,
            config('sekolah.timezone')
        )->format('H:i');

        return response()->json([
            'status' => 'ok',
            'message' => 'Jadwal valid',
            'jadwal' => [
                'mapel' => $jadwal->mataPelajaran->nama_mapel,
                'kelas' => $jadwal->kelas->kelas . ' ' . $jadwal->kelas->jurusan->nama . ' ' . $jadwal->kelas->rombel,
                'ruangan' => $jadwal->ruangan->nama,
                'jam_mulai' => $jam_mulai,
                'jam_selesai' => $jam_selesai,
            ]
        ]);
    }

    private function validasiHariLibur(Carbon $tanggal)
    {
        $libur = cekHariLibur($tanggal);

        if ($libur['libur']) {

            return response()->json([

                'message' => "Hari ini libur ({$libur['nama']}). Tidak dapat melakukan absensi."

            ], 422);
        }

        return null;
    }

    private function getJadwalAktif(string $ruanganId, Carbon $now): array
    {
        $time = $now->format('H:i:s');

        $ruangan = Ruangan::find($ruanganId);

        if (!$ruangan) {
            return [
                'success' => false,
                'response' => response()->json([
                    'message' => 'QR tidak valid.'
                ], 422),
            ];
        }

        $hari = $now->isoFormat('dddd');

        $jadwal = Jadwal::where('ruangan_id', $ruangan->id)
            ->where('hari', $hari)
            ->where('jam_mulai', '<=', $time)
            ->where('jam_selesai', '>=', $time)
            ->first();

        if (!$jadwal) {
            return [
                'success' => false,
                'response' => response()->json([
                    'message' => 'Tidak ada jadwal aktif untuk ruangan ini sekarang.'
                ], 422),
            ];
        }

        return [
            'success' => true,
            'ruangan' => $ruangan,
            'jadwal' => $jadwal,
        ];
    }

    private function validasiWifiSekolah(string $ip)
    {
        $ipPrefix = Setting::where('key', 'alamat_ip')->value('value');

        if (!str_starts_with($ip, $ipPrefix)) {

            return response()->json([
                'message' => 'Anda harus terhubung ke WiFi sekolah!'
            ], 403);
        }

        return null;
    }
}
