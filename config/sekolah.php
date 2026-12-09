<?php

use Carbon\Carbon;

return [

    'timezone' => 'Asia/Jakarta',

    'hari_kerja' => [
        Carbon::MONDAY,
        Carbon::TUESDAY,
        Carbon::WEDNESDAY,
        Carbon::THURSDAY,
        Carbon::FRIDAY,
        Carbon::SATURDAY,
        Carbon::SUNDAY,
    ],

    'absensi' => [
        'batas_alpha_menit' => 15,
        'toleransi_terlambat_menit' => 10,
    ],

];
