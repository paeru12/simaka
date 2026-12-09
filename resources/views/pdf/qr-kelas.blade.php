<!DOCTYPE html>
<html>

<head>
    <style>
        @page {
            size: A5 portrait;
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
            background: #ffffff;
        }

        .page {
            width: 148mm;
            height: 210mm;
            position: relative;
            overflow: hidden;
        }

        /* ===== HEADER ===== */

        .header {
            background: #4b3f9e;
            padding: 8mm 10mm 6mm;
        }

        .header table {
            width: 100%;
            border-collapse: collapse;
        }

        .header td {
            vertical-align: middle;
        }

        .header .logo {
            width: 15mm;
            height: 15mm;
            border-radius: 50%;
            background: white;
            padding: 2mm;
        }

        .app-name {
            color: white;
            font-size: 22px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .tag {
            color: #d8d4f5;
            font-size: 11px;
            margin-top: 2mm;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .strip {
            height: 2.5mm;
            background: #f2a900;
        }

        /* ===== CONTENT ===== */

        .content {
            text-align: center;
            padding: 12mm;
        }

        .room-name {
            font-size: 20px;
            font-weight: bold;
            text-transform: uppercase;
            margin-bottom: 3mm;
        }

        .badge {
            display: inline-block;
            background: #efebff;
            color: #4b3f9e;
            padding: 2mm 7mm;
            border-radius: 30px;
            font-size: 11px;
            font-weight: bold;
            margin-bottom: 5mm;
        }

        .qr-frame {
            display: inline-block;
            border: 2px dashed #d8d4f5;
            border-radius: 5mm;
            padding: 5mm;
            margin-bottom: 8mm;
        }

        .qr-frame img {
            width: 80mm;
            height: 80mm;
            display: block;
        }

        .instruction {
            font-size: 17px;
            font-weight: bold;
            color: #4b3f9e;
        }

        .instruction-sub {
            margin-top: 2mm;
            font-size: 10px;
            color: #888;
            line-height: 1.5;
        }

        .bottom-info {
            margin: 5mm auto 0;
            width: 85%;
            border-top: 1px dashed #d8d4f5;
            padding-top: 5mm;
            font-size: 9px;
            color: #8b85ad;
        }

        /* ===== FOOTER ===== */

        .footer {
            position: absolute;
            bottom: 8mm;
            width: 100%;
            text-align: center;
            font-size: 8px;
            color: #b0abc8;
        }
    </style>
</head>

<body>

    <div class="page">

        <div class="header">

            <table>
                <tr>

                    <td width="20%">
                        <img src="{{ public_path($logo) }}" class="logo">
                    </td>

                    <td align="center">

                        <div class="app-name">
                            {{ strtoupper($appName) }}
                        </div>

                        <div class="tag">
                            ABSENSI MATA PELAJARAN
                        </div>

                    </td>
                    <td width="20%">
                        <img src="{{ public_path($logo) }}" class="logo">
                    </td>
                </tr>
            </table>

        </div>

        <div class="strip"></div>

        <div class="content">

            <div class="room-name">
                {{ strtoupper($nama) }}
            </div>

            <div class="badge">
                RUANGAN ABSENSI
            </div>

            <div class="qr-frame">
                <img src="{{ $qr }}">
            </div>

            <div class="instruction">
                SCAN QR UNTUK ABSENSI
            </div>

            <div class="instruction-sub">
                Guru melakukan scan QR sebelum memulai pembelajaran.<br>
                Pastikan perangkat terhubung ke jaringan sekolah.
            </div>

            <div class="bottom-info">
                DIBUAT OLEH SIMAKA • SISTEM MANAJEMEN KEHADIRAN
            </div>

        </div>

        <div class="footer">
            Design & Development By: Yukti.id
        </div>

    </div>

</body>

</html>
