<?php

namespace App\Console\Commands;

use App\Models\AbsensiHarian;
use App\Models\Guru;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Console\Scheduling\Schedule;

#[Schedule(dailyAt: '20:00')]
class GenerateAlphaHarian extends Command
{
    protected $signature = 'absensi:generate-alpha-harian';

    protected $description = 'Buat otomatis Alpha harian jika guru tidak absen sama sekali';

    public function handle()
    {
        $timezone = config('sekolah.timezone');

        $today = Carbon::today($timezone);

        $now = Carbon::now($timezone)->format('H:i:s');

        /*
        |--------------------------------------------------------------------------
        | Cek Hari Libur
        |--------------------------------------------------------------------------
        */
        $libur = cekHariLibur($today);

        if ($libur['libur']) {

            $this->info("⏭ Hari ini libur ({$libur['nama']}), Alpha Harian dilewati.");

            return Command::SUCCESS;
        }

        $gurus = Guru::with([
            'jadwals',
            'jabatan'
        ])->get();

        $count = 0;

        foreach ($gurus as $guru) {

            /*
            |--------------------------------------------------------------------------
            | Sudah memiliki absensi hari ini
            |--------------------------------------------------------------------------
            */
            $exists = AbsensiHarian::where('guru_id', $guru->id)
                ->whereDate('tanggal', $today)
                ->exists();

            if ($exists) {
                continue;
            }

            $jabatan = strtolower(optional($guru->jabatan)->jabatan);

            $buatAlpha = false;

            /*
            |--------------------------------------------------------------------------
            | Guru
            |--------------------------------------------------------------------------
            */
            if ($jabatan === 'guru') {

                $hariIni = ucfirst($today->translatedFormat('l'));

                $adaJadwal = $guru->jadwals()
                    ->where('hari', $hariIni)
                    ->exists();

                if ($adaJadwal) {

                    $buatAlpha = true;
                }
            }

            /*
            |--------------------------------------------------------------------------
            | Admin / TU / Kepala Sekolah / Staff
            |--------------------------------------------------------------------------
            */ else {

                $buatAlpha = true;
            }

            if (!$buatAlpha) {
                continue;
            }

            AbsensiHarian::create([

                'guru_id' => $guru->id,

                'tanggal' => $today->toDateString(),

                'jam_absen' => $now,

                'status' => 'Alpha',

                'keterangan' => 'Tidak absen hari ini, otomatis Alpha oleh sistem.',

                'foto' => 'assets/img/blank.jpg',

            ]);

            $count++;
        }

        $this->info("✅ {$count} absensi harian Alpha berhasil dibuat.");

        return Command::SUCCESS;
    }
}
