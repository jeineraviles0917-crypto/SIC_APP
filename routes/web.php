<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\RolController;
use App\Http\Controllers\UsuarioController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\CargoController;

Route::get('/', function () {
    return view('welcome');
});

Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'mostrarLogin'])->name('login');
    Route::post('/login', [AuthController::class, 'iniciarSesion'])->name('login.enviar');
});

Route::middleware('auth')->group(function () {
    Route::get('/dashboard', fn () => view('dashboard'))->name('dashboard');
    Route::post('/logout', [AuthController::class, 'cerrarSesion'])->name('logout');
});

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