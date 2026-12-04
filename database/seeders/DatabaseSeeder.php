<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seeders de desarrollo del SIC.
     */
    public function run(): void
    {
        $this->call(UsuariosPruebaSeeder::class);
    }
}