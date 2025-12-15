Feature: Usuarios - Eliminar

  Background:
    Given url baseUrl
    And path 'usuarios'

  Scenario: Eliminar un usuario existente
    # Crear usuario
    * def email = 'delete_' + java.util.UUID.randomUUID() + '@mail.com'
    And request
      """
      { "nome": "User Delete", "email": "#(email)", "password": "del", "administrador": "false" }
      """
    When method POST
    Then status 201
    * def id = response._id

    # Eliminar usuario
    Given url baseUrl
    And path 'usuarios', id
    When method DELETE
    Then status 200
    And match response.message contains 'sucesso' || response.message contains 'sucesso'

  Scenario: Intentar eliminar un usuario inexistente
    Given url baseUrl
    And path 'usuarios', 'id-inexistente-123'
    When method DELETE
    Then status 200
    And match response.message contains 'Nenhum' || response.message == '#string'
