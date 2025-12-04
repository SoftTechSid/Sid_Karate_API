Feature: Verification of End Point

  Scenario: Validation of Get API Request
    Given url BaseURL
    And path '/api/users?page=2'
    And headers AuthToken
    When method get
    Then status 200

  Scenario: Validation of Get API Request
    Given url BaseURL
    And path '/api/users?id=7'
    And headers AuthToken
    When method get
    Then status 200
    And print response
    * def actualResponse = read('classpath:ResponsePayload/TC-1-Get-Response.json')
    And match response == actualResponse  
    

Scenario: Verification of Post Call
    Given url BaseURL
    And path '/api/users'
    And headers AuthToken
    And request {"name":"Nick","job":"lead"}
    When method post
    And status 201
    And print response
    And match response.name == 'Nick'
    And match response.job == 'lead'
