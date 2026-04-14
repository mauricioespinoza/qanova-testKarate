Feature: Test API Users

  #Background:
   # Given url baseUrl

  @skip
  Scenario: Validar GET Users
    And path 'users'
    When method get
    Then status 200
    And match response == '#[10]'
    And match response[0].id == 1
    And match response[0].email contains '@'
    And match response[0].name == '#string'
    And match response[0].email == '#string'

#Pruebas banco BICE Richard
  @skip
  Scenario: Consultar todos los posts
    Given url baseUrl
    When method get
    Then status 200


  @skip
  Scenario: Consultar post específico
    * def result = call read('users.feature@prueba')
    * def imprime = result.response[0].id
    * print 'Request enviado: ', imprime
    Given url baseUrl
    And path imprime
    When method get
    Then status 200
    And match response.body == '#string'

  Scenario: Valida 128GB
    Given url 'https://api.restful-api.dev/objects'
    When method get
    Then status 200
    And match response[0].data.capacity == '128 GB'
