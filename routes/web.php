<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

require __DIR__.'/auth.php';
require __DIR__.'/perfil.php';
require __DIR__.'/solicitudes.php';
require __DIR__.'/personal.php';
require __DIR__.'/novedades.php';
require __DIR__.'/admin.php';