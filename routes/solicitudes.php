<?php

use App\Http\Controllers\AnexoController;
use App\Http\Controllers\AutorizacionController;
use App\Http\Controllers\GestionSolicitudController;
use App\Http\Controllers\SolicitudController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\CertificadoController;

// Cualquier usuario con registro de empleado: radicar y seguir sus solicitudes (HU-10 a HU-13, HU-31)
Route::middleware('auth')->group(function () {
    Route::get('/mis-solicitudes', [SolicitudController::class, 'index'])->name('solicitudes.index');
    Route::get('/mis-solicitudes/crear', [SolicitudController::class, 'crear'])->name('solicitudes.crear');
    Route::post('/mis-solicitudes', [SolicitudController::class, 'guardar'])->name('solicitudes.guardar');
    Route::get('/mis-solicitudes/{id}', [SolicitudController::class, 'show'])
        ->whereNumber('id')->name('solicitudes.show');
    Route::get('/anexos/{id}/descargar', [AnexoController::class, 'descargar'])
        ->whereNumber('id')->name('anexos.descargar');
    Route::get('/certificados/{id}', [CertificadoController::class, 'laboral'])
        ->whereNumber('id')->name('certificados.laboral');
});

// Jefe inmediato y Talento Humano: autorizar solicitudes asignadas (HU-32 a HU-35)
Route::middleware(['auth', 'rol:Jefe Inmediato,Talento Humano'])->group(function () {
    Route::get('/autorizaciones', [AutorizacionController::class, 'index'])->name('autorizaciones.index');
    Route::get('/autorizaciones/{id}', [AutorizacionController::class, 'show'])
        ->whereNumber('id')->name('autorizaciones.show');
    Route::post('/autorizaciones/{id}/decision', [AutorizacionController::class, 'decidir'])
        ->whereNumber('id')->name('autorizaciones.decidir');
});

// Talento Humano: ver todas las solicitudes y responderlas
Route::middleware(['auth', 'rol:Talento Humano'])->group(function () {
    Route::get('/gestion/solicitudes', [GestionSolicitudController::class, 'index'])->name('gestion.index');
    Route::get('/gestion/solicitudes/{id}', [GestionSolicitudController::class, 'show'])
        ->whereNumber('id')->name('gestion.show');
    Route::post('/gestion/solicitudes/{id}/respuesta', [GestionSolicitudController::class, 'responder'])
        ->whereNumber('id')->name('gestion.responder');
});