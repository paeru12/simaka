<?php

namespace App\Http\Controllers;

use App\Models\Absensi;
use App\Models\Guru;
use App\Models\Potongan;
use App\Models\Setting;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class gajiansController extends Controller
{
    public function index()
    {
        $guru = Guru::all();
        return view('gaji', compact('guru'));
    }

    public function indexAll()
    {
        return view('gajiall');
    }

    /**
     * Honor mengajar per JP
     */
    private function getHonorMengajar()
    {
        return (int) preg_replace(
            '/[^0-9]/',
            '',
            Setting::where('key', 'gaji_mengajar')->value('value') ?? 0
        );
    }

    /**
     * Total seluruh potongan
     */
    private function getTotalPotongan()
    {
        return Potongan::sum('jumlah_potongan');
    }

    /**
     * Filter Gaji Bulanan
     */
    public function filter(Request $request)
    {
        try {

            $bulan = $request->bulan;
            $tahun = $request->tahun;
            $search = $request->search;

            $honorPerJP = $this->getHonorMengajar();
            $totalPotongan = $this->getTotalPotongan();

            $query = Guru::query()
                ->with('jabatan')
                ->when($search, function ($q) use ($search) {
                    $q->where('nama', 'like', "%{$search}%");
                });

            if (Auth::user()->jabatan->jabatan !== 'admin') {
                $query->where('id', Auth::user()->guru->id);
            }

            $gurus = $query->paginate(10);

            $gurus->getCollection()->transform(function ($guru) use (
                $bulan,
                $tahun,
                $honorPerJP,
                $totalPotongan
            ) {

                /**
                 * ================================
                 * ABSENSI HARIAN
                 * ================================
                 */

                $hadirHarian = DB::table('absensi_harians')
                    ->where('guru_id', $guru->id)
                    ->whereMonth('tanggal', $bulan)
                    ->whereYear('tanggal', $tahun)
                    ->where('status', 'Hadir')
                    ->count();

                /**
                 * ================================
                 * ABSENSI MAPEL
                 * ================================
                 */

                $absensiMapel = Absensi::with('jadwal')
                    ->where('guru_id', $guru->id)
                    ->whereMonth('tanggal', $bulan)
                    ->whereYear('tanggal', $tahun)
                    ->where('status', 'Hadir')
                    ->get();
                /**
                 * ================================
                 * TOTAL JP MENGAJAR
                 * ================================
                 */

                $totalJP = $absensiMapel->sum(function ($item) {
                    return optional($item->jadwal)->total_jam ?? 0;
                });

                /**
                 * ================================
                 * GAJI POKOK
                 * Berdasarkan hadir harian
                 * ================================
                 */

                $gapok = $hadirHarian * ($guru->jabatan->nominal_gaji ?? 0);

                /**
                 * ================================
                 * HONOR MENGAJAR
                 * Berdasarkan total JP
                 * ================================
                 */

                $honorMengajar = $totalJP * $honorPerJP;

                /**
                 * ================================
                 * TOTAL GAJI
                 * ================================
                 */

                $pendapatan = $gapok + $honorMengajar;

                $totalPotongan = $pendapatan > 0
                    ? $this->getTotalPotongan()
                    : 0;

                $totalGaji = $pendapatan - $totalPotongan;

                return [
                    'guru_id' => $guru->id,
                    'nama' => $guru->nama,
                    'jabatan' => $guru->jabatan->jabatan ?? '-',

                    // Presensi
                    'total_hadir' => $hadirHarian,
                    'total_jp' => $totalJP,

                    // Gaji
                    'gapok' => $gapok,
                    'honor_mengajar' => $honorMengajar,
                    'potongan' => $totalPotongan,
                    'total_gaji' => $totalGaji,
                ];
            });

            return response()->json($gurus);
        } catch (\Throwable $e) {

            return response()->json([
                'message' => $e->getMessage()
            ], 500);
        }
    }

    public function filterAll(Request $request)
    {
        try {

            $tahun = $request->tahun;

            $honorPerJP = $this->getHonorMengajar();
            $totalPotongan = $this->getTotalPotongan();

            $query = Guru::query()->with('jabatan');

            if (Auth::user()->jabatan->jabatan !== 'admin') {
                $query->where('id', Auth::user()->guru->id);
            }

            $gurus = $query->get();

            $bulanNames = [
                1 => 'Januari',
                2 => 'Februari',
                3 => 'Maret',
                4 => 'April',
                5 => 'Mei',
                6 => 'Juni',
                7 => 'Juli',
                8 => 'Agustus',
                9 => 'September',
                10 => 'Oktober',
                11 => 'November',
                12 => 'Desember',
            ];

            $result = collect();

            foreach ($gurus as $guru) {

                for ($bulan = 1; $bulan <= 12; $bulan++) {

                    /**
                     * ============================
                     * HADIR HARIAN
                     * ============================
                     */
                    $hadirHarian = DB::table('absensi_harians')
                        ->where('guru_id', $guru->id)
                        ->whereYear('tanggal', $tahun)
                        ->whereMonth('tanggal', $bulan)
                        ->where('status', 'Hadir')
                        ->count();

                    /**
                     * ============================
                     * ABSENSI MAPEL
                     * ============================
                     */
                    $absensiMapel = Absensi::with('jadwal')
                        ->where('guru_id', $guru->id)
                        ->whereYear('tanggal', $tahun)
                        ->whereMonth('tanggal', $bulan)
                        ->where('status', 'Hadir')
                        ->get();

                    /**
                     * ============================
                     * TOTAL JP
                     * ============================
                     */
                    $totalJP = $absensiMapel->sum(function ($item) {
                        return optional($item->jadwal)->total_jam ?? 0;
                    });

                    /**
                     * ============================
                     * PERHITUNGAN GAJI
                     * ============================
                     */
                    $gapok = $hadirHarian * ($guru->jabatan->nominal_gaji ?? 0);

                    $honorMengajar = $totalJP * $honorPerJP;

                    $pendapatan = $gapok + $honorMengajar;

                    $totalPotongan = $pendapatan > 0
                        ? $this->getTotalPotongan()
                        : 0;

                    $totalGaji = $pendapatan - $totalPotongan;

                    /**
                     * Jangan tampilkan bulan kosong
                     */
                    if ($hadirHarian == 0 && $totalJP == 0) {
                        continue;
                    }

                    $result->push([
                        'guru_id' => $guru->id,
                        'nama' => $guru->nama,
                        'jabatan' => $guru->jabatan->jabatan ?? '-',

                        'bulan_index' => $bulan,
                        'bulan' => $bulanNames[$bulan],

                        'total_hadir' => $hadirHarian,
                        'total_jp' => $totalJP,

                        'gapok' => $gapok,
                        'honor_mengajar' => $honorMengajar,
                        'potongan' => $totalPotongan,

                        'total_gaji' => $totalGaji,
                    ]);
                }
            }

            return response()->json($result);
        } catch (\Throwable $e) {

            return response()->json([
                'error' => $e->getMessage()
            ], 500);
        }
    }

    public function getDataGuru($id, $bulan, $tahun)
    {
        try {

            $guru = Guru::with('jabatan')->findOrFail($id);

            $jabatan = Guru::whereHas('jabatan', function ($q) {
                $q->where('jabatan', 'bendahara');
            })->first();

            $potongan = Potongan::all();

            $honorPerJP = $this->getHonorMengajar();

            /**
             * ======================================
             * HADIR HARIAN
             * ======================================
             */

            $hadirHarian = DB::table('absensi_harians')
                ->where('guru_id', $guru->id)
                ->whereMonth('tanggal', $bulan)
                ->whereYear('tanggal', $tahun)
                ->where('status', 'Hadir')
                ->count();

            /**
             * ======================================
             * ABSENSI MAPEL
             * ======================================
             */

            $absensi = Absensi::with([
                'mataPelajaran',
                'jadwal'
            ])
                ->where('guru_id', $guru->id)
                ->whereMonth('tanggal', $bulan)
                ->whereYear('tanggal', $tahun)
                ->where('status', 'Hadir')
                ->get();

            /**
             * ======================================
             * GROUP MAPEL
             * ======================================
             */

            $detailMapel = $absensi
                ->groupBy('mapel_id')
                ->map(function ($items) use ($honorPerJP) {

                    $mapel = $items->first()->mataPelajaran->nama_mapel;

                    $jp = optional($items->first()->jadwal)->total_jam ?? 0;

                    $hadir = $items->count();

                    $totalJP = $hadir * $jp;

                    $honor = $totalJP * $honorPerJP;

                    return (object) [

                        'mapel' => $mapel,

                        'jp' => $jp,

                        'hadir' => $hadir,

                        'total_jp' => $totalJP,

                        'honor' => $honor,

                    ];
                })
                ->values();

            /**
             * ======================================
             * PERHITUNGAN GAJI
             * ======================================
             */

            $gapok = $hadirHarian * ($guru->jabatan->nominal_gaji ?? 0);

            $totalJP = $detailMapel->sum('total_jp');

            $totalMengajar = $detailMapel->sum('honor');

            $totalPotongan = $potongan->sum('jumlah_potongan');
            $gajiKotor = $gapok + $totalMengajar;

            $totalPotongan = $gajiKotor > 0
                ? $potongan->sum('jumlah_potongan')
                : 0;

            $gajiBersih = $gajiKotor - $totalPotongan;

            $totalAkhir = $gapok + $totalMengajar - $totalPotongan;

            return view(
                'dgaji',
                compact(
                    'guru',
                    'jabatan',

                    'bulan',
                    'tahun',

                    'potongan',

                    'detailMapel',

                    'hadirHarian',

                    'honorPerJP',

                    'gapok',

                    'totalJP',

                    'totalMengajar',

                    'totalPotongan',
                    'gajiKotor',
                    'gajiBersih',

                    'totalAkhir'
                )
            );
        } catch (\Throwable $e) {

            return back()->with(
                'error',
                $e->getMessage()
            );
        }
    }
}
