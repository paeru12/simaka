<!DOCTYPE html>
<html>

<head>
    <style>
        @page {
            size: 70mm 105mm;
            margin: 0;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            color: #2b2640;
        }

        .card {
            width: 70mm;
            height: 105mm;
            position: relative;
            padding: 0;
        }

        /* ===== HEADER ===== */
        .header {
            background-color: #4b3f9e;
            padding: 3mm 3mm 2.5mm 3mm;
        }

        .header table {
            width: 100%;
            border-collapse: collapse;
        }

        .header td {
            vertical-align: middle;
            padding: 0;
        }

        .header .col-side {
            width: 9mm;
        }

        .header .col-side img {
            width: 7mm;
            height: 7mm;
            border-radius: 50%;
            background: #ffffff;
            padding: 0.5mm;
        }

        .header .col-center {
            text-align: center;
        }

        .header .app-name {
            color: #ffffff;
            font-size: 9px;
            font-weight: bold;
            letter-spacing: 0.5px;
            margin: 0;
        }

        .header .card-tag {
            color: #d8d4f5;
            font-size: 5px;
            letter-spacing: 0.6px;
            margin: 0.4mm 0 0 0;
            text-transform: uppercase;
        }

        /* ===== ACCENT STRIP ===== */
        .strip {
            height: 0.8mm;
            background-color: #f2a900;
        }

        /* ===== BODY ===== */
        .body {
            padding: 5mm 4mm 0 4mm;
            text-align: center;
        }

        .name {
            font-size: 13px;
            font-weight: bold;
            color: #2b2640;
            margin: 0 0 1.5mm 0;
            text-transform: uppercase;
            line-height: 1.2;
        }

        .jabatan-badge {
            display: table;
            background-color: #efebff;
            color: #4b3f9e;
            font-size: 6.5px;
            font-weight: bold;
            padding: 1mm 3mm;
            border-radius: 10px;
            letter-spacing: 0.3px;
            margin: 0 auto 4mm auto;
        }

        .qr-frame {
            display: table;
            border: 1px dashed #d8d4f5;
            border-radius: 2mm;
            padding: 2.5mm;
            margin: 0 auto 3.5mm auto;
        }

        .qr-frame img {
            width: 42mm;
            height: 42mm;
            display: block;
        }

        .instruction {
            font-size: 7.5px;
            font-weight: bold;
            color: #4b3f9e;
            margin: 0 0 0.5mm 0;
        }

        .instruction-sub {
            font-size: 5.5px;
            color: #8b85ad;
            margin: 0 0 3.5mm 0;
            line-height: 1.3;
        }

        .id-row {
            font-size: 6px;
            color: #8b85ad;
            border-top: 1px dashed #d8d4f5;
            padding-top: 2mm;
            margin: 0 4mm;
        }

        /* ===== FOOTER ===== */
        .footer {
            position: absolute;
            bottom: 4mm;
            left: 0;
            right: 0;
            text-align: center;
        }

        .footer .footer-text {
            font-size: 4.5px;
            color: #b3aed1;
            letter-spacing: 0.3px;
        }
    </style>
</head>

<body>
    <div class="card">
        <div class="header">
            <table>
                <tr>
                    <td class="col-side">
                        <img src="{{ public_path($logo) }}">
                    </td>

                    <td class="col-center">
                        <div class="app-name">{{ strtoupper($appName) }}</div>
                        <div class="card-tag">Kartu Identitas Absensi</div>
                    </td>
                    <td class="col-side" style="text-align: right;">
                        <img src="{{ public_path($foto) }}">
                    </td>
                </tr>
            </table>
        </div>

        <div class="strip"></div>

        <div class="body">
            <div class="name">{{ $nama }}</div>
            <div class="jabatan-badge">{{ strtoupper($jabatan) }}</div>

            <div class="qr-frame">
                <img src="{{ $qr }}">
            </div>

            <div class="instruction">SCAN UNTUK ABSENSI</div>
            <div class="instruction-sub">Tunjukkan kode QR ini pada perangkat absensi</div>

            @if (!empty($nik))
                <div class="id-row">DIBUAT OLEH SIMAKA &middot; SISTEM MANAJEMEN KEHADIRAN</div>
            @endif
        </div>

        <div class="footer">
            <div class="footer-text">Design & Development By: Yukti.id</div>
        </div>
    </div>
</body>

</html>
