<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware): void {
                $middleware->alias([
            'rol' => \App\Http\Middleware\RolMiddleware::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        // Las reglas de la base de datos (triggers y claves únicas) se muestran como mensaje en el formulario
        $exceptions->render(function (\Illuminate\Database\QueryException $e, \Illuminate\Http\Request $request) {
            $estado = $e->errorInfo[0] ?? null;
            $codigo = $e->errorInfo[1] ?? null;

            if ($request->isMethod('GET') || ($estado !== '45000' && $codigo !== 1062)) {
                return null;
            }

            $mensaje = $codigo === 1062
                ? 'Ya existe un registro con esos datos.'
                : $e->errorInfo[2];

            return back()->withInput()->withErrors(['bd' => $mensaje]);
        });
        //
    })->create();
