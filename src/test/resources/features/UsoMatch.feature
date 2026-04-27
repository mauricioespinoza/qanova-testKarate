Feature: Check returned users by API

  Background:
    * url 'https://gorest.co.in'
    * header Accept = 'application/json'

  Scenario: get list of all users
    Given path '/public/v2/users'
    When method GET
    Then status 200
    And print response

# param envio de parametro
  Scenario: get user with id 8449794 by param
    Given path '/public/v2/users'
    And param id = 8449794
    When method GET
    Then status 200
    And print response
    And match $[0] contains {id:"#number", name:"#string", email:"#regex [A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}", gender:"#string"}

# #null // #notnull // #boolean // #number // #object // #array // #string // #regex // #uuid

  Scenario: Definition Not Equals Object

    * def expected = { nombre: 'Fer' }
    * def test = { nombre: 'Silvia' }

    * match test != { nombre: 'Antonio' }
    * match test != null
    * match test != 1
    * match test != true
    * match test != "Fernando"
    * match test != {}
    * match test != []
    * match test != '#array'
    * match test != '#boolean'
    * match test == '#object'
    * match test != '#(expected)'

  Scenario: Definition Not Equals Array

    * def arrayTest = [2,3,4]

    * match arrayTest != '#[1]'
    * match arrayTest == '#array'
    * match arrayTest != '#[]? _ > 2'
    * match arrayTest == '#[]? _ > 1'