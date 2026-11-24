<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\RolController;

Route::get('/', function () {
    return view('welcome');
});
Route::get('/roles', [RolController::class, 'index'])->name('roles.index');