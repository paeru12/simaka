<?php

namespace App\Console\Commands;

use App\Models\Absensi;
use App\Models\Jadwal;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Console\Scheduling\Schedule;

#[Schedule(every: '5 minutes')]
class GenerateAlphaAttendance extends Command
{
    protected $signature = 'absensi:generate-alpha-jadwal';

    protected $description = 'Alpha mapel otomatis berdasarkan jadwal';

    public function handle()
    {
        $timezone = config('sekolah.timezone');

        $today = Carbon::today($timezone);

        $now = Carbon::now($timezone);

        /*
        |--------------------------------------------------------------------------
        | Cek Hari Libur
        |--------------------------------------------------------------------------
        */
        $libur = cekHariLibur($today);

        // if ($libur['libur']) {

        //     $this->info("⏭ Hari ini libur ({$libur['nama']}), Alpha Mapel dilewati.");

        //     return Command::SUCCESS;
        // }

        $hariIni = ucfirst($today->locale('id')->dayName);

        $jadwals = Jadwal::where('hari', $hariIni)->get();

        $count = 0;

        foreach ($jadwals as $jadwal) {

            /*
            |--------------------------------------------------------------------------
            | Batas Alpha
            |--------------------------------------------------------------------------
            */
            $batasAlpha = Carbon::parse($jadwal->jam_selesai, $timezone)
                ->addMinutes(
                    config('sekolah.absensi.batas_alpha_menit')
                );

            if ($now->lt($batasAlpha)) {
                continue;
            }

            /*
            |--------------------------------------------------------------------------
            | Sudah Absen
            |--------------------------------------------------------------------------
            */
            $absensiExists = Absensi::where('jadwal_id', $jadwal->id)
                ->whereDate('tanggal', $today)
                ->exists();

            if ($absensiExists) {
                continue;
            }

            /*
            |--------------------------------------------------------------------------
            | Generate Alpha
            |--------------------------------------------------------------------------
            */
            Absensi::create([

                'jadwal_id' => $jadwal->id,

                'mapel_id' => $jadwal->mapel_id,

                'guru_id' => $jadwal->guru_id,

                'tanggal' => $today->toDateString(),

                'jam_absen' => $now->format('H:i:s'),

                'status' => 'Alpha',

                'keterangan' => 'Tidak hadir sesuai jadwal, Alpha otomatis oleh sistem.',

                'foto' => 'assets/img/blank.jpg',

            ]);

            $count++;
        }

        $this->info("✅ {$count} Alpha mapel berhasil dibuat.");

        return Command::SUCCESS;
    }
}
