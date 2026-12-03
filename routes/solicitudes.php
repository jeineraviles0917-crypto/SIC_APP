<?php

use App\Http\Controllers\AnexoController;
use App\Http\Controllers\SolicitudController;
use Illuminate\Support\Facades\Route;

// Cualquier usuario con registro de empleado: radicar y seguir sus solicitudes (HU-10 a HU-13, HU-31)
Route::middleware('auth')->group(function () {
    Route::get('/mis-solicitudes', [SolicitudController::class, 'index'])->name('solicitudes.index');
    Route::get('/mis-solicitudes/crear', [SolicitudController::class, 'crear'])->name('solicitudes.crear');
    Route::post('/mis-solicitudes', [SolicitudController::class, 'guardar'])->name('solicitudes.guardar');
    Route::get('/mis-solicitudes/{id}', [SolicitudController::class, 'show'])
        ->whereNumber('id')->name('solicitudes.show');
    Route::get('/anexos/{id}/descargar', [AnexoController::class, 'descargar'])
        ->whereNumber('id')->name('anexos.descargar');
});