<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\RolController;
use Illuminate\Support\Facades\Route;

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
    Route::get('/roles', [RolController::class, 'index'])->name('roles.index');
});

    Route::get('/roles', [RolController::class, 'index'])
        ->middleware('rol:Administrador')
        ->name('roles.index');