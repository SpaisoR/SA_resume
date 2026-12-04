--DROP FUNCTION IF EXISTS fnc_fibonacci(integer);

CREATE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10) RETURNS SETOF integer AS $$    
    WITH RECURSIVE f AS
        (
        SELECT 0 AS n1,
            1 AS n2
        UNION ALL
        SELECT n2 AS n1,
            n1 + n2 AS n2
        FROM f
        WHERE n2 < pstop
        )
    SELECT n1
    FROM f;
$$ LANGUAGE sql;

select * from fnc_fibonacci(100);

select * from fnc_fibonacci();
