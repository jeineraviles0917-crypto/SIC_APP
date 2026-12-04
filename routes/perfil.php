<?php

use App\Http\Controllers\PerfilController;
use Illuminate\Support\Facades\Route;

// Perfil del usuario autenticado (HU-06 consultar, HU-07 actualizar)
Route::middleware('auth')->group(function () {
    Route::get('/perfil', [PerfilController::class, 'mostrar'])->name('perfil.mostrar');
    Route::get('/perfil/editar', [PerfilController::class, 'editar'])->name('perfil.editar');
    Route::put('/perfil', [PerfilController::class, 'actualizar'])->name('perfil.actualizar');
});