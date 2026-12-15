create or replace view vw_ugynok_statisztika as
SELECT u.ugynok_nev
      ,u.szakterulet
      ,nvl(i.helyrajzi_szam, 'NIncs ingatlan') as helyrajzi_szam
      ,nvl(m.iranyar, 0) as iranyar
      ,SUM(m.iranyar) over(PARTITION BY u.szakterulet) AS megbizas_iranyar
      ,row_number() over(PARTITION BY u.ugynok_id ORDER BY nvl(m.iranyar, 0) DESC) AS ügynokonkenti_megbizas
  FROM ugynok u
  LEFT JOIN megbizas m
    ON u.ugynok_id = m.ugynok_id
  LEFT JOIN ingatlan i
    ON m.ingatlan_id = i.ingatlan_id;


