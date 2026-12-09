<?php

namespace App\Console\Commands;

use App\Models\HariLibur;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;

class SyncHariLiburNager extends Command
{
    /**
     * php artisan hari-libur:sync
     * php artisan hari-libur:sync 2027
     */
    protected $signature = 'hari-libur:sync {tahun?}';

    protected $description = 'Sinkronisasi Hari Libur Nasional dari Nager.Date';

    public function handle()
    {
        $tahun = $this->argument('tahun') ?? now()->year;

        $url = "https://date.nager.at/api/v3/PublicHolidays/{$tahun}/ID";

        try {

            $response = Http::timeout(30)->get($url);

            if (!$response->successful()) {

                $this->error("Gagal mengambil data dari Nager.Date.");

                return Command::FAILURE;
            }

            $holidays = $response->json();

            if (empty($holidays)) {

                $this->warn("Tidak ada data hari libur yang diterima.");

                return Command::SUCCESS;
            }

            $jumlahTambah = 0;
            $jumlahSudahAda = 0;

            foreach ($holidays as $holiday) {

                $exists = HariLibur::where([
                    'nama' => $holiday['localName'],
                    'tanggal_mulai' => $holiday['date'],
                    'tanggal_selesai' => $holiday['date'],
                    'sumber' => 'NAGER'
                ])->exists();

                if ($exists) {
                    $jumlahSudahAda++;
                    continue;
                }

                HariLibur::create([

                    'nama' => $holiday['localName'],

                    'tanggal_mulai' => $holiday['date'],

                    'tanggal_selesai' => $holiday['date'],

                    'jenis' => 'NASIONAL',

                    'sumber' => 'NAGER',

                    'aktif' => true,

                ]);

                $jumlahTambah++;
            }

            $this->info("Sinkronisasi Hari Libur Nasional Tahun {$tahun} Selesai.");
            $this->line("Data baru          : {$jumlahTambah}");
            $this->line("Sudah tersedia     : {$jumlahSudahAda}");
            $this->line("Total API Nager    : " . count($holidays));

            return Command::SUCCESS;
        } catch (\Throwable $e) {

            $this->error("Terjadi kesalahan.");

            $this->error($e->getMessage());

            return Command::FAILURE;
        }
    }
}
