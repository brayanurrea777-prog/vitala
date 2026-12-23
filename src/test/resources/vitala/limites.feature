Feature: Límites de duración de una congelación

  Scenario Outline: Congelar <dias> días responde <estado>
    Given url karate.properties['urlBase']
    And path '/congelaciones'
    And request { dias: <dias> }
    When method post
    Then status <codigo>
    And match response.estado == '<estado>'

    Examples:
      | dias | codigo | estado       |
      | 60   | 201    | PROGRAMADA   |
      | 7    | 201    | PROGRAMADA   |
      | 6    | 422    | RECHAZADA    |
      | 61   | 422    | RECHAZADA    |


      