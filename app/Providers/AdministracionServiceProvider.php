<?php

namespace App\Providers;

use App\Repositories\CargoRepository;
use App\Repositories\Contracts\CargoRepositoryInterface;
use App\Repositories\Contracts\TipoSolicitudRepositoryInterface;
use App\Repositories\TipoSolicitudRepository;
use Illuminate\Support\ServiceProvider;

class AdministracionServiceProvider extends ServiceProvider
{
    /**
     * @var array<class-string, class-string>
     */
    public $bindings = [
        CargoRepositoryInterface::class => CargoRepository::class,
        TipoSolicitudRepositoryInterface::class => TipoSolicitudRepository::class,
    ];
}