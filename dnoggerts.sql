create database nogerts;
use nogerts;

create table Cliente (
	Id int primary key auto_increment,
    Nome varchar(100),
    Sexo char(1),
    DtaNasc datetime
);

create table ClienteEstrangeiro (
	ClienteId int primary key,
    Passapote varchar(20),
    foreign key (ClienteId)
		references Cliente(Id)
);

create table Telefone (
	ClienteId int,
    Numero numeric(14),
    primary key(ClienteId, Numero),
	foreign key (ClienteId)
		references Cliente(Id)
);

insert into Cliente
(Id, Nome, Sexo, DtaNasc)
values
(1, 'Evandro Zatti', 'M', '1976-01-22');

insert into Cliente
(Nome, Sexo, DtaNasc)
values
('Katy Perry', 'F', '1980-01-01'),
('Charles', 'M', '1990-02-05');

select * from cliente;
select Nome, DtaNasc from cliente;

select Nome, DtaNasc
from cliente
where Year (DtaNasc) >= 1980;
