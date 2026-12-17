<?php

use App\Http\Controllers\AspiranteController;
use App\Http\Controllers\EmpleadoJefeController;
use App\Http\Controllers\IngresoController;
use App\Http\Controllers\VacanteController;
use Illuminate\Support\Facades\Route;

// Talento Humano, Administrador y Jefe Inmediato: Aspirantes (HU-25), Vacantes (HU-36, HU-37), Ingresos (HU-26, HU-39 a HU-42) y Jefes (HU-30)
Route::middleware(['auth', 'rol:Administrador,Talento Humano,Jefe Inmediato'])->group(function () {
    Route::get('/aspirantes', [AspiranteController::class, 'index'])->name('aspirantes.index');
    Route::get('/aspirantes/crear', [AspiranteController::class, 'crear'])->name('aspirantes.crear');
    Route::post('/aspirantes', [AspiranteController::class, 'guardar'])->name('aspirantes.guardar');
    Route::get('/aspirantes/{id}/editar', [AspiranteController::class, 'editar'])
        ->whereNumber('id')->name('aspirantes.editar');
    Route::put('/aspirantes/{id}', [AspiranteController::class, 'actualizar'])
        ->whereNumber('id')->name('aspirantes.actualizar');

    Route::get('/vacantes', [VacanteController::class, 'index'])->name('vacantes.index');
    Route::get('/vacantes/crear', [VacanteController::class, 'crear'])->name('vacantes.crear');
    Route::post('/vacantes', [VacanteController::class, 'guardar'])->name('vacantes.guardar');
    Route::get('/vacantes/{id}/editar', [VacanteController::class, 'editar'])
        ->whereNumber('id')->name('vacantes.editar');
    Route::put('/vacantes/{id}', [VacanteController::class, 'actualizar'])
        ->whereNumber('id')->name('vacantes.actualizar');

    Route::get('/ingresos', [IngresoController::class, 'index'])->name('ingresos.index');
    Route::get('/ingresos/crear', [IngresoController::class, 'crear'])->name('ingresos.crear');
    Route::post('/ingresos', [IngresoController::class, 'guardar'])->name('ingresos.guardar');
    Route::get('/ingresos/{id}/editar', [IngresoController::class, 'editar'])
        ->whereNumber('id')->name('ingresos.editar');
    Route::put('/ingresos/{id}', [IngresoController::class, 'actualizar'])
        ->whereNumber('id')->name('ingresos.actualizar');

    Route::get('/empleado-jefes', [EmpleadoJefeController::class, 'index'])->name('jefes.index');
    Route::post('/empleado-jefes', [EmpleadoJefeController::class, 'guardar'])->name('jefes.guardar');
    Route::patch('/empleado-jefes/{id}/finalizar', [EmpleadoJefeController::class, 'finalizar'])
        ->whereNumber('id')->name('jefes.finalizar');
});
