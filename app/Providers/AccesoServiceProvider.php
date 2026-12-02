<?php

namespace App\Providers;

use App\Repositories\Contracts\RolRepositoryInterface;
use App\Repositories\Contracts\UsuarioRepositoryInterface;
use App\Repositories\RolRepository;
use App\Repositories\UsuarioRepository;
use Illuminate\Support\ServiceProvider;

class AccesoServiceProvider extends ServiceProvider
{
    /**
     * @var array<class-string, class-string>
     */
    public $bindings = [
        RolRepositoryInterface::class => RolRepository::class,
        UsuarioRepositoryInterface::class => UsuarioRepository::class,
    ];
}