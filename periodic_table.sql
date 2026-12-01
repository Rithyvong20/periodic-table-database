CREATE DATABASE periodic_table;
\connect periodic_table

BEGIN;

CREATE TABLE elements (
    atomic_number integer PRIMARY KEY,
    symbol varchar(2) NOT NULL UNIQUE,
    name varchar(40) NOT NULL UNIQUE
);

CREATE TABLE types (
    type_id integer PRIMARY KEY,
    type varchar(30) NOT NULL UNIQUE
);

CREATE TABLE properties (
    atomic_number integer PRIMARY KEY REFERENCES elements (atomic_number),
    atomic_mass numeric NOT NULL,
    melting_point_celsius numeric NOT NULL,
    boiling_point_celsius numeric NOT NULL,
    type_id integer NOT NULL REFERENCES types (type_id)
);

INSERT INTO types VALUES (1, 'metal'), (2, 'metalloid'), (3, 'nonmetal');

INSERT INTO elements VALUES
    (1, 'H', 'Hydrogen'),
    (2, 'He', 'Helium'),
    (3, 'Li', 'Lithium'),
    (4, 'Be', 'Beryllium'),
    (5, 'B', 'Boron'),
    (6, 'C', 'Carbon'),
    (7, 'N', 'Nitrogen'),
    (8, 'O', 'Oxygen'),
    (9, 'F', 'Fluorine'),
    (10, 'Ne', 'Neon');

INSERT INTO properties VALUES
    (1, 1.008, -259.1, -252.9, 3),
    (2, 4.0026, -272.2, -269, 3),
    (3, 6.94, 180.54, 1342, 1),
    (4, 9.0122, 1287, 2470, 1),
    (5, 10.81, 2075, 4000, 2),
    (6, 12.011, 3550, 4027, 3),
    (7, 14.007, -210.1, -195.8, 3),
    (8, 15.999, -218, -183, 3),
    (9, 18.998, -220, -188.1, 3),
    (10, 20.18, -248.6, -246.1, 3);

COMMIT;
