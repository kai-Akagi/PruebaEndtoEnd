*** Variables ***
${URL}           https://www.demoblaze.com
${BROWSER}       firefox

# Datos de compra
${NAME}          jav
${COUNTRY}       mex
${CITY}          cdobr
${CARD}          00000124578980
${MONTH}         12
${YEAR}          2029

# Selectores
${PRODUCT_LINK}          css=a[href='prod.html?idp_=6']
${PRODUCT_NAME}          Sony xperia z5
${ADD_TO_CART_BTN}       xpath=//a[@class='btn btn-success btn-lg']
${CART_LINK}             css=a[href='cart.html']
${PLACE_ORDER_BTN}       xpath=//button[text()='Place Order']
${PURCHASE_BTN}          xpath=//button[text()='Purchase']