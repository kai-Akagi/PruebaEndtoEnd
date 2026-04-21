*** Settings ***
Resource    ../Variables/variables.robot
Resource    ../Keywords/Keywords.robot

*** Test Cases ***
TC_001 E2E Compra
    Abrir Página Principal
    Seleccionar Producto
    Sleep    2s
    Agregar Producto Al Carrito
    Sleep    2s
    Ir Al Carrito
    Sleep    2s
    Completar Formulario De Compra
    Sleep    2s
    Confirmar Compra
    Close Browser








