@extends('layouts.app')

@section('title', 'Dashboard Admin')

@section('content')
<div class="container py-4">

    <div class="p-4 p-md-5 mb-4 rounded-4 shadow-sm"
         style="background: linear-gradient(120deg, #28658E, #83B9DC); color: white;">
        <h2 class="fw-bold mb-2">Dashboard Administrator</h2>
        <p class="mb-0">
            Selamat datang di halaman pengelolaan Sistem Informasi Peralatan Laboratorium.
        </p>
    </div>

    <div class="row g-4 mb-4">

        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-body p-4">
                    <p class="text-muted mb-2">Total Peralatan</p>
                    <h2 class="fw-bold" style="color: #28658E;">
                        {{ \App\Models\PeralatanLab::count() }}
                    </h2>
                    <small class="text-muted">Jumlah seluruh data peralatan</small>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-body p-4">
                    <p class="text-muted mb-2">Peralatan Kondisi Baik</p>
                    <h2 class="fw-bold" style="color: #28658E;">
                        {{ \App\Models\PeralatanLab::where('kondisi', 'Baik')->count() }}
                    </h2>
                    <small class="text-muted">Jumlah peralatan dengan kondisi baik</small>
                </div>
            </div>
        </div>

    </div>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-4">
            <h5 class="fw-bold mb-2" style="color: #173D5B;">
                Data Peralatan Laboratorium
            </h5>

            <p class="text-muted">
                Tambah, lihat, ubah, dan hapus data peralatan laboratorium melalui menu pengelolaan.
            </p>

            <a href="{{ route('admin.peralatan.index') }}"
               class="btn text-white px-4"
               style="background-color: #28658E;">
                Kelola Peralatan
            </a>
        </div>
    </div>

</div>
@endsection
