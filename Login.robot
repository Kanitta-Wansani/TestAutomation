*** Settings ***
Library                             SeleniumLibrary
Suite Setup                         Set Selenium Speed            0.2s
Suite Teardown                      Close All browser

*** Variables ***
${URL}                              https://the-internet.herokuapp.com/login
${browser}                          chrome
#Login
${locator_user_login}               id=username
${locator_password_login}           id=password
${locator_btn_login}                xpath=//*[@id="login"]/button

#Logout
${locator_btn_logout}               xpath=//*[@id="content"]/div/a

*** Keywords ***
Open Website
    Open Browser                    ${URL}    ${browser}    executable_path=/opt/homebrew/bin/chromedriver
    Maximize browser Window
    Wait Until page Contains        Login Page

*** Test Cases ***
TC_001 Login success
    Open Website
    Wait Until Element is Visible   ${locator_user_login}
    Wait Until Element is Visible   ${locator_password_login}
    Input Text                      ${locator_user_login}            tomsmith
    Input Text                      ${locator_password_login}        SuperSecretPassword!
    Click Element                   ${locator_btn_login}
    Wait Until page Contains        You logged into a secure area!

TC_002 Login failed - Password incorrect
    Open Website
    Wait Until Element is Visible   ${locator_user_login}
    Wait Until Element is Visible   ${locator_password_login}
    Input Text                      ${locator_user_login}            tomsmith
    Input Text                      ${locator_password_login}        Password!
    Click Element                   ${locator_btn_login}
    Wait Until page Contains        Your password is invalid!

TC_003 Login failed - Username not found
    Open Website
    Wait Until Element is Visible   ${locator_user_login}
    Wait Until Element is Visible   ${locator_password_login}
    Input Text                      ${locator_user_login}            tomholland
    Input Text                      ${locator_password_login}        Password!
    Click Element                   ${locator_btn_login}
    Wait Until page Contains        Your username is invalid!