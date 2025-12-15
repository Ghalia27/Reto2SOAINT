Feature: Usuarios - Buscar por ID

  Background:
    Given url baseUrl
    And path 'usuarios'

  Scenario: Buscar un usuario específico por ID existente
    # Crear usuario
    * def random = java.util.UUID.randomUUID() + ''
    * def email = 'byid_' + random + '@mail.com'
    And request
      """
      {
        "nome": "User ById",
        "email": "#(email)",
        "password": "teste",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201
    * def id = response._id

    # Consultar por ID
    Given url baseUrl
    And path 'usuarios', id
    When method GET
    Then status 200
    And match response._id == id
    And match response.nome == 'User ById'

  Scenario: Buscar usuario con ID inexistente
    Given url baseUrl
    And path 'usuarios', 'id-invalido-123456'
    When method GET
    Then status 400
