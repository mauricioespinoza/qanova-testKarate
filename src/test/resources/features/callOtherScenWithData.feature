Feature: Feature call other scenario with data
# Permite hacer un test unitario, sin que se caiga por un match falso
  Background:
    * table data
      | input |
      | 1     |
      | 2     |
      | 3     |
      | 4     |

  Scenario:
    * def result = call read('PadreRecibeData.feature') data