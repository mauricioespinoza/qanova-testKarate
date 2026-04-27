Feature: Uso de funciones

  Background:
    #Necesitoapikey para este recurso, la obtengo al generar cuenta en el sitio
    * url 'https://reqres.in/'
    * header Accept = 'application/json'
    * def sleep =
"""
function(seconds){
  for (var i = 0; i < seconds; i++) {
    java.lang.Thread.sleep(1000);
  }
}
"""


  Scenario: Use $
    Given path 'api/users/2'
    When method GET
    Then status 200
    And match $.data contains {id:2}
    * print 'Pausa de 5 segundos por función java-- puedo usar karate.sleep(5000) tbm'
    And call sleep 5

  Scenario: Call get test user with id 2
    Given path 'api/users/2'
    When method GET
    Then status 200
    Then print response
    #And match response =={"data": {"id": 2,"email": "janet.weaver@reqres.in","first_name": "Janet","last_name": "Weaver","avatar": "https://reqres.in/img/faces/2-image.jpg"}}