create table autores (
    id serial primary key,
    nombre varchar(100) not null,
    nacionalidad varchar(50)
);

-- relacion 1:n (autores -> libros): un autor escribe muchos libros, cada libro tiene un solo autor
create table libros (
    id serial primary key,
    titulo varchar(150) not null,
    isbn varchar(20) not null unique,
    stock integer not null default 1 check (stock >= 0),
    autor_id integer not null references autores(id)
);

create table socios (
    id serial primary key,
    nombre varchar(100) not null,
    dni varchar(15) not null unique,
    email varchar(100) unique,
    fecha_alta date not null default current_date
);

-- relacion 1:1 (socios <-> carnets): cada socio tiene un unico carnet (fk socio_id con unique)
create table carnets (
    id serial primary key,
    numero_carnet varchar(20) not null unique,
    fecha_emision date not null default current_date,
    estado varchar(20) not null default 'activo' check (estado in ('activo', 'suspendido', 'vencido')),
    socio_id integer not null unique references socios(id)
);

-- relacion 1:n (socios -> prestamos): un socio puede realizar muchos prestamos
create table prestamos (
    id serial primary key,
    socio_id integer not null references socios(id),
    fecha_prestamo date not null default current_date,
    fecha_devolucion date,
    estado varchar(20) not null default 'pendiente' check (estado in ('pendiente', 'devuelto', 'vencido'))
);

-- relacion n:n (prestamos <-> libros): un prestamo incluye varios libros y un libro aparece en varios prestamos
create table prestamo_libros (
    prestamo_id integer not null references prestamos(id),
    libro_id integer not null references libros(id),
    cantidad integer not null default 1 check (cantidad > 0),
    primary key (prestamo_id, libro_id)
);


insert into autores (nombre, nacionalidad) values
('jorge luis borges', 'argentina'),
('julio cortazar', 'argentina'),
('gabriel garcia marquez', 'colombia');

insert into libros (titulo, isbn, stock, autor_id) values
('ficciones', '978-9500729000', 5, 1),
('el aleph', '978-9500729017', 3, 1),
('rayuela', '978-9870412001', 4, 2),
('cien años de soledad', '978-9500725002', 6, 3);

insert into socios (nombre, dni, email) values
('ana perez', '38111222', 'ana@mail.com'),
('marcos gomez', '40333444', 'marcos@mail.com'),
('lucia fernandez', '42555666', 'lucia@mail.com');

insert into carnets (numero_carnet, estado, socio_id) values
('car-0001', 'activo', 1),
('car-0002', 'activo', 2),
('car-0003', 'suspendido', 3);

insert into prestamos (socio_id, fecha_prestamo, fecha_devolucion, estado) values
(1, '2026-11-20', '2026-11-27', 'devuelto'),
(1, '2026-12-10', null, 'pendiente'),
(2, '2026-12-01', null, 'vencido');

insert into prestamo_libros (prestamo_id, libro_id, cantidad) values
(1, 1, 1),
(1, 3, 1),
(2, 2, 1),
(3, 4, 2);

--transaccion ok
begin;
-- 1) crear el prestamo para el socio 2
insert into prestamos (socio_id, estado)
values (2, 'pendiente');

-- 2) asociar los libros al prestamo recien creado usando currval()
insert into prestamo_libros (prestamo_id, libro_id, cantidad) values
(currval('prestamos_id_seq'), 1, 1),
(currval('prestamos_id_seq'), 3, 2);

-- 3) descontar el stock en libros
update libros set stock = stock - 1 where id = 1;
update libros set stock = stock - 2 where id = 3;

commit;

-- transaccion fallida (begin / rollback): intento de prestar mas stock del disponible

-- begin;
-- insert into prestamos (socio_id, estado) values (1, 'pendiente');
-- update libros set stock = stock - 100 where id = 1;
-- ERROR:  new row for relation "libros" violates check constraint "libros_stock_check"
-- rollback;
-- (el prestamo insertado antes del error se deshace completo y no queda a medias)