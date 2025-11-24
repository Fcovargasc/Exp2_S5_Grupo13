-- Caso 1: Listado de Clientes
-- Solo se requiere la informacion de Vendedor y Contador

SELECT
    REGEXP_REPLACE(TO_CHAR(c.numrun, 'FM999G999G999'), ',', '.') || '-' || c.dvrun AS "RUT Cliente",
    INITCAP(c.pnombre || ' ' || c.appaterno) AS "Nombre Cliente",
    UPPER(p.nombre_prof_ofic) AS "Profesión Cliente",
    TO_CHAR(c.fecha_inscripcion, 'DD-MM-YYYY') AS "Fecha de Inscripción",
    c.direccion AS "Dirección Cliente"

FROM cliente c

JOIN profesion_oficio p ON c.cod_prof_ofic = p.cod_prof_ofic

WHERE 
    UPPER(p.nombre_prof_ofic) IN ('CONTADOR', 'VENDEDOR')
    --> promedio redondeado de todos los años
    AND EXTRACT(YEAR FROM c.fecha_inscripcion) >
        (SELECT ROUND(AVG(EXTRACT(YEAR FROM fecha_inscripcion)))
            FROM cliente)

ORDER BY c.numrun ASC;

-- caso 2
CREATE TABLE CLIENTES_CUPOS_COMPRA AS
SELECT 
    C.NUMRUN ||'-'|| dvrun AS "RUT_CLIENTE",
    EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM C.FECHA_NACIMIENTO) AS "EDAD",
   '$'|| REPLACE(TO_CHAR(TC.CUPO_DISP_COMPRA, '999,999,999'),',','.') AS "CUPO_DISPONIBLE_COMPRA",
    UPPER( TIC.NOMBRE_TIPO_CLIENTE) AS "TIPO_CLIENTE"
FROM 
    CLIENTE C
JOIN 
    TARJETA_CLIENTE TC ON C.NUMRUN = TC.NUMRUN
JOIN 
    TIPO_CLIENTE TIC ON C.COD_TIPO_CLIENTE = TIC.COD_TIPO_CLIENTE
WHERE 
    TC.CUPO_DISP_COMPRA >= 
    (SELECT MAX(CUPO_DISP_COMPRA) 
    FROM TARJETA_CLIENTE 
    WHERE EXTRACT(YEAR FROM FECHA_SOLIC_TARJETA) = EXTRACT(YEAR FROM SYSDATE) - 1)
ORDER BY 
    2 ASC;