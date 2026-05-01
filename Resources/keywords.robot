*** Settings ***
Library     SeleniumLibrary

*** Keywords ***
Actualizar Hasta Que Gallery Sea Visible
    FOR    ${i}    IN RANGE    30
        ${existe}=    Run Keyword And Return Status    Page Should Contain Element    xpath=//a[text()='Gallery']
        IF    ${existe}
            RETURN
        END
        Reload Page
        Sleep    0.5s
    END
    Fail    El botón Gallery no apareció después de actualizar varias veces.

Actualizar Hasta Que Gallery No Sea Visible
    FOR    ${i}    IN RANGE    30
        ${existe}=    Run Keyword And Return Status    Page Should Contain Element    xpath=//a[text()='Gallery']
        IF    not ${existe}
            RETURN
        END
        Reload Page
        Sleep    0.5s
    END
    Fail    El botón Gallery no desapareció después de actualizar varias veces.

Validar Intercambio
    [Arguments]    ${esperadoA}    ${esperadoB}
    ${textoA}=    Get Text    id=column-a
    ${textoB}=    Get Text    id=column-b

    Should Contain    ${textoA}    ${esperadoA}
    Should Contain    ${textoB}    ${esperadoB}

Login Valido
    Input Text    id=username    tomsmith
    Input Text    id=password    SuperSecretPassword!
    Click Button    xpath=//button[@type='submit']

    Wait Until Page Contains    You logged into a secure area!    5s

Logout
    Click Link    Logout
    Wait Until Page Contains    You logged out of the secure area!    5s

Login Usuario Invalido
    Input Text    id=username    tomsmith1
    Input Text    id=password    SuperSecretPassword!
    Click Button    xpath=//button[@type='submit']

    Wait Until Page Contains    Your username is invalid!    5s

Login Password Invalido
    Input Text    id=username    tomsmith
    Input Text    id=password    SuperS1ecretPassword!
    Click Button    xpath=//button[@type='submit']

    Wait Until Page Contains    Your password is invalid!    5s