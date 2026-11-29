<?php

namespace App\Providers;

use App\Repositories\CargoRepository;
use App\Repositories\Contracts\CargoRepositoryInterface;
use Illuminate\Support\ServiceProvider;

class AdministracionServiceProvider extends ServiceProvider
{
    /**
     * @var array<class-string, class-string>
     */
    public $bindings = [
        CargoRepositoryInterface::class => CargoRepository::class,
        // Paso 17: agrega aquí TipoSolicitudRepositoryInterface => TipoSolicitudRepository
        // (y sus dos `use` arriba)
    ];
}