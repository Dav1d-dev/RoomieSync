USE RoomieSync;
GO
SELECT t.name AS Tabla, SUM(p.rows) AS Registros
FROM sys.tables t JOIN sys.partitions p ON t.object_id=p.object_id
WHERE p.index_id IN (0,1) GROUP BY t.name ORDER BY t.name;
SELECT u.nombre,u.correo,p.presupuesto,f.horario,f.acepta_mascotas
FROM Usuarios u JOIN Perfiles p ON u.usuario_id=p.usuario_id
JOIN Preferencias f ON f.usuario_id=u.usuario_id;
SELECT v.nombre,g.concepto,u.nombre AS Pagador,SUM(d.cuota) AS Total_RD
FROM Gastos g JOIN DetallesGasto d ON g.vivienda_id=d.vivienda_id AND g.gasto_num=d.gasto_num
JOIN Usuarios u ON u.usuario_id=g.pagador_id JOIN Viviendas v ON v.vivienda_id=g.vivienda_id
GROUP BY v.vivienda_id,v.nombre,g.gasto_num,g.concepto,u.nombre;
DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
GO
