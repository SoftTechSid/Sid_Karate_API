Feature: Verification of Basic Authentication

    Background: Get the url
    * def global = karate.read("file:src/test/java/resources/GlobalVariables/variables.json")
    * def userName = get global.userName
    * def userPassword = get global.userPassword
    * def final_url = "https://"+userName+":"+userPassword+"@"+global.baseURL
    * url get final_url


    Scenario: Basic Auth
    Given path "/"
    When method GET
    Then status 200
    Then match $ contains "Congratulations"