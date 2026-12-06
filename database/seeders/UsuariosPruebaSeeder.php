<?php

namespace Database\Seeders;

use App\Models\Usuario;
use Illuminate\Database\Seeder;

class UsuariosPruebaSeeder extends Seeder
{
    /**
     * Asigna la contraseña de desarrollo a los usuarios de prueba del dump.
     * Uso: php artisan db:seed --class=UsuariosPruebaSeeder
     */
    public function run(): void
    {
        if (app()->environment('production')) {
            $this->command->error('Este seeder es solo para desarrollo.');

            return;
        }

        Usuario::query()->each(
            fn (Usuario $usuario) => $usuario->update(['contrasena_almacenada' => 'Sic2026*'])
        );

        $this->command->info('Contraseña de desarrollo asignada a los usuarios de prueba.');
    }
}