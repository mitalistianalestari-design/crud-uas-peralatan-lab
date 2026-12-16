<?php

namespace App\Http\Controllers;

use App\Models\PeralatanLab;
use Barryvdh\DomPDF\Facade\Pdf;

class PeralatanLabPdfController extends Controller
{
    public function export()
    {
        $peralatan = PeralatanLab::orderBy('id', 'asc')->get();

        $pdf = Pdf::loadView('admin.peralatan.pdf', compact('peralatan'))
            ->setPaper('a4', 'landscape');

        return $pdf->download('laporan-peralatan-laboratorium.pdf');
    }
}
