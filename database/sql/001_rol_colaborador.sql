-- El rol "Empleado" pasa a llamarse "Colaborador", como en los documentos del proyecto.
UPDATE t_roles
SET nombre_rol = 'Colaborador'
WHERE nombre_rol = 'Empleado';

