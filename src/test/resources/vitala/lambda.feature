Feature: La Lambda procesa cada congelación una sola vez

  Scenario: Ejecutar la Lambda dos veces corre el vencimiento una sola vez
    * url karate.properties['urlBase']

    # 1. El afiliado solicita 30 días
    Given path 'congelaciones'
    And request { dias: 30 }
    When method post
    Then status 201

    # 2. Primera ejecución de la Lambda
    Given path 'lambda'
    And request {}
    When method post
    Then status 200

    # 3. Segunda ejecución de la Lambda
    Given path 'lambda'
    And request {}
    When method post
    Then status 200

    # 4. Consultar el vencimiento
    Given path 'afiliado'
    When method get
    Then status 200
    And match response.vencimiento == '2027-03-31'