@extends('layouts.app')

@section('title', 'Detail Peralatan')

@section('content')
<div class="container py-4">

    <div class="mb-4">
        <h2 class="fw-bold mb-1" style="color: #173D5B;">
            Detail Peralatan
        </h2>
        <p class="text-muted mb-0">
            Informasi lengkap peralatan laboratorium.
        </p>
    </div>

    <div class="card border-0 shadow-sm rounded-4 overflow-hidden">

        <div class="p-4 text-white"
             style="background: linear-gradient(120deg, #28658E, #83B9DC);">
            <h5 class="fw-bold mb-1">Informasi Peralatan Laboratorium</h5>
            <small>Detail data peralatan yang dipilih.</small>
        </div>

        <div class="card-body p-4 p-md-5">

            <div class="text-center mb-5">
                <img src="{{ asset('storage/' . $peralatanLab->gambar) }}"
                     alt="{{ $peralatanLab->nama_alat }}"
                     class="img-fluid shadow-sm"
                     style="max-height: 280px; max-width: 100%; object-fit: contain; border-radius: 16px;">
                <h4 class="fw-bold mt-3" style="color: #173D5B;">
                    {{ $peralatanLab->nama_alat }}
                </h4>
            </div>

            <div class="table-responsive">
                <table class="table table-bordered align-middle">
                    <tr>
                        <th style="width: 30%; background-color: #EAF5FC; color: #173D5B;">
                            ID Alat
                        </th>
                        <td>{{ $peralatanLab->id }}</td>
                    </tr>
                    <tr>
                        <th style="background-color: #EAF5FC; color: #173D5B;">
                            Nama Alat
                        </th>
                        <td>{{ $peralatanLab->nama_alat }}</td>
                    </tr>
                    <tr>
                        <th style="background-color: #EAF5FC; color: #173D5B;">
                            Jenis
                        </th>
                        <td>{{ $peralatanLab->jenis }}</td>
                    </tr>
                    <tr>
                        <th style="background-color: #EAF5FC; color: #173D5B;">
                            Kondisi
                        </th>
                        <td>{{ $peralatanLab->kondisi }}</td>
                    </tr>
                    <tr>
                        <th style="background-color: #EAF5FC; color: #173D5B;">
                            Lokasi
                        </th>
                        <td>{{ $peralatanLab->lokasi }}</td>
                    </tr>
                </table>
            </div>

            <div class="d-flex flex-wrap gap-2 mt-4">
                <a href="{{ route('admin.peralatan.edit', $peralatanLab->id) }}"
                   class="btn text-white px-4 rounded-3"
                   style="background-color: #28658E;">
                    Edit Peralatan
                </a>

                <a href="{{ route('admin.peralatan.index') }}"
                   class="btn btn-light px-4 rounded-3">
                    Kembali
                </a>
            </div>

        </div>
    </div>
</div>
@endsection
