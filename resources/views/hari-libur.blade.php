@extends('layout.layout')
@section('title', 'Hari Libur')

@section('content')

    <div class="pagetitle">
        <h1>Hari Libur</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item">
                    <a href="/">Home</a>
                </li>
                <li class="breadcrumb-item active">
                    Hari Libur
                </li>
            </ol>
        </nav>
    </div>

    {{-- =========================
    MODAL ADD
========================= --}}
    <div class="modal fade" id="addHariLiburModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <form id="hariLiburForm" novalidate>

                    @csrf

                    <div class="modal-header">
                        <h5 class="modal-title">
                            Tambah Hari Libur
                        </h5>

                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                        </button>
                    </div>

                    <div class="modal-body">

                        <div class="form-floating mb-3">
                            <input type="text" class="form-control" name="nama" placeholder="Nama Hari Libur">

                            <label>Nama Hari Libur</label>
                        </div>

                        <div class="row">

                            <div class="col-md-6">

                                <div class="form-floating mb-3">

                                    <input type="date" class="form-control" name="tanggal_mulai">

                                    <label>Tanggal Mulai</label>

                                </div>

                            </div>

                            <div class="col-md-6">

                                <div class="form-floating mb-3">

                                    <input type="date" class="form-control" name="tanggal_selesai">

                                    <label>Tanggal Selesai</label>

                                </div>

                            </div>

                        </div>

                        <div class="form-floating">

                            <select class="form-select" name="jenis">

                                <option value="SEKOLAH">
                                    Sekolah
                                </option>

                                <option value="NASIONAL">
                                    Nasional
                                </option>

                            </select>

                            <label>Jenis Hari Libur</label>

                        </div>

                    </div>

                    <div class="modal-footer">

                        <button class="btn btn-secondary" type="button" data-bs-dismiss="modal">

                            Close

                        </button>

                        <button class="btn btn-purple" type="submit">

                            Save

                        </button>

                    </div>

                </form>

            </div>
        </div>
    </div>

    {{-- =========================
    MODAL EDIT
========================= --}}
    <div class="modal fade" id="editHariLiburModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <form id="updateHariLiburForm" novalidate>

                    @csrf
                    @method('PUT')

                    <input type="hidden" id="edit_id" name="id">

                    <div class="modal-header">

                        <h5 class="modal-title">
                            Edit Hari Libur
                        </h5>

                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                        </button>

                    </div>

                    <div class="modal-body">

                        <div class="form-floating mb-3">

                            <input type="text" class="form-control" id="edit_nama" name="nama">

                            <label>Nama Hari Libur</label>

                        </div>

                        <div class="row">

                            <div class="col-md-6">

                                <div class="form-floating mb-3">

                                    <input type="date" class="form-control" id="edit_tanggal_mulai" name="tanggal_mulai">

                                    <label>Tanggal Mulai</label>

                                </div>

                            </div>

                            <div class="col-md-6">

                                <div class="form-floating mb-3">

                                    <input type="date" class="form-control" id="edit_tanggal_selesai"
                                        name="tanggal_selesai">

                                    <label>Tanggal Selesai</label>

                                </div>

                            </div>

                        </div>

                        <div class="form-floating mb-3">

                            <select class="form-select" id="edit_jenis" name="jenis">

                                <option value="SEKOLAH">
                                    Sekolah
                                </option>

                                <option value="NASIONAL">
                                    Nasional
                                </option>

                            </select>

                            <label>Jenis Hari Libur</label>

                        </div>

                        <div class="form-floating">

                            <select class="form-select" id="edit_aktif" name="aktif">

                                <option value="1">
                                    Aktif
                                </option>

                                <option value="0">
                                    Nonaktif
                                </option>

                            </select>

                            <label>Status</label>

                        </div>

                    </div>

                    <div class="modal-footer">

                        <button class="btn btn-secondary" type="button" data-bs-dismiss="modal">

                            Close

                        </button>

                        <button class="btn btn-purple" type="submit">

                            Update

                        </button>

                    </div>

                </form>

            </div>
        </div>
    </div>

    {{-- =========================
    TABLE
========================= --}}
    <section class="section">

        <div class="card">

            <div class="card-body">

                <h5 class="card-title mb-0">
                    Data Hari Libur
                </h5>

                <div class="col-12">

                    <div class="row needs-validation d-flex justify-content-between align-items-center gap-2">

                        <div class="col-4 col-md-4">

                            <button type="button" class="btn btn-purple btn-sm" data-bs-toggle="modal"
                                data-bs-target="#addHariLiburModal">

                                Tambah Hari Libur

                            </button>
                            <button id="btnSyncHariLibur" class="btn btn-success btn-sm">

                                <i class="bi bi-arrow-repeat"></i>

                                Sinkron Nasional

                            </button>

                        </div>

                        <div class="col-7 col-md-4">

                            <div class="form-floating">

                                <input type="text" class="form-control" id="search" placeholder="Search">

                                <label>Search</label>

                            </div>

                        </div>

                    </div>

                </div>

                <div class="table-responsive">

                    <table class="table table-hover">

                        <thead>

                            <tr>

                                <th>No</th>

                                <th>Nama</th>

                                <th>Tanggal Mulai</th>

                                <th>Tanggal Selesai</th>

                                <th>Jenis</th>

                                <th>Status</th>

                                <th>Aksi</th>

                            </tr>

                        </thead>

                        <tbody id="tableBody"></tbody>

                    </table>

                    @include('utils.pagination')

                </div>

            </div>

        </div>

    </section>

@endsection
<script>
    const csrfToken = "{{ csrf_token() }}";

    const routeFilter = "{{ route('hari-libur.filter') }}";

    const routeStore = "{{ route('hari-libur.store') }}";

    const routeIndex = "{{ url('hari-libur') }}";

    const routes = {

        Filter: "{{ route('hari-libur.filter') }}",

        Store: "{{ route('hari-libur.store') }}",

        Index: "{{ url('hari-libur') }}",

        Sync: "{{ route('hari-libur.sync') }}"

    };
</script>
@section('scripts')

    @include('utils.utils')

    <script src="{{ asset('assets/js/render/hariLiburRow.js') }}"></script>

    <script src="{{ asset('assets/js/pages/hari-libur.js') }}"></script>

@endsection
