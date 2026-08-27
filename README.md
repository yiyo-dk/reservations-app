# OnlyFrutas — Fitness & Wellness Activity Booking Platform

A full-stack **Ruby on Rails** web application that connects activity **hosts** (gyms, coaches, studios) with **users** looking to book fitness and wellness sessions (strength, cardio, yoga/pilates, combat sports, functional training, dance, aquatic activities, wellness). It includes real-time chat between hosts and users, a shopping-cart-style booking flow, reviews, favorites, booking history, and a super-admin back office.

<!-- 🔗 **Live demo:** [onlyfruits-5mdg.onrender.com](https://onlyfruits-5mdg.onrender.com) -->

---

## Overview

OnlyFrutas models a two-sided marketplace with three independent authentication contexts:

- **Users** — browse and search available activities, add them to a cart, book, reschedule, review, favorite and chat with hosts.
- **Hosts** — publish activities ("reservations"), manage their profile, confirm/cancel pending bookings, and chat with users.
- **Super Admins** — a back-office role with elevated privileges to moderate/edit/delete users, hosts and reservations across the platform.

The project was built with a service-oriented Rails MVC structure, Hotwire (Turbo + Stimulus) for a reactive, mostly-server-rendered UI, and Action Cable for real-time messaging.

## Key Features

- **Multi-role authentication** — separate sign-up/sign-in flows and session handling for Users, Hosts and Super Admins (`bcrypt` + `has_secure_password`, encrypted cookies for "remember me").
- **Activity catalog & search** — home page lists available activities grouped by category, with live search filtering by name.
- **Booking flow with shopping cart** — users can add multiple activities to a session-based cart and confirm all bookings at once, or book instantly from an activity's page.
- **Reservation lifecycle** — bookings move through `pending → confirmed / cancelled` states; hosts confirm or reject requests, users can reschedule their own bookings (date/time only).
- **Real-time chat** — one chat thread per (host, user, reservation) triple, powered by **Action Cable** and Turbo Streams broadcasts, so new messages appear instantly without a page reload.
- **Reviews** — users can leave ratings/comments both on individual reservations and on hosts overall.
- **Favorites** — users can bookmark activities for quick access later.
- **Booking history** — every confirmed/created booking is automatically logged to a user's history.
- **Host profile management** — hosts manage their own listings (create, edit, delete, upload image URLs) and profile picture.
- **Super Admin panel** — cross-cutting management of users, hosts and reservations (edit/delete any record).

## Tech Stack

| Layer | Technology |
|---|---|
| Language / Framework | Ruby 3.3.6, Ruby on Rails 7.1.5 |
| Database | PostgreSQL |
| Front-end | Hotwire — Turbo Rails + Stimulus, Importmap (no Node/Webpack bundler) |
| Real-time | Action Cable (WebSockets), Redis |
| Auth | `bcrypt` / `has_secure_password`, encrypted cookies |
| Testing | Minitest, Capybara + Selenium WebDriver (system tests), SimpleCov (coverage) |
| Code quality | RuboCop |
| Containerization | Docker (multi-stage build) |
| Deployment | Render (Web Service + managed PostgreSQL), `render.yaml` blueprint |

## Domain Model

Core Active Record entities and their relationships:

- **User** — has many `Reservations` (through `UserReservation`), `Reviews`, `ReviewHosts`, `Favorites`, `Histories`, `Chats`, `Messages`.
- **Host** — has many `Reservations`, `ReviewHosts`, `Chats`, `Messages`.
- **Reservation** — belongs to `Host`; has many `Images`, `Reviews`, `Favorites`, `UserReservations`; typed via `status` (`disponible` / `no_disponible` / `pausada`) and `reservation_type` (fuerza, cardio, yoga_pilates, combate, funcional, baile, acuatico, bienestar) enums.
- **UserReservation** — join model tracking the booking `status` (`pending` / `confirmed` / `cancelled`) between a user and a reservation; automatically creates a `History` record on creation.
- **Chat / Message** — a `Chat` belongs to a `Host`, `User` and `Reservation`; `Message` has a polymorphic `sender` (User or Host) and broadcasts itself in real time via Turbo Streams.
- **Review / ReviewHost** — ratings/comments left by a user on a reservation or on a host, respectively.
- **Favorite** — join table between `User` and `Reservation`.
- **SuperAdmin** — independent authenticable entity for the admin back office.

## Getting Started (Local Development)

**Prerequisites:** Ruby 3.3.6, PostgreSQL, Bundler.

```bash
# 1. Install dependencies
bundle install

# 2. Configure the database (see config/database.yml for expected credentials)
bin/rails db:prepare

# 3. (Optional) Seed sample hosts, users and reservations
bin/rails db:seed

# 4. Start the server
bin/rails server
```

The app will be available at `http://localhost:3000`.

### Running with Docker

The repository includes a production-ready multi-stage `Dockerfile`:

```bash
docker build -t onlyfrutas .
docker run -p 3000:3000 -e RAILS_MASTER_KEY=<your_master_key> onlyfrutas
```

### Running Tests

```bash
bin/rails test              # unit/controller/model tests (Minitest)
bin/rails test:system       # system tests (Capybara + Selenium)
```

Test coverage is reported via SimpleCov.

## Demo Credentials

- Super Admin login: `/super_admin_sessions/new`
- Seeded Super Admin: `admin@gmail.com` / `123456`

## Deployment

Deployed on [Render](https://render.com) as a Ruby web service backed by a managed PostgreSQL database, following the blueprint defined in `render.yaml` (build via `bin/render-build.sh`, served with Puma).

## Project Background

This project was originally developed as a group assignment for the **IIC2143 – Ingeniería de Software** course (2025-2 semester), following an agile, story-driven development process (see `docs/`). It has since been used here as a showcase of Rails application architecture, real-time features and multi-role authentication.

---

# OnlyFrutas — Plataforma de Reservas de Actividades Fitness y Bienestar

Una aplicación web full-stack construida en **Ruby on Rails** que conecta a **hosts** (gimnasios, entrenadores, estudios) que ofrecen actividades con **usuarios** que quieren reservar sesiones de fitness y bienestar (fuerza, cardio, yoga/pilates, deportes de combate, entrenamiento funcional, baile, actividades acuáticas, bienestar). Incluye chat en tiempo real entre hosts y usuarios, un flujo de reservas tipo carrito de compras, reseñas, favoritos, historial de reservas y un panel de super administración.

🔗 **Demo en vivo:** [onlyfruits-5mdg.onrender.com](https://onlyfruits-5mdg.onrender.com)

---

## Descripción General

OnlyFrutas modela un marketplace de dos lados con tres contextos de autenticación independientes:

- **Usuarios** — buscan y navegan actividades disponibles, las agregan a un carrito, reservan, reagendan, dejan reseñas, marcan favoritos y chatean con los hosts.
- **Hosts** — publican actividades ("reservas"), gestionan su perfil, confirman/cancelan reservas pendientes y chatean con los usuarios.
- **Super Admins** — rol de back office con permisos elevados para moderar/editar/eliminar usuarios, hosts y reservas en toda la plataforma.

El proyecto se construyó con una estructura MVC de Rails, Hotwire (Turbo + Stimulus) para una interfaz reactiva mayormente renderizada en el servidor, y Action Cable para la mensajería en tiempo real.

## Funcionalidades Clave

- **Autenticación multi-rol** — flujos de registro/inicio de sesión y manejo de sesiones separados para Usuarios, Hosts y Super Admins (`bcrypt` + `has_secure_password`, cookies encriptadas para "recordarme").
- **Catálogo y búsqueda de actividades** — la página principal lista actividades disponibles agrupadas por categoría, con búsqueda en vivo filtrando por nombre.
- **Flujo de reservas con carrito de compras** — los usuarios pueden agregar múltiples actividades a un carrito basado en sesión y confirmar todas las reservas a la vez, o reservar de inmediato desde la página de una actividad.
- **Ciclo de vida de las reservas** — las reservas pasan por los estados `pending → confirmed / cancelled`; los hosts confirman o rechazan solicitudes, y los usuarios pueden reagendar sus propias reservas (solo fecha/hora).
- **Chat en tiempo real** — un hilo de chat por cada trío (host, usuario, reserva), impulsado por **Action Cable** y transmisiones de Turbo Streams, de modo que los mensajes nuevos aparecen al instante sin recargar la página.
- **Reseñas** — los usuarios pueden calificar y comentar tanto reservas individuales como a los hosts en general.
- **Favoritos** — los usuarios pueden guardar actividades para acceder rápidamente después.
- **Historial de reservas** — cada reserva confirmada/creada queda registrada automáticamente en el historial del usuario.
- **Gestión de perfil de host** — los hosts administran sus propias publicaciones (crear, editar, eliminar, subir URLs de imágenes) y su foto de perfil.
- **Panel de Super Admin** — gestión transversal de usuarios, hosts y reservas (editar/eliminar cualquier registro).

## Stack Tecnológico

| Capa | Tecnología |
|---|---|
| Lenguaje / Framework | Ruby 3.3.6, Ruby on Rails 7.1.5 |
| Base de datos | PostgreSQL |
| Frontend | Hotwire — Turbo Rails + Stimulus, Importmap (sin bundler Node/Webpack) |
| Tiempo real | Action Cable (WebSockets), Redis |
| Autenticación | `bcrypt` / `has_secure_password`, cookies encriptadas |
| Testing | Minitest, Capybara + Selenium WebDriver (tests de sistema), SimpleCov (cobertura) |
| Calidad de código | RuboCop |
| Contenerización | Docker (build multi-stage) |
| Despliegue | Render (Web Service + PostgreSQL administrado), blueprint `render.yaml` |

## Modelo de Dominio

Entidades principales de Active Record y sus relaciones:

- **User** — tiene muchas `Reservations` (a través de `UserReservation`), `Reviews`, `ReviewHosts`, `Favorites`, `Histories`, `Chats`, `Messages`.
- **Host** — tiene muchas `Reservations`, `ReviewHosts`, `Chats`, `Messages`.
- **Reservation** — pertenece a un `Host`; tiene muchas `Images`, `Reviews`, `Favorites`, `UserReservations`; tipificada mediante los enums `status` (`disponible` / `no_disponible` / `pausada`) y `reservation_type` (fuerza, cardio, yoga_pilates, combate, funcional, baile, acuatico, bienestar).
- **UserReservation** — modelo intermedio que registra el `status` de la reserva (`pending` / `confirmed` / `cancelled`) entre un usuario y una reserva; crea automáticamente un registro en `History` al ser creado.
- **Chat / Message** — un `Chat` pertenece a un `Host`, un `User` y una `Reservation`; `Message` tiene un `sender` polimórfico (User o Host) y se transmite en tiempo real vía Turbo Streams.
- **Review / ReviewHost** — calificaciones/comentarios dejados por un usuario sobre una reserva o sobre un host, respectivamente.
- **Favorite** — tabla intermedia entre `User` y `Reservation`.
- **SuperAdmin** — entidad autenticable independiente para el back office de administración.

## Cómo Ejecutar el Proyecto Localmente

**Requisitos previos:** Ruby 3.3.6, PostgreSQL, Bundler.

```bash
# 1. Instalar dependencias
bundle install

# 2. Configurar la base de datos (ver config/database.yml para las credenciales esperadas)
bin/rails db:prepare

# 3. (Opcional) Poblar con hosts, usuarios y reservas de ejemplo
bin/rails db:seed

# 4. Levantar el servidor
bin/rails server
```

La aplicación estará disponible en `http://localhost:3000`.

### Ejecutar con Docker

El repositorio incluye un `Dockerfile` multi-stage listo para producción:

```bash
docker build -t onlyfrutas .
docker run -p 3000:3000 -e RAILS_MASTER_KEY=<tu_master_key> onlyfrutas
```

### Ejecutar los Tests

```bash
bin/rails test              # tests unitarios/de controladores/modelos (Minitest)
bin/rails test:system       # tests de sistema (Capybara + Selenium)
```

La cobertura de tests se reporta mediante SimpleCov.

## Credenciales de Demo

- Acceso Super Admin: `/super_admin_sessions/new`
- Super Admin de ejemplo: `admin@gmail.com` / `123456`

## Despliegue

Desplegado en [Render](https://render.com) como un servicio web Ruby respaldado por una base de datos PostgreSQL administrada, siguiendo el blueprint definido en `render.yaml` (build vía `bin/render-build.sh`, servido con Puma).

## Contexto del Proyecto

Este proyecto se desarrolló originalmente como trabajo grupal para el curso **IIC2143 – Ingeniería de Software** (semestre 2025-2), siguiendo un proceso de desarrollo ágil basado en historias de usuario (ver carpeta `docs/`). Desde entonces se utiliza como muestra de arquitectura de aplicaciones Rails, funcionalidades en tiempo real y autenticación multi-rol.
