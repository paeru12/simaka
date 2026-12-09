@extends('layout.layout')
@section('title', 'Slip Gaji')

@section('content')

    @php
        use Carbon\Carbon;

        $bulanTahun = Carbon::createFromDate($tahun, $bulan, 1)->translatedFormat('F Y');
    @endphp

    <div class="pagetitle">
        <h1>Slip Gaji</h1>

        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item">
                    <a href="/">Home</a>
                </li>

                <li class="breadcrumb-item">
                    <a href="{{ route('laporan-gaji.index') }}">
                        Laporan Gaji
                    </a>
                </li>

                <li class="breadcrumb-item active">
                    Slip Gaji
                </li>
            </ol>
        </nav>

        <button class="btn btn-purple btn-sm mt-2 d-print-none" onclick="downloadPDF()">

            Download PDF

        </button>
    </div>

    <section class="section">

        <div class="card shadow-sm">

            <div class="card-body p-4" id="printArea">

                {{-- ========================= --}}
                {{-- KOP SURAT                --}}
                {{-- ========================= --}}

                <div class="text-center mb-3">

                    <img src="{{ asset('assets/img/kopnew.jpg') }}" class="img-fluid" style="width:100%;">

                </div>

                {{-- ========================= --}}
                {{-- IDENTITAS                --}}
                {{-- ========================= --}}

                <div class="border rounded p-3 mb-4">

                    <div class="row">

                        <div class="col-6">

                            <table class="table table-borderless table-sm mb-0">

                                <tr>
                                    <th width="120">Nama</th>
                                    <td>: {{ $guru->nama }}</td>
                                </tr>

                                <tr>
                                    <th width="120">Jabatan</th>
                                    <td class="text-capitalize">: {{ $guru->jabatan->jabatan }}</td>
                                </tr>

                                <tr>
                                    <th width="120">Periode</th>
                                    <td>: {{ $bulanTahun }}</td>
                                </tr>

                            </table>

                        </div>

                        <div class="col-6">

                            <table class="table table-borderless table-sm mb-0">

                                <tr>
                                    <th width="150">
                                        Total Hadir Harian
                                    </th>

                                    <td>: {{ $hadirHarian }} Hari</td>

                                </tr>

                                <tr>

                                    <th width="150">Total JP Mengajar</th>

                                    <td>: {{ $totalJP }} JP</td>

                                </tr>

                                <tr>

                                    <th width="150">Honor / JP</th>

                                    <td>: Rp {{ number_format($honorPerJP, 0, ',', '.') }}</td>

                                </tr>

                            </table>

                        </div>

                    </div>

                </div>

                {{-- ========================= --}}
                {{-- PENGHASILAN              --}}
                {{-- ========================= --}}

                <h5 class="fw-bold border-bottom pb-2 mb-3">

                    PENGHASILAN

                </h5>
                <table class="table table-bordered table-sm align-middle mb-4">

                    <tbody>

                        <tr>

                            <th width="55%">
                                Nominal Gaji / Hari
                            </th>

                            <td class="text-end">

                                Rp
                                {{ number_format($guru->jabatan->nominal_gaji, 0, ',', '.') }}

                            </td>

                        </tr>

                        <tr>

                            <th>
                                Total Hadir Harian
                            </th>

                            <td class="text-end">

                                {{ $hadirHarian }}
                                Hari

                            </td>

                        </tr>

                        <tr>

                            <th>
                                Gaji Pokok
                            </th>

                            <td class="text-end">

                                Rp
                                {{ number_format($gapok, 0, ',', '.') }}

                            </td>

                        </tr>

                        @if ($guru->jabatan->jabatan == 'guru')
                            <tr>

                                <th>
                                    Honor Mengajar
                                </th>

                                <td class="text-end">

                                    Rp
                                    {{ number_format($totalMengajar, 0, ',', '.') }}

                                </td>

                            </tr>
                        @endif

                        <tr class="table-light fw-bold">

                            <th>
                                Total Penghasilan
                            </th>

                            <td class="text-end">

                                Rp
                                {{ number_format($gapok + ($guru->jabatan->jabatan == 'guru' ? $totalMengajar : 0), 0, ',', '.') }}

                            </td>

                        </tr>

                    </tbody>

                </table>

                @if ($guru->jabatan->jabatan == 'guru')

                    {{-- ========================= --}}
                    {{-- STATISTIK MENGAJAR --}}
                    {{-- ========================= --}}

                    <h5 class="fw-bold border-bottom pb-2 mb-3">

                        STATISTIK MENGAJAR

                    </h5>

                    <table class="table table-bordered table-sm align-middle">

                        <thead class="table-light">

                            <tr>

                                <th width="50">
                                    No
                                </th>

                                <th>
                                    Mata Pelajaran
                                </th>

                                <th class="text-center">
                                    Hadir
                                </th>

                                <th class="text-center">
                                    JP / Jadwal
                                </th>

                                <th class="text-center">
                                    Total JP
                                </th>

                                <th class="text-end">
                                    Honor / JP
                                </th>

                                <th class="text-end">
                                    Total Honor
                                </th>

                            </tr>

                        </thead>

                        <tbody>
                            @forelse($detailMapel as $item)
                                <tr>

                                    <td class="text-center">
                                        {{ $loop->iteration }}
                                    </td>

                                    <td class="text-capitalize">
                                        {{ $item->mapel }}
                                    </td>

                                    <td class="text-center">
                                        {{ $item->hadir }}
                                    </td>

                                    <td class="text-center">
                                        {{ $item->jp }} JP
                                    </td>

                                    <td class="text-center">
                                        {{ $item->total_jp }} JP
                                    </td>

                                    <td class="text-end">
                                        Rp {{ number_format($honorPerJP, 0, ',', '.') }}
                                    </td>

                                    <td class="text-end">
                                        Rp {{ number_format($item->honor, 0, ',', '.') }}
                                    </td>

                                </tr>

                            @empty

                                <tr>

                                    <td colspan="7" class="text-center text-muted">

                                        Tidak ada data mengajar

                                    </td>

                                </tr>
                            @endforelse

                        </tbody>

                        @if ($detailMapel->count())
                            <tfoot class="table-light">

                                <tr>

                                    <th colspan="4" class="text-end">

                                        Total JP Mengajar

                                    </th>

                                    <th class="text-center">

                                        {{ $totalJP }} JP

                                    </th>

                                    <th></th>

                                    <th></th>

                                </tr>

                                <tr>

                                    <th colspan="6" class="text-end">

                                        Total Honor Mengajar

                                    </th>

                                    <th class="text-end">

                                        Rp {{ number_format($totalMengajar, 0, ',', '.') }}

                                    </th>

                                </tr>

                            </tfoot>
                        @endif

                    </table>

                @endif

                {{-- ========================= --}}
                {{-- POTONGAN --}}
                {{-- ========================= --}}

                <h5 class="fw-bold border-bottom pb-2 mt-4 mb-3">

                    POTONGAN

                </h5>

                <table class="table table-bordered table-sm align-middle">

                    <thead class="table-light">

                        <tr>

                            <th>

                                Jenis Potongan

                            </th>

                            <th width="220" class="text-end">

                                Nominal

                            </th>

                        </tr>

                    </thead>

                    <tbody>

                        @forelse($potongan as $item)
                            <tr>

                                <td class="text-capitalize">

                                    {{ $item->nama_potongan }}

                                </td>

                                <td class="text-end">

                                    Rp {{ number_format($item->jumlah_potongan, 0, ',', '.') }}

                                </td>

                            </tr>

                        @empty

                            <tr>

                                <td colspan="2" class="text-center text-muted">

                                    Tidak ada data potongan

                                </td>

                            </tr>
                        @endforelse

                    </tbody>

                    <tfoot class="table-light">

                        <tr>

                            <th class="text-end">

                                Total Potongan

                            </th>

                            <th class="text-end">

                                Rp {{ number_format($totalPotongan, 0, ',', '.') }}

                            </th>

                        </tr>

                    </tfoot>

                </table>

                @php

                    $gajiKotor = $gapok + ($guru->jabatan->jabatan == 'guru' ? $totalMengajar : 0);

                @endphp

                {{-- ========================= --}}
                {{-- RINGKASAN GAJI --}}
                {{-- ========================= --}}

                <h5 class="fw-bold border-bottom pb-2 mt-4 mb-3">

                    RINGKASAN GAJI

                </h5>

                <table class="table table-borderless">

                    <tbody>
                        <tr>

                            <th width="320">
                                Gaji Pokok
                            </th>

                            <td width="20">
                                :
                            </td>

                            <td class="text-end">
                                Rp {{ number_format($gapok, 0, ',', '.') }}
                            </td>

                        </tr>

                        @if ($guru->jabatan->jabatan == 'guru')
                            <tr>

                                <th>
                                    Honor Mengajar
                                </th>

                                <td>
                                    :
                                </td>

                                <td class="text-end">
                                    Rp {{ number_format($totalMengajar, 0, ',', '.') }}
                                </td>

                            </tr>
                        @endif

                        <tr>

                            <th>
                                Gaji Kotor
                            </th>

                            <td>
                                :
                            </td>

                            <td class="text-end fw-semibold">
                                Rp {{ number_format($gajiKotor, 0, ',', '.') }}
                            </td>

                        </tr>

                        <tr>

                            <th>
                                Total Potongan
                            </th>

                            <td>
                                :
                            </td>

                            <td class="text-end text-danger">
                                - Rp {{ number_format($totalPotongan, 0, ',', '.') }}
                            </td>

                        </tr>

                        <tr class="table-success">

                            <th class="fs-5">
                                GAJI BERSIH
                            </th>

                            <td class="fs-5">
                                :
                            </td>

                            <td class="text-end fw-bold fs-4">

                                Rp {{ number_format($totalAkhir, 0, ',', '.') }}

                            </td>

                        </tr>

                    </tbody>

                </table>

                {{-- =============================== --}}
                {{-- TANDA TANGAN --}}
                {{-- =============================== --}}

                <div class="row mt-5">

                    <div class="col-6 text-center">

                    </div>

                    <div class="col-6 text-center">

                        <p class="mb-1">

                            Malang,
                            {{ now()->translatedFormat('d F Y') }}

                        </p>

                        <p>

                            Bendahara Sekolah

                        </p>

                        <div style="height:90px;"></div>

                        <strong class="text-capitalize">

                            {{ $jabatan->nama }}

                        </strong>

                    </div>

                </div>

            </div>

        </div>

    </section>

    <style>
        /* ==============================
            Hanya digunakan saat export PDF
        ============================== */

        #printArea.pdf-mode {

            font-size: 12px;
            line-height: 1.2;

        }

        #printArea.pdf-mode h2 {

            font-size: 22px;

        }

        #printArea.pdf-mode h5 {

            font-size: 16px;

            margin-top: 8px;

            margin-bottom: 8px;

        }

        #printArea.pdf-mode table {

            margin-bottom: 10px;

        }

        #printArea.pdf-mode .table th,
        #printArea.pdf-mode .table td {

            padding: 4px 6px;

            vertical-align: middle;

        }

        #printArea.pdf-mode .table-sm th,
        #printArea.pdf-mode .table-sm td {

            padding: 3px 5px;

        }

        #printArea.pdf-mode .row {

            margin-bottom: 5px;

        }

        #printArea.pdf-mode p {

            margin-bottom: 4px;

        }

        #printArea.pdf-mode hr {

            margin: 6px 0;

        }

        #printArea.pdf-mode .card {

            border: none;

        }

        #printArea.pdf-mode .fs-4 {

            font-size: 22px !important;

        }

        #printArea.pdf-mode .fs-5 {

            font-size: 16px !important;

        }
    </style>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

    <script>
        function downloadPDF() {

            const element = document.getElementById('printArea');

            element.classList.add('pdf-mode');

            const opt = {

                margin: [0, 0, 0, 0],

                filename: 'Slip Gaji {{ $guru->nama }} - {{ $bulanTahun }}.pdf',

                image: {
                    type: 'jpeg',
                    quality: 1
                },

                html2canvas: {
                    scale: 2.5,
                    useCORS: true,
                    scrollY: 0
                },

                jsPDF: {
                    unit: 'mm',
                    format: 'a4',
                    orientation: 'portrait'
                },

                pagebreak: {
                    mode: ['avoid-all', 'css']
                }

            };

            html2pdf()
                .set(opt)
                .from(element)
                .save()
                .then(() => {

                    element.classList.remove('pdf-mode');

                });

        }
    </script>

@endsection
