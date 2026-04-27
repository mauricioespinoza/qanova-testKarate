Feature: validate a File

  Scenario: Validate a file
    #Lee el archivo como array de bytes
    * bytes data = read('result.json')
    * bytes expected = read('result.json')
    * match data == expected