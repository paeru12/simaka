<?php

use App\Models\HariLibur;
use Carbon\Carbon;

if (!function_exists('formatHariLibur')) {

    function formatHariLibur($mulai, $selesai = null)
    {
        if (!$mulai) {
            return '-';
        }

        $start = \Carbon\Carbon::parse($mulai);
        $end = $selesai
            ? \Carbon\Carbon::parse($selesai)
            : $start->copy();

        // 1 hari
        if ($start->isSameDay($end)) {
            return $start->translatedFormat('d F Y');
        }

        // Bulan & tahun sama
        if (
            $start->month === $end->month &&
            $start->year === $end->year
        ) {
            return $start->format('d')
                . '–'
                . $end->format('d')
                . ' '
                . $start->translatedFormat('F Y');
        }

        // Tahun sama
        if ($start->year === $end->year) {
            return $start->translatedFormat('d F')
                . ' – '
                . $end->translatedFormat('d F Y');
        }

        // Tahun berbeda
        return $start->translatedFormat('d F Y')
            . ' – '
            . $end->translatedFormat('d F Y');
    }

    if (!function_exists('cekHariLibur')) {

        function cekHariLibur($tanggal = null): array
        {
            $tanggal = $tanggal
                ? Carbon::parse($tanggal)
                : now();

            $hariKerja = config('sekolah.hari_kerja', []);

            if (!in_array($tanggal->dayOfWeek, $hariKerja)) {

                return [
                    'libur' => true,
                    'nama' => $tanggal->translatedFormat('l'),
                    'jenis' => 'HARI_LIBUR',
                    'data' => null,
                ];
            }

            $hariLibur = HariLibur::where('aktif', true)
                ->whereDate('tanggal_mulai', '<=', $tanggal->toDateString())
                ->whereDate('tanggal_selesai', '>=', $tanggal->toDateString())
                ->first();

            if ($hariLibur) {

                return [
                    'libur' => true,
                    'nama' => $hariLibur->nama,
                    'jenis' => $hariLibur->jenis,
                    'data' => $hariLibur,
                ];
            }

            return [
                'libur' => false,
                'nama' => null,
                'jenis' => null,
                'data' => null,
            ];
        }
    }
}
