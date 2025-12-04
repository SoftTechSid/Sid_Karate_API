Feature: CRUD Operations Demo API

  Scenario: Get the User
    Given url BaseURL
    And path '/api/users/2'
    And headers AuthToken
    When method Get
    Then status 200
    And print response

  Scenario: create new entity
    Given url BaseURL
    And path '/api/users'
    And headers AuthToken
    When method post
    And request {"name":"morpheus","job":"leader"}
    Then status 201
    And print response

  Scenario: Update the Entity
    Given url BaseURL
    And path '/api/users/2'
    And headers AuthToken
    And request {"name":"Nick","job":"zion resident"}
    When method put
    Then status 200
    And print response

  Scenario: Update the Entity
    Given url BaseURL
    And path '/api/users/2'
    And headers AuthToken
    And request {"name":"Sid","job":"zion resident"}
    When method patch
    Then status 200
    And print response

  Scenario: Get the User
    Given url BaseURL
    And path '/api/users/2'
    And headers AuthToken
    When method Get
    Then status 200
    And print response

  Scenario: Delete the User
    Given url BaseURL
    And path '/api/users/2'
    And headers AuthToken
    When method delete
    Then status 204
    
    Scenario: Verification of Post Call  <Negative Scenario Validatios>
    Given url BaseURL
    And path '/api/users'
    And headers AuthToken
    And request {"name":"Nick","job":"lead"}
    When method post
    And status 201
    And print response
    And match response.name == 'Joy'
    And match response.job == 'ScrumMaster'
