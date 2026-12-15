CREATE OR REPLACE PROCEDURE prc_ugynok_ertekel(p_ugynok_id  IN NUMBER
                                              ,p_ingatlanok OUT VARCHAR2
                                              ,p_minosites  OUT VARCHAR2)is
                                              
type t_ingatlan_tomb is table of ingatlan.helyrajzi_szam%type index by varchar2(20);
v_tomb  t_ingatlan_tomb;
v_idx varchar2(20);                                            
cursor c_megbizasok is
select m.id, i.helyrajzi_szam
from megbizas m
join ingatlan i on m.ingatlan_id = i.ingatlan_id 
where m.ugynok_id = p_ugynok_id; 
begin
  for rec in c_megbizasok loop
    v_tomb(to_char(rec.id)) := rec.helyrajzi_szam;
    end loop;
  if v_tomb.count = 0 then p_ingatlanok := '-';
  else p_ingatlanok := null;
  v_idx := v_tomb.FIRST;
  while v_idx is not null loop
    if p_ingatlanok is not null then
      p_ingatlanok := p_ingatlanok || ' | ';
    end if;
    p_ingatlanok := p_ingatlanok || v_tomb(v_idx);
    v_idx := v_tomb.next(v_idx);
    end loop;
    end if;
    case v_tomb.count
      when 0 then p_minosites := 'Nincs megbizas';
      when 1 then p_minosites := 'kezdo';
      else p_minosites := 'tapasztalt';
      end case;
end;                             
/

