@extends('layouts.app')

@section('title', 'Tambah Peralatan')

@section('content')
<div class="container py-4">

    <div class="mb-4">
        <h2 class="fw-bold mb-1" style="color: #173D5B;">
            Tambah Peralatan
        </h2>
        <p class="text-muted mb-0">
            Masukkan informasi peralatan laboratorium baru.
        </p>
    </div>

    <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
        <div class="p-4 text-white"
             style="background: linear-gradient(120deg, #28658E, #83B9DC);">
            <h5 class="fw-bold mb-1">Formulir Peralatan Laboratorium</h5>
            <small>Lengkapi seluruh informasi di bawah ini.</small>
        </div>

        <div class="card-body p-4 p-md-5">

            @if ($errors->any())
                <div class="alert alert-danger rounded-3">
                    <strong>Periksa kembali data berikut:</strong>
                    <ul class="mb-0 mt-2">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <form action="{{ route('admin.peralatan.store') }}"
                  method="POST"
                  enctype="multipart/form-data">
                @csrf

                <div class="mb-4">
                    <label class="form-label fw-semibold">Gambar Peralatan</label>
                    <input type="file" name="gambar"
                           class="form-control rounded-3"
                           accept="image/jpeg,image/png,image/webp" required>
                    <small class="text-muted">Format JPG, JPEG, PNG, atau WEBP. Maksimal 2 MB.</small>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Nama Alat</label>
                    <input type="text" name="nama_alat"
                           class="form-control rounded-3"
                           placeholder="Contoh: Mikroskop"
                           value="{{ old('nama_alat') }}" required>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Jenis</label>
                    <input type="text" name="jenis"
                           class="form-control rounded-3"
                           placeholder="Contoh: Alat Optik"
                           value="{{ old('jenis') }}" required>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Kondisi</label>
                    <select name="kondisi" class="form-select rounded-3" required>
                        <option value="">-- Pilih Kondisi --</option>
                        <option value="Baik" {{ old('kondisi') == 'Baik' ? 'selected' : '' }}>Baik</option>
                        <option value="Rusak Ringan" {{ old('kondisi') == 'Rusak Ringan' ? 'selected' : '' }}>Rusak Ringan</option>
                        <option value="Rusak Berat" {{ old('kondisi') == 'Rusak Berat' ? 'selected' : '' }}>Rusak Berat</option>
                    </select>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Lokasi</label>
                    <textarea name="lokasi" class="form-control rounded-3"
                              rows="3" placeholder="Masukkan lokasi penyimpanan alat..."
                              required>{{ old('lokasi') }}</textarea>
                </div>

                <div class="d-flex flex-wrap gap-2 pt-3">
                    <button type="submit"
                            class="btn text-white px-4 rounded-3"
                            style="background-color: #28658E;">
                        Simpan Peralatan
                    </button>

                    <a href="{{ route('admin.peralatan.index') }}"
                       class="btn btn-light px-4 rounded-3">
                        Kembali
                    </a>
                </div>

            </form>
        </div>
    </div>
</div>
@endsection
