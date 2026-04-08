*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${url}         https://reqres.in
${API_Key}     pub_97ffa6430676e491dcfa8fb45cfb7b10385eb376439d869667b5f547f5e014bf

*** Test Cases ***

TC_001 Get User Profile Success
    [Documentation]         STATUS 200
    ${headers}=             Create Dictionary    x-api-key=${API_Key}
    ${response}=            GET                  ${url}/api/users/12             headers=${headers}    expected_status=200
    Should Be Equal As Integers                  ${response.status_code}         200
    ${json}=                 Set Variable        ${response.json()}
    Should Be Equal As Integers                  ${json["data"]["id"]}            12
    Should Be Equal                              ${json["data"]["email"]}         rachel.howell@reqres.in
    Should Be Equal                              ${json["data"]["first_name"]}    Rachel
    Should Be Equal                              ${json["data"]["last_name"]}     Howell
    Should Be Equal                              ${json["data"]["avatar"]}        https://reqres.in/img/faces/12-image.jpg

    Log    ✅ TC_001 Success - Response: ${response.json()}    level=INFO


TC_002 Get User Profile Not Found
    [Documentation]          STATUS 404
    ${headers}=              Create Dictionary    x-api-key=${API_Key}
    ${response}=             GET                  ${url}/api/users/555555         headers=${headers}    expected_status=404
    Should Be Equal As Integers                   ${response.status_code}         404
    Log    ✅ TC_002 Not Found - Status Code:     ${response.status_code}         level=INFO