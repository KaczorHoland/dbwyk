
create table pracownik 
(id_pracownik INT PRIMARY KEY AUTO_INCREMENT, 
imie varchar(40) not null, 
nazwisko varchar(60) not null, 
data_urodzenia date not null);

insert into pracownik(imie, nazwisko, data_urodzenia)
values
('Dawid','Jasper','1987-04-06'),
('Dominik','Gatujin','2006-01-01'),
('Ufo','Ofu','2020-11-11');

update pracownik 
set imie = "ufofo"
where nazwisko = "Ofu";

select * from pracownik;
select * from zadanie;


create table zadanie(
id_zadania int primary key auto_increment,
nazwa_zadania varchar(150) not null,
priorytet enum('normalny','wysoki','niski'),
opis longtext null,
pracownik int,
foreign key(pracownik)
	references pracownik(id_pracownik)
);

insert into zadanie(nazwa_zadania, priorytet, opis)
values(
'umyj zlew','niski','umyj bo brudny tego typ benc'),
('smieci','wysoki','wysoki bo smierdzi wyrzuc smieci'),
('nie wiem','normalny','zastanwiaj sie nad losami swojego zycia');

alter table zadanie
alter priorytet set default 'normalny';

create table projekt(id_projekt int primary key auto_increment, nazwa_projektu varchar(150), data_rozpoczecia date, data_zakonczenia date null);

alter table projekt
add Menadzer_projektu int,
add constraint fk_menadzer
foreign key(Menadzer_projektu) 
references pracownik(id_pracownik);

insert into projekt(nazwa_projektu, data_rozpoczecia,Menadzer_projektu)
values(
'jakisprojekt','2026-04-20',(select id_pracownik from pracownik where nazwisko='Ofu')),
('siemaeniu123','2020-01-01',(select id_pracownik from pracownik where nazwisko="Gatujin"));

alter table zadanie 
add projekt int,
add constraint fk_projekt
foreign key(projekt)
references projekt(id_projekt)
on delete cascade;

alter table zadanie
drop foreign key fk_projekt;

alter table zadanie
drop projekt;

update zadanie
set projekt = '2'
where id_zadania =2;

create table sprint(
id_sprintu int primary key auto_increment,
numer_sprintu int unsigned,
data_rozpoczecia date,
data_zakonczenia date);

alter table zadanie
add sprint int null,
add constraint fk_sprint
foreign key(sprint)
references sprint(id_sprintu) on delete set null;

insert into sprint(numer_sprintu,data_rozpoczecia,data_zakonczenia)
values
('1','2026-07-08','2026-07-09'),
('2','2026-08-06','2026-12-12');

create table status(
id_statusu int primary key auto_increment,
nazwa_statusu varchar(20)
);
insert into status(nazwa_statusu)
values('status1'),
('status2'),
('status3');

create table zadanie_has_status(
id_zdarzenia int primary key auto_increment,
id_zadania int,
foreign key(id_zadania)
references zadanie(id_zadania));

alter table zadanie_has_status
add id_statusu int,
add constraint fkstatusu
foreign key(id_statusu)
references status(id_statusu);

alter table zadanie_has_status
add data_zdarzenia datetime default(current_timestamp());

insert into zadanie_has_status(id_zadania,id_statusu)
values(1,2),(2,3);


delete from projekt where id_projekt = 1;


 
