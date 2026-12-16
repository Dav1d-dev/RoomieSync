USE RoomieSync;
GO
-- Semana 4 | Estructura y registros de prueba
SELECT t.name AS Tabla, COUNT(DISTINCT c.column_id) AS Columnas,
       SUM(CASE WHEN c.column_id = 1 THEN p.rows ELSE 0 END) AS Registros
FROM sys.tables AS t
JOIN sys.columns AS c ON c.object_id = t.object_id
JOIN sys.partitions AS p ON p.object_id = t.object_id AND p.index_id IN (0,1)
GROUP BY t.name
ORDER BY t.name;
