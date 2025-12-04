ftrresFeature: Data Driven Scenarios

Scenario Outline: Verification of Data Driven testing Post Call "<name>"
    Given url BaseURL
    And path '/api/users'
    And headers AuthToken
    And request {"name":"<name>","job":'<job>'}
    When method post
    And status 201

    Examples: 
      | name | job     |
      | Sid  | QA      |
      | Nick | lead    |
      | Jim  | Manager |

  Scenario Outline: Verification of Data Driven testing With CSV File Post Call  "<name>"
    Given url BaseURL
    And path '/api/users'
    And headers AuthToken
    And request {"name":"<name>","job":'(job)'}
    When method post
    And status 201
    Examples: 
      | read('classpath:Files/TestDataCSV.csv') | 