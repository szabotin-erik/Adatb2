DECLARE
  v_count NUMBER;
BEGIN
  SELECT COUNT(*)
    INTO v_count
    FROM dba_users d
   WHERE d.username = 'INGATLANIRODA';
  IF v_count = 1
  THEN
    EXECUTE IMMEDIATE 'drop user INGATLANIRODA cascade';
  END IF;
END;
/
create user INGATLANIRODA
identified by "ingatlanJelszo"
default tablespace users
quota unlimited on users;

grant create session to INGATLANIRODA;
grant create table to INGATLANIRODA;
grant create view to INGATLANIRODA;
grant create procedure to INGATLANIRODA;
grant create sequence to INGATLANIRODA;
grant create type to INGATLANIRODA;
grant create trigger to INGATLANIRODA;
