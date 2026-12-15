create table megbizas_archivum (id number primary key,
ingatlan_id number not null
, ugynok_id number not null
, statusz varchar2(20) not null
, iranyar number not null
)tablespace users;


CREATE OR REPLACE PROCEDURE prc_megbizas_szinkron IS
BEGIN
  MERGE INTO megbizas_archivum a
  USING megbizas m
  ON (a.id = m.id)
  WHEN NOT MATCHED THEN
    INSERT
      (id
      ,ingatlan_id
      ,ugynok_id
      ,statusz
      ,iranyar)
    VALUES
      (m.id
      ,m.ingatlan_id
      ,m.ugynok_id
      ,m.statusz
      ,m.iranyar);

EXCEPTION
  WHEN OTHERS THEN
    dbms_output.put_line('Hiba a szinkronizalas soran' || SQLERRM);
END prc_megbizas_szinkron;
/


SELECT * FROM megbizas_archivum;
