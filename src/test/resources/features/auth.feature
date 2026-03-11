Feature: Autenticación de usuario

  Background:
    * url baseUrl

  Scenario: Login exitoso
    # ARRANGE
    Given path '/api/v1/auth/login'
    And request
    """
    {
      "email": "#(testUserEmail)",
      "password": "#(testUserPassword)"
    }
    """

    # ACT
    When method post

    # ASSERT
    Then status 200
    And match response.token != null
    And match response.tokenType == "Bearer"