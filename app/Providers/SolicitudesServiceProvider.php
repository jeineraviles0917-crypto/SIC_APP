<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class SolicitudesServiceProvider extends ServiceProvider
{
    public $bindings = [
        // Interfaz del repositorio => repositorio, del módulo de solicitudes
    ];
}