Feature: Demoblaze API Tests

  Scenario: Crear nuevo usuario
    Given url 'https://api.demoblaze.com/signup'
    And header Content-Type = 'application/json'
    And request
    """
    {
      "username": "fabian_karate_01",
      "password": "123456"
    }
    """
    When method POST
    Then status 200

  Scenario: Usuario ya existe
    Given url 'https://api.demoblaze.com/signup'
    And header Content-Type = 'application/json'
    And request
    """
    {
      "username": "fabian_karate_01",
      "password": "123456"
    }
    """
    When method POST
    Then status 200
    And match response.errorMessage contains 'exist'

  Scenario: Login correcto
    Given url 'https://api.demoblaze.com/login'
    And header Content-Type = 'application/json'
    And request
    """
    {
      "username": "fabian_karate_01",
      "password": "123456"
    }
    """
    When method POST
    Then status 200
    And match response contains 'Auth_token'

  Scenario: Login incorrecto
    Given url 'https://api.demoblaze.com/login'
    And header Content-Type = 'application/json'
    And request
    """
    {
      "username": "fabian_karate_01",
      "password": "wrong"
    }
    """
    When method POST
    Then status 200
    And match response.errorMessage != null