@extends('layouts.app')

@section('title', 'Data Peralatan Lab')

@section('content')
<div class="container py-4">

    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <div>
            <h2 class="fw-bold mb-1" style="color: #173D5B;">
                Data Peralatan Laboratorium
            </h2>
            <p class="text-muted mb-0">
                Kelola seluruh data peralatan laboratorium.
            </p>
        </div>

        <div class="d-flex flex-wrap gap-2">
            <a href="{{ route('admin.peralatan.pdf') }}"
               class="btn btn-danger px-4 py-2 rounded-3">
                Export PDF
            </a>

            <a href="{{ route('admin.peralatan.create') }}"
               class="btn text-white px-4 py-2 rounded-3"
               style="background-color: #28658E;">
                + Tambah Peralatan
            </a>
        </div>
    </div>

    @if (session('success'))
        <div class="alert alert-success rounded-3 shadow-sm">
            {{ session('success') }}
        </div>
    @endif

    <div class="row g-3 mb-4">
        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-3">
                    <small class="text-muted">Total Peralatan</small>
                    <h3 class="fw-bold mb-0" style="color: #28658E;">
                        {{ $peralatan->count() }}
                    </h3>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-3">
                    <small class="text-muted">Kondisi Baik</small>
                    <h3 class="fw-bold mb-0" style="color: #28658E;">
                        {{ $peralatan->where('kondisi', 'Baik')->count() }}
                    </h3>
                </div>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-4">

            <div class="table-responsive">
                <table id="tabelPeralatan" class="table align-middle table-hover">
                    <thead>
                        <tr style="background-color: #EAF5FC; color: #173D5B;">
                            <th class="py-3">No</th>
                            <th class="py-3">Gambar</th>
                            <th class="py-3">Nama Alat</th>
                            <th class="py-3">Jenis</th>
                            <th class="py-3">Kondisi</th>
                            <th class="py-3">Lokasi</th>
                            <th class="py-3">Aksi</th>
                        </tr>
                    </thead>

                    <tbody>
                        @foreach ($peralatan as $item)
                            <tr>
                                <td>{{ $loop->iteration }}</td>

                                <td>
                                    <img src="{{ asset('storage/' . $item->gambar) }}"
                                         alt="{{ $item->nama_alat }}"
                                         style="width: 65px; height: 55px; object-fit: cover; border-radius: 10px;">
                                </td>

                                <td class="fw-semibold">{{ $item->nama_alat }}</td>
                                <td>{{ $item->jenis }}</td>

                                <td>
                                    <span class="badge rounded-pill px-3 py-2"
                                          style="background-color: {{ strtolower($item->kondisi) == 'baik' ? '#DDF5E5' : '#FFF0D6' }}; color: #173D5B;">
                                        {{ $item->kondisi }}
                                    </span>
                                </td>

                                <td>{{ $item->lokasi }}</td>

                                <td>
                                    <div class="d-flex gap-2">
                                        <a href="{{ route('admin.peralatan.show', $item->id) }}"
                                           class="btn btn-sm rounded-2"
                                           style="background-color: #EAF5FC; color: #28658E;">
                                            Detail
                                        </a>

                                        <a href="{{ route('admin.peralatan.edit', $item->id) }}"
                                           class="btn btn-sm rounded-2"
                                           style="background-color: #DCEFFA; color: #28658E;">
                                            Edit
                                        </a>

                                        <form action="{{ route('admin.peralatan.destroy', $item->id) }}"
                                              method="POST"
                                              onsubmit="return confirm('Yakin ingin menghapus data ini?')">
                                            @csrf
                                            @method('DELETE')

                                            <button type="submit"
                                                    class="btn btn-danger btn-sm rounded-2">
                                                Hapus
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

        </div>
    </div>

</div>

<link rel="stylesheet" href="https://cdn.datatables.net/2.3.4/css/dataTables.bootstrap5.min.css">

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.datatables.net/2.3.4/js/dataTables.min.js"></script>
<script src="https://cdn.datatables.net/2.3.4/js/dataTables.bootstrap5.min.js"></script>

<script>
    $(document).ready(function () {
        $('#tabelPeralatan').DataTable({
            pageLength: 5,
            lengthMenu: [5, 10, 25, 50],
            language: {
                search: "Cari:",
                lengthMenu: "Tampilkan _MENU_ data",
                info: "Menampilkan _START_ sampai _END_ dari _TOTAL_ data",
                infoEmpty: "Belum ada data",
                zeroRecords: "Data tidak ditemukan",
                emptyTable: "Belum ada data peralatan",
                paginate: {
                    first: "Awal",
                    last: "Akhir",
                    next: "Selanjutnya",
                    previous: "Sebelumnya"
                }
            }
        });
    });
</script>
@endsection
