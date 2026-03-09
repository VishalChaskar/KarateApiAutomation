Feature:DummyJSON Products CRUD with Karate

Background:
    * url 'https://dummyjson.com'
    * header Content-Type = 'application/json'

Scenario: Create a new product
    Given path 'products', 'add'
    And request { title: 'Iphone 16' , price: 100 , category: 'smartphones'}
    When method post
    Then status 201
    And match response.title == 'Iphone 16'

Scenario: Get a product by ID
    Given path 'products','1'
    When method get
    Then status 200
    And match response.id == 1

Scenario: Update product
    Given path 'products','1'
    And request {title:'Oneplus 13R'}
    When method put
    Then status 200
    And match response.title == 'Oneplus 13R'

Scenario: Delete product
    Given path 'products','1'
    When method delete
    Then status 200
    And match response.isDeleted == true

