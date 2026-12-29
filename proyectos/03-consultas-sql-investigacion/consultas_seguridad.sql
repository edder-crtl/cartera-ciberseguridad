-- Consultas SQL para investigación de seguridad y segmentación de empleados
-- Autor: Edder Alexander Robayo Castillo
-- Nota: Consultas de referencia para ejecución en un entorno autorizado.

-- 1. Intentos fallidos de inicio de sesión fuera del horario laboral (> 18:00)
SELECT *
FROM log_in_attempts
WHERE success = 0
  AND login_time > '18:00:00';

-- 2. Intentos de inicio de sesión en fechas específicas (8 y 9 de mayo de 2022)
SELECT *
FROM log_in_attempts
WHERE login_date BETWEEN '2022-05-08' AND '2022-05-09';

-- 3. Intentos de inicio de sesión originados fuera de México (excluye MEX y MEXICO)
SELECT *
FROM log_in_attempts
WHERE country NOT LIKE '%MEX%';

-- 4. Empleados de Marketing ubicados en el edificio Este
SELECT *
FROM employees
WHERE department LIKE '%Marketing%'
  AND office LIKE 'East-%';

-- 5. Empleados de Finanzas o Ventas
SELECT *
FROM employees
WHERE department = 'Sales'
   OR department = 'Finance';

-- 6. Empleados que no pertenecen a Tecnología de la Información
SELECT *
FROM employees
WHERE department NOT LIKE '%Information Technology%';
