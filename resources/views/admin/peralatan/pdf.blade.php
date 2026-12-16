<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Laporan Peralatan Laboratorium</title>

    <style>
        body {
            font-family: sans-serif;
            font-size: 11px;
            color: #173D5B;
        }

        h2 {
            text-align: center;
            margin-bottom: 5px;
            color: #28658E;
        }

        p {
            text-align: center;
            margin-top: 0;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #9ABDD4;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #DCEFFA;
            color: #173D5B;
        }

        .gambar {
            width: 65px;
            height: 50px;
        }
    </style>
</head>
<body>

    <h2>LAPORAN DATA PERALATAN LABORATORIUM</h2>
    <p>Sistem Informasi Peralatan Laboratorium</p>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>ID Alat</th>
                <th>Gambar</th>
                <th>Nama Alat</th>
                <th>Jenis</th>
                <th>Kondisi</th>
                <th>Lokasi</th>
            </tr>
        </thead>

        <tbody>
            @forelse ($peralatan as $item)
                <tr>
                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $item->id }}</td>
                    <td>
                        @php
                            $path = public_path('storage/' . $item->gambar);
                        @endphp

                        @if (file_exists($path))
                            <img src="{{ $path }}" class="gambar">
                        @else
                            Tidak ada gambar
                        @endif
                    </td>
                    <td>{{ $item->nama_alat }}</td>
                    <td>{{ $item->jenis }}</td>
                    <td>{{ $item->kondisi }}</td>
                    <td>{{ $item->lokasi }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="7" style="text-align:center;">
                        Belum ada data peralatan.
                    </td>
                </tr>
            @endforelse
        </tbody>
    </table>

</body>
</html>
