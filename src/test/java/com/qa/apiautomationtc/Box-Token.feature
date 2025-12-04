Feature: Request Token from Box API

  Scenario: Request Token
    Given url 'https://api.box.com/oauth2/token'
    And header Content-Type = 'application/x-www-form-urlencoded'
    And request 'client_id=f72nztnhnkgytcj3rcx6p9endxgaduy2&client_secret=yK8njsjJfgf3Kcvm4WkTMbGMShF9mJf8&grant_type=authorization_code'
    When method post
    Then status 200
    And print response