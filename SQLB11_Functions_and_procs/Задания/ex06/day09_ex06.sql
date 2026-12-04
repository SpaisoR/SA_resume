-- DROP FUNCTION IF EXISTS DROP FUNCTION IF EXISTS fnc_person_visits_and_eats_on_date(text, integer, date);

CREATE FUNCTION fnc_person_visits_and_eats_on_date
    (pperson text DEFAULT 'Dmitriy', pprice integer DEFAULT 500, pdate date DEFAULT '2022-01-08') 
    RETURNS SETOF varchar AS $$
    BEGIN
        RETURN QUERY
        SELECT DISTINCT pi.name
        FROM person AS pe
        JOIN person_visits AS pv
        ON pe.id = pv.person_id
        JOIN pizzeria AS pi
        ON pi.id = pv.pizzeria_id
        JOIN menu AS m
        ON m.pizzeria_id = pi.id
        WHERE pe.name = pperson AND pv.visit_date = pdate AND m.price < pprice;
        RETURN;        
    END;
$$ LANGUAGE plpgsql;

select *  
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *  
from fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');
