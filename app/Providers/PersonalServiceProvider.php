<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class PersonalServiceProvider extends ServiceProvider
{
    public $bindings = [
        // Interfaz del repositorio => repositorio, del módulo de personal
    ];
}