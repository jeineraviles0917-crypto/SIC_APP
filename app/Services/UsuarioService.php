<?php

namespace App\Services;

use App\Models\Usuario;
use App\Repositories\Contracts\RolRepositoryInterface;
use App\Repositories\Contracts\UsuarioRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\Hash;

class UsuarioService
{
    private const MAX_INTENTOS = 3;

    public function __construct(
        private UsuarioRepositoryInterface $usuarios,
        private RolRepositoryInterface $roles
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
        $usuario = $this->obtenerUsuario($id);

        if ($usuario->estado_cuenta !== 'Bloqueado') {
            throw new DomainException('La cuenta no está bloqueada.');
        }

        $this->usuarios->reiniciarIntentos($usuario);

        return $this->usuarios->cambiarEstadoCuenta($usuario, 'Activo');
    }

    public function activarInactivarCuenta(int $id, int $actorId): Usuario
    {
        $usuario = $this->obtenerUsuario($id);

        if ((int) $usuario->id_usuario === $actorId) {
            throw new DomainException('No puede cambiar el estado de su propia cuenta.');
        }

        if ($usuario->estado_cuenta === 'Bloqueado') {
            throw new DomainException('La cuenta está bloqueada. Use la opción Desbloquear.');
        }

        if ($usuario->estado_cuenta === 'Activo') {
            return $this->usuarios->cambiarEstadoCuenta($usuario, 'Inactivo');
        }

        $this->usuarios->reiniciarIntentos($usuario);

        return $this->usuarios->cambiarEstadoCuenta($usuario, 'Activo');
    }

    public function asignarRol(int $id, int $idRol, int $actorId): Usuario
    {
        $usuario = $this->obtenerUsuario($id);

        if ((int) $usuario->id_usuario === $actorId) {
            throw new DomainException('No puede cambiar su propio rol.');
        }

        $rol = $this->roles->findById($idRol);

        if (! $rol) {
            throw new DomainException('El rol no existe.');
        }

        if ($rol->estado_rol !== 'Activo') {
            throw new DomainException('El rol no está activo.');
        }

        return $this->usuarios->save(['id_rol' => $idRol], $id);
    }

    private function obtenerUsuario(int $id): Usuario
    {
        $usuario = $this->usuarios->findById($id);

        if (! $usuario) {
            throw new DomainException('El usuario no existe.');
        }

        return $usuario;
    }
}