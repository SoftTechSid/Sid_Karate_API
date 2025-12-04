Feature: Create Folder in Box API and Delete

  Scenario: Box API Workflow with OAuth 2.0 token
    Given url BaseURL
    And headers AuthToken
    And path '2.0/folders'
    And header Authorization = 'Bearer ' + AuthToken
    * def randomId = Math.floor(Math.random() * 10000) + 1
    * def folderName = 'Sid' + randomId
    And request {"name": "#(folderName)", "parent": {"id": "0"}}
    When method post
    Then status 201
    And print response
    And print response.id
    * def FolderId = response.id
    * karate.set('FolderId', FolderId)
    And print FolderId
    And path '2.0/folders/' + FolderId
    And header Authorization = 'Bearer ' + AuthToken
    When method delete
    Then status 204
