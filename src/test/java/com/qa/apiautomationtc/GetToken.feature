Feature: Revoke Box API token

  Background: 
    * url 'https://api.box.com/oauth2/token'
    * header Content-Type = 'application/x-www-form-urlencoded'
    * def clientId = 'a8xw7u8payiwhswmi570t9pw4a0xb6i5'
    * def clientSecret = '0nHyIODPWWe6FBErVLdXytEwJs30FtZS'
    * def enterpriseId = '0'

  Scenario: Successfully fetch an access token
    Given form field grant_type = 'client_credentials'
    And form field client_id = clientId
    And form field client_secret = clientSecret
   # And form field box_subject_type = 'enterprise'
    And form field box_subject_id = enterpriseId
    When method POST
    Then status 200
    And match response contains { access_token: '#string', expires_in: '#number', token_type: 'bearer' }
    * print 'Access Token: ' + response.access_token
    * def accessToken = response.access_token
