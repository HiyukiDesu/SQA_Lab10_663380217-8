*** Comments ***
Name : นายปัญญา สุริวรรณ
Student_ID : 663380217-8
Section : 1


*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${CHROME_BROWSER_PATH}     ${EXECDIR}${/}ChromeForTesting${/}chrome.exe
${CHROME_DRIVER_PATH}      ${EXECDIR}${/}ChromeForTesting${/}chromedriver.exe
${REG_URL}                  http://localhost:7272/Lab10/Registration.html
${URL_Lab3}                 http://localhost:7272/Lab3/Registration.html

${First_Name}       Somsri
${Last_Name}        Sodsai
${Organization}     CS KKU
${Email}            somsri@kkumail.com
${Phone_No}         081-001-1234


*** Keywords ***
OpenChrome
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    ${service}=    Evaluate    sys.modules["selenium.webdriver.chrome.service"].Service(executable_path=r"${CHROME_DRIVER_PATH}")
    Create Webdriver    Chrome    options=${chrome_options}    service=${service}
    Set Selenium Speed  0.05


*** Test Cases ***
1. Register Success Full
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=firstname      ${First_Name}
    Input Text    id=lastname       ${Last_Name}
    Input Text    id=organization   ${Organization}
    Input Text    id=email          ${Email}
    Input Text    id=phone          ${Phone_No}
    Click Button  id=registerButton
    Page Should Contain    Success
    Close Browser

2. Register Success No Organization Info
    OpenChrome
    Go To    ${URL_Lab3}
    Page Should Contain    Event Registration
    Input Text    id=firstname      ${First_Name}
    Input Text    id=lastname       ${Last_Name}
    Input Text    id=email          ${Email}
    Input Text    id=phone          ${Phone_No}
    Click Button  id=registerButton
    Page Should Contain    Success
    Close Browser

3. Empty First Name
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=lastname       ${Last_Name}
    Input Text    id=organization   ${Organization}
    Input Text    id=email          ${Email}
    Input Text    id=phone          ${Phone_No}
    Click Button  id=registerButton
    Wait Until Element Is Visible    id=errors    3s
    Element Should Contain    id=errors    Please enter your first name!!
    Close Browser

4. Empty Last Name
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=firstname      ${First_Name}
    Input Text    id=organization   ${Organization}
    Input Text    id=email          ${Email}
    Input Text    id=phone          ${Phone_No}
    Click Button  id=registerButton
    Wait Until Element Is Visible    id=errors    3s
    Element Should Contain    id=errors    Please enter your last name!!
    Close Browser

5. Empty First Name and Last Name
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=organization   ${Organization}
    Input Text    id=email          ${Email}
    Input Text    id=phone          ${Phone_No}
    Click Button  id=registerButton
    Wait Until Element Is Visible    id=errors    3s
    Element Should Contain    id=errors    Please enter your name!!
    Close Browser

6. Empty Email
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=firstname      ${First_Name}
    Input Text    id=lastname       ${Last_Name}
    Input Text    id=organization   ${Organization}
    Input Text    id=phone          ${Phone_No}
    Click Button  id=registerButton
    Wait Until Element Is Visible    id=errors    3s
    Element Should Contain    id=errors    Please enter your email!!
    Close Browser

7. Empty Phone Number
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=firstname      ${First_Name}
    Input Text    id=lastname       ${Last_Name}
    Input Text    id=organization   ${Organization}
    Input Text    id=email          ${Email}
    Click Button  id=registerButton
    Wait Until Element Is Visible    id=errors    3s
    Element Should Contain    id=errors    Please enter your phone number!!
    Close Browser

8. Invalid Phone Number
    OpenChrome
    Go To    ${REG_URL}
    Page Should Contain    Event Registration
    Input Text    id=firstname      ${First_Name}
    Input Text    id=lastname       ${Last_Name}
    Input Text    id=organization   ${Organization}
    Input Text    id=email          ${Email}
    Input Text    id=phone          1234
    Click Button  id=registerButton
    Wait Until Element Is Visible    id=errors    3s
    Element Should Contain    id=errors    Please enter a valid phone number, e.g., 081-234-5678, 081 234 5678, or 081.234.5678
    Close Browser