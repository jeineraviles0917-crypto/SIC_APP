<?php

use App\Http\Controllers\NovedadController;
use Illuminate\Support\Facades\Route;

// Talento Humano y Administrador: Novedades (HU-18, HU-19), Reportes e Indicadores (HU-20) y Trazabilidad (HU-21)
Route::middleware(['auth', 'rol:Administrador,Talento Humano'])->group(function () {
    Route::get('/novedades', [NovedadController::class, 'index'])->name('novedades.index');
    Route::get('/reportes', [NovedadController::class, 'reportes'])->name('reportes.index');
    Route::get('/trazabilidad', [NovedadController::class, 'trazabilidad'])->name('trazabilidad.index');
});
