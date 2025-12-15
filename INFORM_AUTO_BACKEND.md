# Informe de Estrategia de Automatización y Patrones Utilizados
## Proyecto BackEnd – API Usuarios ServeRest (Karate DSL)

### 1. Estrategia de automatización

1. **Diseño por recurso y operación (CRUD)**  
   La suite se organiza en archivos `.feature` separados por operación sobre el recurso `/usuarios`:
   - `listar-usuarios.feature` → `GET /usuarios`
   - `crear-usuario.feature` → `POST /usuarios`
   - `usuario-por-id.feature` → `GET /usuarios/{_id}`
   - `actualizar-usuario.feature` → `PUT /usuarios/{_id}`
   - `eliminar-usuario.feature` → `DELETE /usuarios/{_id}`  

   Esta organización facilita localizar rápidamente las pruebas de cada endpoint y añadir nuevos escenarios de forma ordenada.

2. **Cobertura de casos positivos y negativos**  
   Cada feature incluye:
   - **Escenarios positivos**, que validan el comportamiento esperado (crear usuario con datos válidos, consultar usuario existente, actualizar y eliminar correctamente).
   - **Escenarios negativos**, para validar el manejo de errores (intento de crear con email duplicado, consultar y eliminar usuarios con IDs inexistentes, etc.).  

   De esta forma se comprueba tanto el flujo “feliz” (happy path) como la robustez ante entradas no válidas.

3. **Datos de prueba dinámicos**  
   Para evitar conflictos por datos duplicados en el entorno compartido de ServeRest, se generan emails únicos mediante `UUID`:

   ```gherkin
   * def random = java.util.UUID.randomUUID() + ''
   * def email = 'qa_' + random + '@mail.com'
