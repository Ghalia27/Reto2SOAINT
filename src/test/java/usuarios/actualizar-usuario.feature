Feature: Usuarios - Actualizar

  Background:
    Given url baseUrl
    And path 'usuarios'

  Scenario: Actualizar datos de un usuario existente
    # Crear usuario
    * def random = java.util.UUID.randomUUID() + ''
    * def email = 'update_' + random + '@mail.com'
    And request
      """
      {
        "nome": "User Update",
        "email": "#(email)",
        "password": "1234",
        "administrador": "false"
      }
      """
    When method POST
    Then status 201
    * def id = response._id

    # Actualizar usuario
    Given url baseUrl
    And path 'usuarios', id
    And request
      """
      {
        "nome": "User Update Editado",
        "email": "#(email)",
        "password": "4321",
        "administrador": "true"
      }
      """
    When method PUT
    Then status 200
    And match response.message contains 'sucesso' || response.message contains 'sucesso'   # aquí luego ajustas el texto real

  Scenario: No permitir actualizar con email ya registrado en otro usuario
    # Usuario 1
    * def email1 = 'user1_' + java.util.UUID.randomUUID() + '@mail.com'
    And request
      """
      { "nome": "User1", "email": "#(email1)", "password": "1111", "administrador": "false" }
      """
    When method POST
    Then status 201

    # Usuario 2
    * def email2 = 'user2_' + java.util.UUID.randomUUID() + '@mail.com'
    And request
      """
      { "nome": "User2", "email": "#(email2)", "password": "2222", "administrador": "false" }
      """
    When method POST
    Then status 201
    * def id2 = response._id

    # Intentar cambiar email de user2 al de user1
    Given url baseUrl
    And path 'usuarios', id2
    And request
      """
      { "nome": "User2 Editado", "email": "#(email1)", "password": "2222", "administrador": "false" }
      """
    When method PUT
    Then status 400
    And match response.message contains 'email'
