Feature: Usuarios - Listar

  Background:
    Given url baseUrl
    And path 'usuarios'

  Scenario: Obtener la lista completa de usuarios
    When method GET
    Then status 200
    And match response.quantidade >= 0
    And match response.usuarios == '#[]'  # array (puede estar vacío)

  Scenario: Validar estructura básica del listado
    When method GET
    Then status 200
    * def usuarioSchema =
      """
      {
        "_id": "#string",
        "nome": "#string",
        "email": "#string",
        "password": "#string",
        "administrador": "#string"
      }
      """
    And match each response.usuarios == usuarioSchema
