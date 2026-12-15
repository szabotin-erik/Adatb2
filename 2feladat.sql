create table ingatlan (ingatlan_id number
,helyrajzi_szam varchar2(40) not null,
 telepules varchar(100) not null,
  energia_kod char(1) not null,
   alapterulet number(6,2) not null
   )tablespace users;

create table ugynok (ugynok_id number,
ugynok_nev varchar2(50) not null
, telefonszam varchar2(20 )not null
, szakterulet varchar2(50) not null
, alapber number not null
)tablespace users;

create table megbizas (id number,
ingatlan_id number not null
, ugynok_id number not null
, leiras varchar2(200)
, statusz varchar2(20) not null
, iranyar number not null
, hatarido date not null) tablespace users;

alter table ingatlan 
add constraint ingatlan_pk primary key (ingatlan_id);
alter table ugynok 
add constraint ugynok_pk primary key (ugynok_id);
alter table megbizas 
add constraint megbizas_pk primary key (id);

alter table megbizas 
add constraint m_ingatlan_fk foreign key (ingatlan_id) references ingatlan(ingatlan_id);
alter table megbizas 
add constraint m_ugynok_fk foreign key (ugynok_id) references ugynok(ugynok_id);

alter table ingatlan 
add constraint ingatlan_uq unique (helyrajzi_szam);
alter table ugynok 
add constraint ugynok_uq unique  (telefonszam);

alter table ingatlan 
add constraint alapt_ingatlan_ck check (alapterulet>0);
alter table ugynok 
add constraint alap_ugynok_ck check (alapber>0);
alter table megbizas 
add constraint iranyar_megbizas_ck check  (iranyar>0);

alter table ugynok 
add constraint nev_ugynok_ck check (length(ugynok_nev)>=8);
