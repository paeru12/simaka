<?php

namespace App\Http\Controllers;

use SimpleSoftwareIO\QrCode\Facades\QrCode;
use App\Models\Guru;
use App\Models\Setting;
use Barryvdh\DomPDF\Facade\Pdf;

class QrGuruController extends Controller
{

    public function downloadQR($id)
    {
        $guru = Guru::with('jabatan')->findOrFail($id);
        $payload = $guru->id;
        $svg = QrCode::format('svg')
            ->size(350)
            ->errorCorrection('H')
            ->generate($payload);

        $qr = 'data:image/svg+xml;base64,' . base64_encode($svg);

        $setting = Setting::all();

        $logo = optional(
            $setting->where('key', 'logo')->first()
        )->value;

        $appName = optional(
            $setting->where('key', 'nama')->first()
        )->value;

        $width  = 70 * 2.83465;
        $height = 105 * 2.83465;

        $pdf = Pdf::loadView('pdf.qr-guru', [
            'nama'    => $guru->nama,
            'jabatan' => optional($guru->jabatan)->jabatan,
            'nik'     => $guru->nik,
            'foto'    => $guru->foto,
            'qr'      => $qr,
            'logo'    => $logo,
            'appName' => $appName
        ])->setPaper([0, 0, $width, $height], 'portrait');

        return $pdf->download("ID-CARD-{$guru->jabatan->jabatan}-{$guru->nama}.pdf");
    }
}