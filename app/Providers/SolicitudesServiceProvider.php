<?php

namespace App\Providers;

use App\Repositories\AutorizacionRepository;
use App\Repositories\Contracts\AutorizacionRepositoryInterface;
use App\Repositories\Contracts\SolicitudRepositoryInterface;
use App\Repositories\SolicitudRepository;
use Illuminate\Support\ServiceProvider;

class SolicitudesServiceProvider extends ServiceProvider
{
    /**
     * @var array<class-string, class-string>
     */
    public $bindings = [
        SolicitudRepositoryInterface::class => SolicitudRepository::class,
        AutorizacionRepositoryInterface::class => AutorizacionRepository::class,
    ];
}