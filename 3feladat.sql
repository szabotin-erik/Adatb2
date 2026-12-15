create sequence seq_ingatlan_id start with 10100 increment by 1;
create sequence seq_ugynok_id start with 200 increment by 1;
create sequence seq_megbizas_id start with 1 increment by 1;

CREATE OR REPLACE TRIGGER trg_ingatlan_id
  BEFORE INSERT ON ingatlan
  FOR EACH ROW
BEGIN
  IF :new.ingatlan_id IS NULL
  THEN
    :new.ingatlan_id := seq_ingatlan_id.nextval;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_ugynok_id
  BEFORE INSERT ON ugynok
  FOR EACH ROW
BEGIN
  IF :new.ugynok_id IS NULL
  THEN
    :new.ugynok_id := seq_ugynok_id.nextval;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_megbizas_id
  BEFORE INSERT ON megbizas
  FOR EACH ROW
BEGIN
  IF :new.id IS NULL
  THEN
    :new.id := seq_megbizas_id.nextval;
  END IF;
END;
/
