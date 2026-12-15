# RoomieSync

Aplicación web y móvil diseñada para facilitar la gestión integral de la convivencia entre compañeros de piso (roomies), permitiendo organizar tareas del hogar, gastos compartidos, acuerdos y comunicación en un solo lugar.

## Stack Tecnológico

- **Frontend:** Ionic, Angular, TypeScript
- **Backend:** Node.js
- **Base de Datos:** Microsoft SQL Server (T-SQL)
- **Diseño UI/UX:** Figma

## Integrantes

- Adolfo Paulino - 100071594
- Amaury Hernández - 100071737
- David Rodríguez - 100071623
- Jeffrey Bautista - 100071386

## Arquitectura en Capas

El proyecto sigue una arquitectura en capas que separa claramente las responsabilidades del sistema:

1. **Capa de Presentación (Frontend):** Construida con Ionic, Angular y TypeScript, encargada de la interfaz de usuario, navegación, modelos de vista y consumo de la API.
2. **Capa de Lógica de Negocio y API (Backend):** Implementada en Node.js, organizada en rutas, middlewares, controladores y servicios para procesar solicitudes, validar reglas de negocio y gestionar la comunicación con la base de datos.
3. **Capa de Datos (Database):** Gestionada en Microsoft SQL Server mediante scripts y procedimientos almacenados en T-SQL para garantizar la integridad y persistencia de la información.

## Estructura de Carpetas

```text
RoomieSync/
├── frontend/
│   └── src/
│       └── app/
│           ├── core/
│           ├── models/
│           ├── pages/
│           └── shared/
├── backend/
│   └── src/
│       ├── config/
│       ├── controllers/
│       ├── middlewares/
│       ├── routes/
│       └── services/
└── database/
```
