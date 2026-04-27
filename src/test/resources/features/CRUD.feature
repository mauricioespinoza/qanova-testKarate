Feature: product endpoint

  Background:
    #Necesito apikey para este recurso, la obtengo al generar cuenta en el sitio
    * url 'https://reqres.in/'
    * header Accept = 'application/json'

  Scenario: Crea usuario com POST
    Given path 'api/users/'
    And request
    """
    {"data": {
      "id": 666,
      "email": "mauro.spinoza@reqres.in",
      "first_name": "Mauro",
      "last_name": "Weaver",
      "avatar": "https://reqres.in/img/faces/2-image.jpg"
      },
     "support": {
      "url": "https://benhowdle.im/first-cto-playbook?utm_source=reqres&utm_medium=json&utm_campaign=referral",
      "text": "Become a better CTO. A playbook of painful stories and practical advice from a two-time startup CTO."
      },
     "_meta": {
      "powered_by": "ReqRes",
      "docs_url": "https://app.reqres.in/documentation",
      "upgrade_url": "https://app.reqres.in/upgrade",
      "example_url": "https://app.reqres.in/examples/notes-app",
      "variant": "v1_b",
      "message": "This is a read-only demo endpoint. Sign up to create your own collections with full CRUD and auth.",
    "cta": {
      "label": "Get started",
      "url": "https://app.reqres.in/upgrade"
    },
    "context": "legacy_success"
    }
  }
    """
    When method POST
    Then status 201
    And match response.data.id == '#number'
    * def identificador = response.data.id
    * print 'Se agrego OK: ', identificador

    #Dado que es una emulación, el POST no queda grabado, por tanto se obtiene id de otro usuario
  Scenario: Obtiene usuario creado
    Given path 'api/users/'
    When method GET
    Then status 200
    * def users = karate.jsonPath(response, "$.data[?(@.first_name == 'Janet')]")
    * match users != []
    * def user = users[0]
    * def id = user.id
    * print id
    #And match response contains {id: '#(identificador)', nombre: "#string"}

  @skip
  Scenario: Actualiza usuario creado
    Given path 'api/users/', 666
    And request {identificador: '#(identificador)', nombre:"Rachel", edad:0}
    When method PUT
    Then status 200
    And match response contains {identificador: '#(identificador)', nombre: "Rachel"}

  Scenario: Obtiene lista de usuarios
    Given path 'api/users/'
    When method GET
    Then status 200
    And print "---- LISTA DE USUARIOS ----"
    And print response

  @skip
  Scenario: Borra usuario creado por ID
    Given path 'api/users/', identificador
    When method DELETE
    Then status 200

  @skip
  Scenario: Borra usuario creado por request
    Given path 'api/users/'
    And request {identificador: '#(identificador)', nombre:"Rachel", edad:0}
    When method DELETE
    Then status 500

  @skip
  Scenario: Verifica que usuario ya no exista en lista
    Given path 'api/users/'
    When method GET
    Then status 200
    And print "---- LISTA DE USUARIOS ----"
    And print response