<?php

namespace App\Http\Controllers;

use SimpleSoftwareIO\QrCode\Facades\QrCode;
use App\Models\Ruangan;
use App\Models\Setting;
use Barryvdh\DomPDF\Facade\Pdf;

class QrKelasController extends Controller
{

    public function downloadQR($id)
    {
        $ruangan = Ruangan::findOrFail($id);

        $payload = $ruangan->id;

        $svg = QrCode::format('svg')
            ->size(350)
            ->generate($payload);

        $qr = 'data:image/svg+xml;base64,' . base64_encode($svg);

        $setting = Setting::all();

        $logo = optional($setting->where('key', 'logo')->first())->value;
        $appName = optional($setting->where('key', 'nama')->first())->value;
        $pdf = Pdf::loadView('pdf.qr-kelas', [
            'nama'    => $ruangan->nama,
            'qr'      => $qr,
            'logo'    => $logo,
            'appName' => $appName
        ])->setPaper('a5', 'portrait');

        return $pdf->download("qr-kelas-{$ruangan->nama}.pdf");
    }
}
