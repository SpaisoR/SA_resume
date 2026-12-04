--DROP TRIGGER IF EXISTS trg_person_insert_audit ON person;
--DROP FUNCTION IF EXISTS fnc_trg_person_insert_audit();
--DROP TABLE IF EXISTS person_audit;

CREATE TABLE IF NOT EXISTS person_audit
( 
  created timestamp with time zone not null default current_timestamp,
  type_event char(1) not null default 'I',
  row_id bigint not null,
  name varchar,
  age integer,
  gender varchar,
  address varchar
 );

ALTER TABLE person_audit
  add constraint ch_type_event check (type_event in ('I', 'U', 'D'));

CREATE FUNCTION fnc_trg_person_insert_audit() RETURNS trigger AS $$
    BEGIN
		INSERT INTO person_audit (created, type_event, row_id, name, age, gender, address)
		VALUES
			(current_timestamp, 'I', NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address);
		RETURN NEW;
    END;
$$ LANGUAGE plpgsql;

CREATE Trigger trg_person_insert_audit
AFTER INSERT ON person FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO person(id, name, age, gender, address) 
VALUES (10,'Damir', 22, 'male', 'Irkutsk');