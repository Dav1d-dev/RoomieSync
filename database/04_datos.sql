USE RoomieSync;
GO
-- Semana 4 | Perfiles y preferencias
SELECT u.nombre AS Nombre, u.correo AS Correo,
       p.presupuesto AS Presupuesto_RD, f.horario AS Horario,
       IIF(f.acepta_mascotas = 1, N'Sí', N'No') AS Mascotas
FROM Usuarios AS u
JOIN Perfiles AS p ON p.usuario_id = u.usuario_id
JOIN Preferencias AS f ON f.usuario_id = u.usuario_id
ORDER BY u.nombre;
