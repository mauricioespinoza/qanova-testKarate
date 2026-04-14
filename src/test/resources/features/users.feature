Feature: Test API Users

  Background:
    Given url baseUrl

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

  @prueba
  Scenario: Consultar todos los posts
    And path 'posts'
    When method get
    Then status 200
    And match response == '#[100]'
    And match response[0].userId == 1

  Scenario: Consultar post específico
    And path 'posts', 1
    When method get
    Then status 200
    * def postId = response.id
    And match postId == 1
    And match response.title contains 'sunt aut facere'