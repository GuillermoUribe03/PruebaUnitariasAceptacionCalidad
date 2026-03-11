Feature: Consulta de slots disponibles

  Background:
    * url baseUrl

    # Login para obtener token
    Given path '/api/v1/auth/login'
    And request
    """
    {
      "email": "#(testUserEmail)",
      "password": "#(testUserPassword)"
    }
    """
    When method post
    Then status 200
    * def token = response.token

  Scenario: Obtener slots disponibles correctamente

    # ARRANGE
    Given path '/api/v1/slots'
    And header Authorization = 'Bearer ' + token
    And param professionalId = '22222222-2222-2222-2222-222222222222'
    And param siteId = '33333333-3333-3333-3333-333333333333'
    And param startDate = '2026-01-01T00:00:00Z'
    And param endDate = '2026-12-31T23:59:59Z'

    # ACT
    When method get

    # ASSERT
    Then status 200
    And match response == '#[]'