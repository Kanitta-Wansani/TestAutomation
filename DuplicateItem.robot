*** Settings ***
Library    Collections

*** Variables ***
@{LISTA}    1    2    3    5    6    8    9
@{LISTB}    3    2    1    5    6    0

*** Test Cases ***
TC_001 Find Duplicate Items
    ${result}=    Evaluate    list(set($LISTA) & set($LISTB))
    Log           ${result}