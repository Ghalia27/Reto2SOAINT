# Reto de Automatización QA – BackEnd (ServeRest + Karate)

## 1. Descripción

Este proyecto contiene una suite de pruebas automatizadas para la API de **Usuarios** de ServeRest:

https://serverest.dev/

Los tests cubren las operaciones CRUD básicas sobre el recurso `/usuarios`:

- `GET /usuarios` – Listar usuarios
- `POST /usuarios` – Crear usuario
- `GET /usuarios/{_id}` – Buscar usuario por ID
- `PUT /usuarios/{_id}` – Actualizar usuario
- `DELETE /usuarios/{_id}` – Eliminar usuario

Las pruebas están implementadas con **Karate DSL** y se ejecutan con **JUnit 5** usando **Maven**.

---

## 2. Requisitos de configuración

Antes de ejecutar el proyecto, asegúrate de tener instalado:

1. **Java 17** (o compatible con Karate 1.5.x)
   ```bash
   java -version
