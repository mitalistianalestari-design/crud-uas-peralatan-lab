<?php

use App\Http\Controllers\PeralatanLabPdfController;
use App\Models\PeralatanLab;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\PeralatanLabController;
use App\Http\Controllers\AuthController;

// Halaman Publik
Route::get('/', function () {
    $peralatan = PeralatanLab::latest()->get();

    return view('home', compact('peralatan'));
})->name('home');

// Login Admin
Route::get('/login', [AuthController::class, 'showLogin'])
    ->name('login');

Route::post('/login', [AuthController::class, 'login'])
    ->name('login.process');

Route::post('/logout', [AuthController::class, 'logout'])
    ->name('logout');

// Halaman Admin
Route::middleware('auth')->prefix('admin')->name('admin.')->group(function () {

    Route::get('/dashboard', function () {
        return view('admin.dashboard');
    })->name('dashboard');

    // Export PDF
    Route::get('/peralatan/pdf', [PeralatanLabPdfController::class, 'export'])
        ->name('peralatan.pdf');

    // CRUD Peralatan
    Route::resource('peralatan', PeralatanLabController::class)
        ->parameters(['peralatan' => 'peralatanLab']);

    Route::get('/storage/{path}', function (string $path) {
    $base = realpath(storage_path('app/public'));
    $file = realpath($base . '/' . $path);

    abort_unless($file && str_starts_with($file, $base) && is_file($file), 404);

    return response()->file($file);
})->where('path', '.*');    

});
