<?php

namespace App\Http\Controllers;

use App\Models\PeralatanLab;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class PeralatanLabController extends Controller
{
    public function index()
    {
        $peralatan = PeralatanLab::latest()->get();

        return view('admin.peralatan.index', compact('peralatan'));
    }

    public function create()
    {
        return view('admin.peralatan.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'gambar' => 'required|image|mimes:jpg,jpeg,png,webp|max:2048',
            'nama_alat' => 'required|string|max:255',
            'jenis' => 'required|string|max:255',
            'kondisi' => 'required|string|max:255',
            'lokasi' => 'required|string|max:1000',
        ]);

        $validated['gambar'] = $request->file('gambar')
            ->store('peralatan-lab', 'public');

        PeralatanLab::create($validated);

        return redirect()
            ->route('admin.peralatan.index')
            ->with('success', 'Data peralatan berhasil ditambahkan.');
    }

    public function show(PeralatanLab $peralatanLab)
    {
        return view('admin.peralatan.show', compact('peralatanLab'));
    }

    public function edit(PeralatanLab $peralatanLab)
    {
        return view('admin.peralatan.edit', compact('peralatanLab'));
    }

    public function update(Request $request, PeralatanLab $peralatanLab)
    {
        $validated = $request->validate([
            'gambar' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
            'nama_alat' => 'required|string|max:255',
            'jenis' => 'required|string|max:255',
            'kondisi' => 'required|string|max:255',
            'lokasi' => 'required|string|max:1000',
        ]);

        if ($request->hasFile('gambar')) {
            Storage::disk('public')->delete($peralatanLab->gambar);

            $validated['gambar'] = $request->file('gambar')
                ->store('peralatan-lab', 'public');
        }

        $peralatanLab->update($validated);

        return redirect()
            ->route('admin.peralatan.index')
            ->with('success', 'Data peralatan berhasil diperbarui.');
    }

    public function destroy(PeralatanLab $peralatanLab)
    {
        Storage::disk('public')->delete($peralatanLab->gambar);

        $peralatanLab->delete();

        return redirect()
            ->route('admin.peralatan.index')
            ->with('success', 'Data peralatan berhasil dihapus.');
    }
}
