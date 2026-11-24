<?php

namespace App\Services;

use App\Models\Usuario;
use App\Repositories\Contracts\UsuarioRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\Hash;

class UsuarioService
{
    private const MAX_INTENTOS = 3;

    public function __construct(
        private UsuarioRepositoryInterface $usuarios
    ) {
    }

    public function listarUsuarios(): Collection
    {
        return $this->usuarios->findAll();
    }

    public function iniciarSesion(string $nombreUsuario, string $contrasena): Usuario
    {
        $usuario = $this->usuarios->findByNombreUsuario($nombreUsuario);

        if (! $usuario) {
            throw new DomainException('Usuario o contraseña incorrectos.');
        }

        if ($usuario->estado_cuenta === 'Bloqueado') {
            throw new DomainException('La cuenta está bloqueada. Contacte al Administrador.');
        }

        if ($usuario->estado_cuenta !== 'Activo') {
            throw new DomainException('La cuenta no está activa.');
        }

        if (! Hash::check($contrasena, $usuario->contrasena_almacenada)) {
            $usuario = $this->usuarios->registrarIntentoFallido($usuario);

            if ($usuario->intentos_fallidos >= self::MAX_INTENTOS) {
                $this->usuarios->cambiarEstadoCuenta($usuario, 'Bloqueado');

                throw new DomainException(
                    'Cuenta bloqueada por superar los intentos permitidos. Contacte al Administrador.'
                );
            }

            $restantes = self::MAX_INTENTOS - $usuario->intentos_fallidos;

            throw new DomainException(
                "Usuario o contraseña incorrectos. Intentos restantes: {$restantes}."
            );
        }

        if ($usuario->intentos_fallidos > 0) {
            $this->usuarios->reiniciarIntentos($usuario);
        }

        return $usuario;
    }

    public function desbloquearCuenta(int $id): Usuario
    {
        $usuario = $this->usuarios->findById($id);

        if (! $usuario) {
            throw new DomainException('El usuario no existe.');
        }

        if ($usuario->estado_cuenta !== 'Bloqueado') {
            throw new DomainException('La cuenta no está bloqueada.');
        }

        $this->usuarios->reiniciarIntentos($usuario);

        return $this->usuarios->cambiarEstadoCuenta($usuario, 'Activo');
    }
}