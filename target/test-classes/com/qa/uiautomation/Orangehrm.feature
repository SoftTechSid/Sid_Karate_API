Feature: Verify Login Page

  Scenario: Verification of HRM Log-In
    Given driver 'https://opensource-demo.orangehrmlive.com/web/index.php/auth/login'
    And maximize()
    And input("//input[@name='username']", 'Admin')
    And input("//input[@name='password']", 'admin123')
    And click("//button[@type='submit']")
    Then print driver.title
