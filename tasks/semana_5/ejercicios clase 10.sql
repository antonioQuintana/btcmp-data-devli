--Relacion de 1:1 entre conductores y vehiculos
create table conductores (
    id serial primary key,
    nombre varchar(100) not null,
    licencia varchar(30) not null unique,
    fecha_ingreso date not null default current_date
);

create table vehiculos (
    id serial primary key,
    patente varchar(15) not null unique,
    modelo varchar(100) not null,
    conductor_id integer unique references conductores(id)
);
--Relacion de 1:N entre profesores y clases
create table profesores (
    id serial primary key,
    nombre varchar(100) not null,
    especialidad varchar(100),
    fecha_contratacion date not null default current_date
);

create table clases (
    id serial primary key,
    nombre varchar(100) not null,
    horario varchar(50),
    profesor_id integer not null references profesores(id)
);
--Realcion de N:N entre paciententes y enfermedades
create table pacientes (
    id serial primary key,
    nombre varchar(100) not null,
    fecha_nacimiento date,
    telefono varchar(30)
);

create table enfermedades (
    id serial primary key,
    nombre varchar(100) not null,
    descripcion text,
    nivel_gravedad varchar(20) not null check (nivel_gravedad in ('leve', 'moderada', 'grave'))
);
--tabla intermedia en la reacion N:N
create table pacientes_enfermedades (
    paciente_id integer not null references pacientes(id),
    enfermedad_id integer not null references enfermedades(id),
    fecha_diagnostico date not null default current_date,
    primary key (paciente_id, enfermedad_id)
); 
/*aca me parece que conviene poner una pk propia por si el mismo paciente
tiene la misma enfermedad mas adelante, habria un conflicto en la pk
si fuera como un historial clinico, porque tiene fecha de diagnostico, 
pero bueno seguimos como dice la consigna por ahora*/

-- Datos 1:1
INSERT INTO conductores (nombre, licencia, fecha_ingreso) VALUES
('Juan Pérez', 'LIC-1001', '2023-03-10'),
('María Gómez', 'LIC-1002', '2023-06-22'),
('Lucas Díaz', 'LIC-1003', '2024-01-15');

INSERT INTO vehiculos (patente, modelo, conductor_id) VALUES
('AA123BB', 'Toyota Corolla', 1),
('AF456CD', 'Ford Ranger', 2),
('AG789EF', 'Peugeot 208', 3);

-- Datos 1:N (el profesor 1 dicta dos clases)
INSERT INTO profesores (nombre, especialidad, fecha_contratacion) VALUES
('Laura Martínez', 'Bases de Datos', '2021-02-01'),
('Carlos Ruiz', 'Ingeniería de Datos', '2022-08-15'),
('Sofía Herrera', 'Estadística', '2023-04-10');

INSERT INTO clases (nombre, horario, profesor_id) VALUES
('SQL Inicial', 'Lunes 18:00 a 20:00', 1),
('Modelado Relacional', 'Miércoles 18:00 a 20:00', 1),
('Pipelines ETL', 'Jueves 19:00 a 21:00', 2);

-- Datos N:N
INSERT INTO pacientes (nombre, fecha_nacimiento, telefono) VALUES
('Mateo Silva', '1990-05-14', '3794-112233'),
('Valentina López', '1985-11-28', '3794-445566'),
('Andrés Castro', '2001-02-03', '3794-778899');

INSERT INTO enfermedades (nombre, descripcion, nivel_gravedad) VALUES
('Rinitis alérgica', 'Inflamación de la mucosa nasal', 'leve'),
('Hipertensión arterial', 'Presión arterial elevada crónica', 'moderada'),
('Neumonía bilateral', 'Infección pulmonar aguda en ambos pulmones', 'grave');

INSERT INTO pacientes_enfermedades (paciente_id, enfermedad_id, fecha_diagnostico) VALUES
(1, 1, '2024-05-10'),
(1, 2, '2024-08-20'),
(2, 2, '2024-03-12'),
(3, 3, '2024-11-02');

-- PRUEBA DE CONSTRAINT 1:1 (INSERT QUE FALLA)
-- Intento de asignar un segundo vehículo al conductor_id = 1

INSERT INTO vehiculos (patente, modelo, conductor_id)
VALUES ('AH999ZZ', 'Chevrolet Cruze', 1);

-- Error que devuelve PostgreSQL:
-- ERROR:  duplicate key value violates unique constraint "vehiculos_conductor_id_key"
-- DETAIL:  Key (conductor_id)=(1) already exists.

--otros insert que fallan
--duplicacion de pk
insert into conductores( id,nombre, licencia)
values(1,'antonio','lic-2020');
--nombre nulo
insert into conductores(licencia)
values('lic-2020'); 
--licencia no unica
insert into conductores(nombre,licencia)
values('yisus','lic-2020'); --insertó

insert into conductores(nombre,licencia)
values('bren','lic-2020'); --Detail: Key (licencia)=(lic-2020) already exists

---- nivel_gravedad fuera de los valores permitidos por check
insert into enfermedades (nombre, descripcion, nivel_gravedad)
values ('migraña aguda', 'dolor de cabeza intenso', 'critica');
-- ERROR:  new row for relation "enfermedades" violates check constraint "enfermedades_nivel_gravedad_check"
-- DETAIL:  Failing row contains (4, migraña aguda, dolor de cabeza intenso, critica).