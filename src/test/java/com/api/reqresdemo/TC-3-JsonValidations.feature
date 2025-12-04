Feature: JSON Schema Validation

  Scenario: Get a Single User and Verify its JSON Fields
    Given url 'https://reqres.in/api/users/2'
    When method GET
    Then match response == '#object'
    * def jsonSchemaExpected =
  """
  {
    "data": {
      "id": "#number",
      "email": "#string",
      "first_name": "#string",
      "last_name": "#string",
      "avatar": "#string"
    },
    "support": {
      "url": "#string",
      "text": "#string"
    },
    "_meta": {
      "powered_by": "#string",
      "upgrade_url": "#string",
      "docs_url": "#string",
      "template_gallery": "#string",
      "message": "#string",
      "features": ["#string"],
      "upgrade_cta": "#string"
    }
  }
  """
    * match response == jsonSchemaExpected

  Scenario: Validate with the Third Party
    Given url 'https://reqres.in/api/users/2'
    When method GET
    Then match response == '#object'
    * def jsonSchemaExpected = read('classpath:Files/dataSchema.json')
    * def jsonData = response
    * def parsedJsonData = karate.fromJson(jsonData)
    * def parsedJsonSchemaExpected = karate.fromJson(jsonSchemaExpected)
    * match parsedJsonData == parsedJsonSchemaExpected
