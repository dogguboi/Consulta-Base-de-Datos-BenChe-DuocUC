/* ===========================================================
   Empresa ASOCIADOS Corredora de Propiedades
   =========================================================== */

SET DEFINE ON;

/* ===========================================================
   Caso 1 - listar clientes
   =========================================================== */

SELECT
  INITCAP(c.nombre_cli || ' ' || c.appaterno_cli || ' ' || c.apmaterno_cli) AS "NOMBRE COMPLETO",
  TO_CHAR(c.numrut_cli) || '-' || c.dvrut_cli AS "RUT FORMATEADO",
  TO_CHAR(c.renta_cli, 'L999G999G999') AS "RENTA",
  CASE
    WHEN c.renta_cli > 500000 THEN 'TRAMO 1'
    WHEN c.renta_cli BETWEEN 400000 AND 500000 THEN 'TRAMO 2'
    WHEN c.renta_cli BETWEEN 200000 AND 399999 THEN 'TRAMO 3'
    ELSE 'TRAMO 4'
  END AS "CLASIFICACIÓN RENTA"
FROM cliente c
WHERE c.renta_cli BETWEEN &RENTA_MINIMA AND &RENTA_MAXIMA
  AND c.celular_cli IS NOT NULL
ORDER BY "NOMBRE COMPLETO" ASC;


/* ===========================================================
   Caso 2 - sueldo promedio
   =========================================================== */

SELECT
  CASE e.id_categoria_emp
    WHEN 1 THEN 'GERENTE'
    WHEN 2 THEN 'SUPERVISOR'
    WHEN 3 THEN 'EJECUTIVO DE ARRIENDO'
    WHEN 4 THEN 'AUXILIAR'
  END AS "CATEGORÍA",
  CASE e.id_sucursal
    WHEN 10 THEN 'LAS CONDES'
    WHEN 20 THEN 'SANTIAGO CENTRO'
    WHEN 30 THEN 'PROVIDENCIA'
    WHEN 40 THEN 'VITACURA'
  END AS "SUCURSAL",
  COUNT(*) AS "CANTIDAD EMPLEADOS",
  TO_CHAR(ROUND(AVG(e.sueldo_emp)), '$999G999G999') AS "SUELDO PROMEDIO"
FROM empleado e
GROUP BY e.id_categoria_emp, e.id_sucursal
HAVING ROUND(AVG(e.sueldo_emp)) > &SUELDO_PROMEDIO_MINIMO
ORDER BY ROUND(AVG(e.sueldo_emp)) DESC;


/* ===========================================================
   Caso 3 - arriendo promedio
   =========================================================== */

SELECT
  CASE p.id_tipo_propiedad
    WHEN 'A' THEN 'CASA'
    WHEN 'B' THEN 'DEPARTAMENTO'
    WHEN 'C' THEN 'LOCAL'
    WHEN 'D' THEN 'PARCELA SIN CASA'
    WHEN 'E' THEN 'PARCELA CON CASA'
  END AS "TIPO DE PROPIEDAD",
  COUNT(*) AS "TOTAL PROPIEDADES",
  TO_CHAR(ROUND(AVG(p.valor_arriendo)), '$999G999G999') AS "PROMEDIO ARRIENDO",
  ROUND(AVG(p.superficie)) AS "PROMEDIO SUPERFICIE (M2)",
  ROUND(AVG(p.valor_arriendo) / AVG(p.superficie)) AS "ARRIENDO PROMEDIO X M2",
  CASE
    WHEN (AVG(p.valor_arriendo) / AVG(p.superficie)) < 5000 THEN 'ECONÓMICO'
    WHEN (AVG(p.valor_arriendo) / AVG(p.superficie)) BETWEEN 5000 AND 10000 THEN 'MEDIO'
    ELSE 'ALTO'
  END AS "CATEGORÍA VALOR M2"
FROM propiedad p
GROUP BY p.id_tipo_propiedad
HAVING (AVG(p.valor_arriendo) / AVG(p.superficie)) > 1000
ORDER BY "ARRIENDO PROMEDIO X M2" DESC;


