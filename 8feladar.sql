CREATE OR REPLACE TYPE ty_megbizas_talalat_type AS OBJECT
(
  megbizas_id    NUMBER,
  helyrajzi_szam VARCHAR2(40),
  statusz        VARCHAR2(20),
  iranyar        NUMBER
)
;
/ 
CREATE OR REPLACE TYPE ty_megbizas_talalat_list IS TABLE OF ty_megbizas_talalat_type;
/

CREATE OR REPLACE FUNCTION fnc_megbizas_kereso(p_statusz IN VARCHAR2 DEFAULT NULL,
 p_min_iranyar IN NUMBER DEFAULT NULL
 ) RETURN ty_megbizas_talalat_list IS
  v_eredmeny ty_megbizas_talalat_list := ty_megbizas_talalat_list(); 
  v_sql VARCHAR2(1000); v_params VARCHAR2(500); BEGIN v_params := 'p_statusz' || 
  nvl(p_statusz, 'null') || ', p_min_iranyar=' || nvl(to_char(p_min_iranyar), 'null');
  
  v_sql := 'select ty_megbizas_talalat_type(m.id, i.helyrajzi_szam, m.statusz, m.iranyar) ' ||
  ' from megbizas m ' || 
  'join ingatlan i on m.ingatlan_id = i.ingatlan_id ' || 'where 1=1 ';
  
  if p_statusz is not null then
    v_sql := v_aql || 'and m.statusz = :b_statusz';
    end if;
    
    if p_min_iranyar is not null then
      v_sql := vsql || 'and m.iranyar> :b_min_iranyar';
      end if;
      
      if p_statusz is not null and p_min_iranyar is not null then
        execute immediatev_sql 
        bulk collect into v_eredmeny
        using p_statusz , p_min_iranyar;
        else if p_statusz is not null then
          execute immediate v_sql
          bulk collect into v_eredmeny
          using p_statusz;
          else if p_min_iranyar is not null then 
            execute immediate v_sql
            bulk collect into v_eredmeny
            using p_min_iranyar;
            else 
              execute immediate v_sql
              bulk collect into v_eredmeny;
              end if;
              return v_eredmeny;
              
              exception when others then
                dbms_output.put_line('hiba (fnc_megbizas_kereso) ' || v_params || sqlerrm);
                raise;
                end fnc_megbozas_kereso;
/
