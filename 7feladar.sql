create table hivas_naplo (
hivas_ideje timestamp default systimestamp not null,
eljaras_neve varchar2(100) not null,
parameterek varchar2(500) not null,
statusz varchar2(20) not null
)tablespace users;

create table megbizas_lock(
id number 
)tablespace users;

create or replace package pkg_megbizas_kezelo is 
procedure prc_megbizas_modosit(
  p_megbizas_id in number ,
  p_uj_ugynok_id in number ,
  p_uj_iranyar in number 
  );
  end pkg_megbizas_kezelo; 
/
CREATE OR REPLACE PACKAGE BODY pkg_megbizas_kezelo IS

  PROCEDURE prc_megbizas_modosit(p_megbizas_id  IN NUMBER
                                ,p_uj_ugynok_id IN NUMBER
                                ,p_uj_iranyar   IN NUMBER) IS
    v_megbizas_db NUMBER;
    v_ugynok_db   NUMBER;
    v_eljaras CONSTANT VARCHAR2(100) := 'pkg_megbizas_kezelo.prc_megbizas_modosit';
    v_params VARCHAR2(500);
  BEGIN
    v_params := 'p_megbizas_id' || nvl(to_char(p_megbizas_id), 'null') ||
                ', p_uj_ugymok_id=' || nvl(to_char(p_uj_ugynok_id), 'null') ||
                ', p_uj_iranyar=' || nvl(to_char(p_uj_iranyar), 'null');
  
    LOCK TABLE megbizas_lock IN EXCLUSIVE MODE;
  
    IF p_uj_iranyar IS NULL
       OR p_uj_iranyar <= 0
    THEN
      dbms_output.put_line('hiba (' || v_eljaras || ') [' || v_params ||
                           ']: az új irányárnak 0 nál nagyobbnak kell lennie');
      ROLLBACK;
      RETURN;
    END IF;
  
    SELECT COUNT(*)
      INTO v_megbizas_db
      FROM megbizas
     WHERE id = p_megbizas_id;
  
    IF v_megbizas_db = 0
    THEN
      dbms_output.put_line('Hiba (' || v_eljaras || ') [' || v_params ||
                           ']: Nem létezik ilyen azonosítójú megbízás!');
      ROLLBACK;
      RETURN;
    END IF;
  
    SELECT COUNT(*)
      INTO v_ugynok_db
      FROM ugynok
     WHERE ugynok_id = p_uj_ugynok_id;
  
    IF v_ugynok_db = 0
    THEN
      dbms_output.put_line('hiba (' || v_eljaras || ')(' || v_params ||
                           'nem letezik ilyen ugynok');
      ROLLBACK;
      RETURN;
    END IF;
  
    UPDATE megbizas
       SET ugynok_id = p_uj_ugynok_id
          ,iranyar   = p_uj_iranyar
     WHERE id = p_megbizas_id;
  
    INSERT INTO hivas_naplo
      (eljaras_neve
      ,parameterek
      ,statusz)
    VALUES
      (v_eljaras
      ,v_params
      ,'OK');
  
    COMMIT;
  
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      dbms_output.put_line('varatlan hiba ' || v_eljaras || ' ' ||
                           v_params || ' ' || SQLERRM);
    
  END prc_megbizas_modosit;

END pkg_megbizas_kezelo;
/
      
      
      
       
      
      
      
      

      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
