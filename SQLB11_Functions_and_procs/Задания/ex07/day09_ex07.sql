--DROP FUNCTION IF EXISTS func_minimum(VARIADIC numeric[]);

CREATE FUNCTION func_minimum(VARIADIC arr numeric[]) RETURNS numeric AS $$    
    SELECT min(t) FROM unnest(arr) AS t;    
$$ LANGUAGE sql;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);