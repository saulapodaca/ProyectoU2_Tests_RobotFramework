*** Settings ***
Library     SeleniumLibrary
Resource    ../Data/variables.robot
Resource    ../Resources/keywords.robot

*** Test Cases ***
TC_001_Agregar_Quitar_Elementos
    Open Browser    ${URL}add_remove_elements/      ${BROWSER}
    #Agregamos 20 elementos
    FOR    ${i}    IN RANGE    20
        Click Button    Add Element
    END
    #Validamos que haya 20 botones Delete
    ${elementos}=    Get Element Count    xpath=//button[text()='Delete']
    Should Be Equal As Integers    ${elementos}    20

    #Eliminamos uno por uno
    FOR    ${i}    IN RANGE    20
        Click Button    xpath=(//button[text()='Delete'])[1]
    END

    #Validamos que ya no haya elementos
    ${elementos_final}=    Get Element Count    xpath=//button[text()='Delete']
    Should Be Equal As Integers    ${elementos_final}    0

    Close Browser

TC_002_Autenticacion_Basica_Credenciales_Validas
    Open Browser    https://admin:admin@the-internet.herokuapp.com/basic_auth        ${BROWSER}
    Page Should Contain    Congratulations! You must have the proper credentials.

    Close Browser
TC_002_Autenticacion_Basica_Credenciales_Invalidas
    Open Browser    https://admin1:admin1@the-internet.herokuapp.com/basic_auth    ${BROWSER}
    Page Should Not Contain    Congratulations! You must have the proper credentials.

    Close Browser

TC_003_Checkboxes
    Open Browser        ${URL}checkboxes        ${BROWSER}
    #Checkbox 1
    Select Checkbox    xpath=(//input[@type='checkbox'])[1]
    Checkbox Should Be Selected    xpath=(//input[@type='checkbox'])[1]

    #Checkbox 2
    Select Checkbox    xpath=(//input[@type='checkbox'])[2]
    Checkbox Should Be Selected    xpath=(//input[@type='checkbox'])[2]

    Close Browser

TC_004_Context_Menu
    Open Browser    ${URL}context_menu      ${BROWSER}
    #Click derecho en la caja
    Open Context Menu    id=hot-spot

    #Validamnos texto de la alerta y aceptamos
    Alert Should Be Present    You selected a context menu

    #Validamos que la alerta ya no está
    Alert Should Not Be Present

    Close Browser

TC_005_Elementos_Que_Desaparecen
    Open Browser    ${URL}disappearing_elements      ${BROWSER}
    Actualizar Hasta Que Gallery Sea Visible
    Page Should Contain Element    xpath=//a[text()='Gallery']

    Actualizar Hasta Que Gallery No Sea Visible
    Page Should Not Contain Element    xpath=//a[text()='Gallery']

    Close Browser

TC_006_Drag_And_Drop
    Open Browser    ${URL}drag_and_drop      ${BROWSER}

     #Arrastramos A -> B
    Drag And Drop    id=column-a    id=column-b
    Validar Intercambio    B    A

    #Arrastramos B -> A
    Drag And Drop    id=column-a    id=column-b
    Validar Intercambio    A    B

    Close Browser

TC_007_Controles_Dinamicos
    Open Browser    ${URL}dynamic_controls     ${BROWSER}

    #Click en Remove
    Click Button    Remove

    #Validamos que el checkbox fue removido
    Wait Until Element Is Not Visible    id=checkbox    10s
    Page Should Not Contain Element     id=checkbox

    #Click en Enable
    Click Button    Enable

    #Validamos que el input fue habilitado
    Wait Until Element Is Enabled    xpath=//input[@type='text']    10s
    Element Should Be Enabled       xpath=//input[@type='text']

    Close Browser

TC_008_Menu_Flotante
    Open Browser    ${URL}floating_menu     ${BROWSER}
    #Nos desplazamos hasta el fondo de la página
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)

    #Validamos que las opciones del menú están visibles
    Element Should Be Visible    xpath=//a[text()='Home']
    Element Should Be Visible    xpath=//a[text()='News']
    Element Should Be Visible    xpath=//a[text()='Contact']
    Element Should Be Visible    xpath=//a[text()='About']

    Close Browser

TC_009_Autenticacion_Con_Formulario
    Open Browser    ${URL}login     ${BROWSER}

    Login Valido
    Logout
    Login Usuario Invalido
    Login Password Invalido

    Close Browser

TC_010_Teclas_Presionadas
    Open Browser    ${URL}key_presses     ${BROWSER}

    #Click en el input
    Click Element    id=target

    #Cuando presionamos ESC
    Press Keys    id=target    ESCAPE
    Page Should Contain    You entered: ESCAPE

    #Click de nuevo
    Click Element    id=target

    #Cuando presionamos SPACE
    Press Keys    id=target    SPACE
    Page Should Contain    You entered: SPACE

    Close Browser
