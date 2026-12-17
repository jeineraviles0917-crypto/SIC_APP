<?php

namespace App\Providers;

use App\Repositories\AspiranteRepository;
use App\Repositories\Contracts\AspiranteRepositoryInterface;
use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use App\Repositories\Contracts\IngresoRepositoryInterface;
use App\Repositories\Contracts\VacanteRepositoryInterface;
use App\Repositories\EmpleadoJefeRepository;
use App\Repositories\EmpleadoRepository;
use App\Repositories\IngresoRepository;
use App\Repositories\VacanteRepository;
use Illuminate\Support\ServiceProvider;

class PersonalServiceProvider extends ServiceProvider
{
    /**
     * @var array<class-string, class-string>
     */
    public $bindings = [
        EmpleadoRepositoryInterface::class => EmpleadoRepository::class,
        EmpleadoJefeRepositoryInterface::class => EmpleadoJefeRepository::class,
        AspiranteRepositoryInterface::class => AspiranteRepository::class,
        VacanteRepositoryInterface::class => VacanteRepository::class,
        IngresoRepositoryInterface::class => IngresoRepository::class,
    ];
}
