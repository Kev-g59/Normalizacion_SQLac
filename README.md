# Normalización de la tabla Universidad

## Tabla original

```sql
CREATE TABLE Universidad (
  EstudianteID int,
  NombreEstudiante varchar(100),
  CursoID int,
  NombreCurso varchar(100),
  ProfesorID int,
  NombreProfesor varchar(100),
  Departamento varchar(100)
);
```

Esta tabla guarda todo en un solo lugar, por eso los nombres de los estudiantes, cursos, profesores y departamentos se repiten en muchas filas.

## 1. Primera Forma Normal (1FN)

- Cada columna ya tiene un solo valor (valores atómicos), así que la tabla cumple 1FN.
- Se identificó que cada fila se reconoce por la combinación de EstudianteID, CursoID y ProfesorID.

## 2. Segunda Forma Normal (2FN)

Había dependencias parciales: algunos campos dependían solo de una parte de la clave.

- NombreEstudiante depende solo de EstudianteID.
- NombreCurso depende solo de CursoID.
- NombreProfesor y Departamento dependen solo de ProfesorID.

Acciones:

- Se crearon las tablas **Estudiantes**, **Cursos** y **Profesores**, cada una con su propia clave primaria.
- Se crearon las tablas **Inscripciones** (qué estudiante está en qué curso) y **Asignaciones** (qué profesor dicta qué curso), con clave primaria compuesta y claves foráneas.

## 3. Tercera Forma Normal (3FN)

En Profesores quedaba una dependencia transitiva: ProfesorID → Departamento. El nombre del departamento se repetía por cada profesor.

Acciones:

- Se creó la tabla **Departamentos** con DepartamentoID y NombreDepartamento.
- En Profesores se reemplazó el campo Departamento por **DepartamentoID**, como clave foránea hacia Departamentos.

## 4. Forma Normal de Boyce-Codd (BCNF)

- Se revisó que en cada tabla todo determinante sea una clave candidata.
- Ninguna tabla tiene un campo que dependa de algo distinto a su clave primaria, así que todas cumplen BCNF y no fue necesario hacer más cambios.
- Inscripciones y Asignaciones solo guardan su clave compuesta, por lo que tampoco tienen dependencias multivaluadas (4FN).

## Resultado

| Tabla | Clave primaria | Claves foráneas |
|---|---|---|
| Departamentos | DepartamentoID | |
| Estudiantes | EstudianteID | |
| Cursos | CursoID | |
| Profesores | ProfesorID | DepartamentoID |
| Inscripciones | EstudianteID, CursoID | EstudianteID, CursoID |
| Asignaciones | ProfesorID, CursoID | ProfesorID, CursoID |

## Diagrama E-R

![Diagrama E-R](Diagrama_Universidad.png)

## Archivos

- `universidad.sql`: creación de la base de datos y las tablas (DDL).
- `Diagrama_Universidad.png`: diagrama E-R generado en MySQL Workbench.
- `README.md`: esta documentación.
