Feature: Check returned by API gorest.co.in
  Background:
    * url 'https://gorest.co.in/'
    * header Accept = 'application/json'

  Scenario: get list of all user
      Given path '/public/v2/users'
      When method GET
      Then status 200
      And def userResponse = response
      And match each userResponse[*].email contains '@'

  Scenario: get list of all user - bad url
    Given path '/public-ap/us'
    When method GET
    Then status 404

  Scenario: get user with id 8449800 by params
    Given path '/public/v2/users'
    And param id = '8449800'
    When method GET
    Then status 200

  Scenario: get list all the user having gender male
    Given path '/public/v2/users'
    And param gender = 'male'
    When method GET
    Then status 200
    And def userResponse = response
    And match each userResponse[*].gender == 'male'

  #contains ['male']   // espera una lista
  #== 'male'           // espera un string
  #contains only       // valida que la lista completa solo tenga ese valor
