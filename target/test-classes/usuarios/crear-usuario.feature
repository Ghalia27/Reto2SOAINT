Feature: Usuarios - Crear

  Background:
    Given url baseUrl
    And path 'usuarios'

  Scenario: Crear un usuario administrador con datos válidos
    * def random = java.util.UUID.randomUUID() + ''
    * def email = 'qa_' + random + '@mail.com'
    And request
      """
      {
        "nome": "Usuario QA Karate",
        "email": "#(email)",
        "password": "teste",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201
    And match response._id == '#string'
    And match response.message == '#string'

  Scenario: No permitir crear usuario con email duplicado
    * def random = java.util.UUID.randomUUID() + ''
    * def email = 'dup_' + random + '@mail.com'

    # 1) Crear usuario
    And request
      """
      {
        "nome": "User Duplicado",
        "email": "#(email)",
        "password": "teste",
        "administrador": "false"
      }
      """
    When method POST
    Then status 201

    # 2) Intentar crear otro con el mismo email
    And request
      """
      {
        "nome": "User Duplicado 2",
        "email": "#(email)",
        "password": "teste",
        "administrador": "false"
      }
      """
    When method POST
    Then status 400
    And match response.message contains 'email'
