Feature: Gestión de citas médicas

  Background:

    * url baseUrl

    # ===============================
    # ARRANGE: autenticación
    # ===============================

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

    * def slotDisponible = '44444444-4444-4444-4444-444444444444'
    * def slotOcupado = '55555555-5555-5555-5555-555555555555'
    * def affiliateId = '11111111-1111-1111-1111-111111111111'

  # ==========================================================
  # CAMINO FELIZ
  # ==========================================================

  Scenario: Agendar cita exitosamente

    # ARRANGE
    Given path '/api/v1/appointments'
    And header Authorization = 'Bearer ' + token
    And request
    """
    {
      "availableSlotInstanceId": "#(slotDisponible)",
      "affiliateId": "#(affiliateId)"
    }
    """

    # ACT
    When method post

    # ASSERT
    Then status 201
    And match response.status == "scheduled"
    And match response.availableSlotInstanceId == slotDisponible

  # ==========================================================
  # EXCEPCIÓN: slot no existe
  # ==========================================================

  Scenario: Error cuando el slot no existe

    # ARRANGE
    Given path '/api/v1/appointments'
    And header Authorization = 'Bearer ' + token
    And request
    """
    {
      "availableSlotInstanceId": "99999999-9999-9999-9999-999999999999",
      "affiliateId": "#(affiliateId)"
    }
    """

    # ACT
    When method post

    # ASSERT
    Then status 404
    And match response.message contains "slot"

  # ==========================================================
  # EXCEPCIÓN: slot ya ocupado
  # ==========================================================

  Scenario: Error cuando el slot no está disponible

    # ARRANGE
    Given path '/api/v1/appointments'
    And header Authorization = 'Bearer ' + token
    And request
    """
    {
      "availableSlotInstanceId": "#(slotOcupado)",
      "affiliateId": "#(affiliateId)"
    }
    """

    # ACT
    When method post

    # ASSERT
    Then status 409
    And match response.message contains "disponible"
