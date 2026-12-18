-- ============================================================
-- TALLER PRÁCTICO – CONSULTAS SQL (MySQL I)
-- Niveles 3 a 6 – Base de datos: EmpresaDB
-- Requisito: ejecutar antes el script EmpresaDB.sql
-- ============================================================

USE EmpresaDB;

-- ============================================================
-- NIVEL 3. FUNCIONES DE AGREGACIÓN
-- ============================================================

-- Ejercicio 1: Calcular el salario promedio de todos los empleados.
SELECT ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado;

-- Ejercicio 2: Obtener el salario más alto y el salario más bajo de la empresa.
SELECT MAX(Salario) AS SalarioMaximo,
       MIN(Salario) AS SalarioMinimo
FROM Empleado;

-- Ejercicio 3: Contar el número total de empleados registrados.
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- Ejercicio 4: Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS TotalSalarios
FROM Empleado;

-- Ejercicio 5: Determinar la edad promedio de los empleados.
SELECT ROUND(AVG(Edad), 2) AS EdadPromedio
FROM Empleado;

-- ============================================================
-- NIVEL 4. AGRUPAMIENTO – GROUP BY y HAVING
-- ============================================================

-- Ejercicio 6: Determinar cuántos empleados tiene cada departamento.
SELECT DeptID,
       COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- Ejercicio 7: Calcular el salario promedio de cada departamento.
SELECT DeptID,
       ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- Ejercicio 8: Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT DeptID,
       COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3
ORDER BY DeptID;

-- Ejercicio 9: Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT DeptID,
       ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000
ORDER BY DeptID;

-- Ejercicio 10: Identificar el salario máximo registrado en cada departamento.
SELECT DeptID,
       MAX(Salario) AS SalarioMaximo
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- ============================================================
-- NIVEL 5. CONSULTAS CON RELACIONES – JOIN
-- ============================================================

-- Ejercicio 11: Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY e.EmpID;

-- Ejercicio 12: Consultar los empleados que pertenecen al departamento de Tecnología.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Salario,
       d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- Ejercicio 13: Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- Ejercicio 14: Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       d.NombreDepto,
       d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%'
ORDER BY e.EmpID;

-- Ejercicio 15: Mostrar el nombre del departamento, el nombre completo del empleado y su salario,
--               ordenando por departamento y salario de mayor a menor.
SELECT d.NombreDepto,
       CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto,
       e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- ============================================================
-- NIVEL 6. SUBCONSULTAS
-- ============================================================

-- Ejercicio 16: Consultar los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT EmpID,
       Nombre,
       Apellido,
       Salario
FROM Empleado
WHERE Salario > (SELECT AVG(Salario) FROM Empleado)
ORDER BY Salario DESC;

-- Ejercicio 17: Identificar los empleados que reciben el salario más alto de toda la empresa.
SELECT EmpID,
       Nombre,
       Apellido,
       Salario
FROM Empleado
WHERE Salario = (SELECT MAX(Salario) FROM Empleado);

-- Ejercicio 18: Consultar los empleados cuyo salario sea superior al salario promedio de su departamento.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.DeptID,
       e.Salario
FROM Empleado e
WHERE e.Salario > (SELECT AVG(e2.Salario)
                   FROM Empleado e2
                   WHERE e2.DeptID = e.DeptID)
ORDER BY e.DeptID, e.Salario DESC;

-- Ejercicio 19: Identificar el departamento que tiene el mayor número de empleados.
--               (Con >= ALL se muestran todos los departamentos empatados en el máximo.)
SELECT d.DeptID,
       d.NombreDepto,
       COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) >= ALL (SELECT COUNT(*)
                              FROM Empleado
                              GROUP BY DeptID);
