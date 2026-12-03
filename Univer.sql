CREATE DATABASE IF NOT EXISTS Universidad;
USE Universidad;

CREATE TABLE Departamentos (
  DepartamentoID int PRIMARY KEY,
  NombreDepartamento varchar(100) NOT NULL
);

CREATE TABLE Estudiantes (
  EstudianteID int PRIMARY KEY,
  NombreEstudiante varchar(100) NOT NULL
);

CREATE TABLE Cursos (
  CursoID int PRIMARY KEY,
  NombreCurso varchar(100) NOT NULL
);

CREATE TABLE Profesores (
  ProfesorID int PRIMARY KEY,
  NombreProfesor varchar(100) NOT NULL,
  DepartamentoID int NOT NULL,
  FOREIGN KEY (DepartamentoID) REFERENCES Departamentos(DepartamentoID)
);

CREATE TABLE Inscripciones (
  EstudianteID int,
  CursoID int,
  PRIMARY KEY (EstudianteID, CursoID),
  FOREIGN KEY (EstudianteID) REFERENCES Estudiantes(EstudianteID),
  FOREIGN KEY (CursoID) REFERENCES Cursos(CursoID)
);

CREATE TABLE Asignaciones (
  ProfesorID int,
  CursoID int,
  PRIMARY KEY (ProfesorID, CursoID),
  FOREIGN KEY (ProfesorID) REFERENCES Profesores(ProfesorID),
  FOREIGN KEY (CursoID) REFERENCES Cursos(CursoID)
);
