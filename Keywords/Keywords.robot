*** Settings ***
Library    SeleniumLibrary
Resource   ../Variables/variables.robot

*** Keywords ***
Abrir Página Principal
    Open Browser    ${URL}    ${BROWSER}

Seleccionar Producto
    Wait Until Page Contains Element    ${PRODUCT_LINK}
    Click Element    ${PRODUCT_LINK}
    Wait Until Page Contains    ${PRODUCT_NAME}
    Page Should Contain         ${PRODUCT_NAME}

Agregar Producto Al Carrito
    Click Element    ${ADD_TO_CART_BTN}
    Handle Alert     action=ACCEPT

Ir Al Carrito
    Click Element    ${CART_LINK}
    Wait Until Page Contains    ${PRODUCT_NAME}

Completar Formulario De Compra
    Click Element    ${PLACE_ORDER_BTN}
    Wait Until Element Is Visible    css=#name    timeout=5s
    Input Text    css=#name       ${NAME}
    Input Text    css=#country    ${COUNTRY}
    Input Text    css=#city       ${CITY}
    Input Text    css=#card       ${CARD}
    Input Text    css=#month      ${MONTH}
    Input Text    css=#year       ${YEAR}

Confirmar Compra
    Wait Until Element Is Visible    ${PURCHASE_BTN}    timeout=5s
    Click Element                    ${PURCHASE_BTN}
