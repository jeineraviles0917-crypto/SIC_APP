<?php

use App\Http\Controllers\CargoController;
use App\Http\Controllers\RolController;
use App\Http\Controllers\UsuarioController;
use Illuminate\Support\Facades\Route;

// Solo Administrador: roles (HU-28), usuarios (HU-08, HU-09), tipos de solicitud (HU-22)
Route::middleware(['auth', 'rol:Administrador'])->group(function () {
    Route::get('/roles', [RolController::class, 'index'])->name('roles.index');
    Route::get('/roles/crear', [RolController::class, 'crear'])->name('roles.crear');
    Route::post('/roles', [RolController::class, 'guardar'])->name('roles.guardar');
    Route::get('/roles/{id}/editar', [RolController::class, 'editar'])
        ->whereNumber('id')->name('roles.editar');
    Route::put('/roles/{id}', [RolController::class, 'actualizar'])
        ->whereNumber('id')->name('roles.actualizar');
    Route::patch('/roles/{id}/estado', [RolController::class, 'cambiarEstado'])
        ->whereNumber('id')->name('roles.estado');

    Route::get('/usuarios', [UsuarioController::class, 'index'])->name('usuarios.index');
    Route::patch('/usuarios/{id}/desbloquear', [UsuarioController::class, 'desbloquear'])
        ->whereNumber('id')->name('usuarios.desbloquear');
    Route::patch('/usuarios/{id}/estado', [UsuarioController::class, 'cambiarEstado'])
        ->whereNumber('id')->name('usuarios.estado');
    Route::patch('/usuarios/{id}/rol', [UsuarioController::class, 'asignarRol'])
        ->whereNumber('id')->name('usuarios.rol');

    // Tipos de solicitud (Paso 17): agrega aquí sus 6 rutas cuando lo apliques
});

// Administrador y Talento Humano: cargos (HU-29)
Route::middleware(['auth', 'rol:Administrador,Talento Humano'])->group(function () {
    Route::get('/cargos', [CargoController::class, 'index'])->name('cargos.index');
    Route::get('/cargos/crear', [CargoController::class, 'crear'])->name('cargos.crear');
    Route::post('/cargos', [CargoController::class, 'guardar'])->name('cargos.guardar');
    Route::get('/cargos/{id}/editar', [CargoController::class, 'editar'])
        ->whereNumber('id')->name('cargos.editar');
    Route::put('/cargos/{id}', [CargoController::class, 'actualizar'])
        ->whereNumber('id')->name('cargos.actualizar');
    Route::patch('/cargos/{id}/estado', [CargoController::class, 'cambiarEstado'])
        ->whereNumber('id')->name('cargos.estado');
});