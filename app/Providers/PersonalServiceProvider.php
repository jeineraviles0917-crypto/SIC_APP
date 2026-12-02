<?php

namespace App\Providers;

use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use App\Repositories\EmpleadoJefeRepository;
use App\Repositories\EmpleadoRepository;
use Illuminate\Support\ServiceProvider;

class PersonalServiceProvider extends ServiceProvider
{
    /**
     * @var array<class-string, class-string>
     */
    public $bindings = [
        EmpleadoRepositoryInterface::class => EmpleadoRepository::class,
        EmpleadoJefeRepositoryInterface::class => EmpleadoJefeRepository::class,
    ];
}