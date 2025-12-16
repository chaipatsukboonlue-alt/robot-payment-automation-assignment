*** Variables ***
# ---------- Login ----------
${LOC_USERNAME_INPUT}                //input[@type='text' and contains(@class,'input')]
${LOC_LOGIN_NEXT_BTN}                //button[@data-e2e='login-button-next']
${LOC_PASSWORD_INPUT}                //input[@type='password' and contains(@class,'input')]
${LOC_PASSWORD_NEXT_BTN}             //button[@data-e2e='password-button-next']

# ---------- Navbar ----------
${LOC_NAVBAR_EXPAND_BTN}             //button[contains(@class,'tmb-sidenav-cds-button-primary')]
${LOC_PAYMENT_MENU_BLOCK}            //div[contains(@class,'cds-nav-item__content')][.//span[normalize-space()='Payment']]
${LOC_PAYMENT_MENU_ICON}             //div[contains(@class,'cds-nav-item__content')][.//i[contains(@class,'icon-menu-payment')]]

# ---------- Submenu ----------
${LOC_CREATE_PAYMENT_IMPORT_SUB}     //span[@id='sidenav-subitem-3' and contains(normalize-space(.),'Create Payment Import File')]

# ---------- Page Ready / Container ของปุ่มภายใน ----------
${LOC_MENU_ACTIONS_CONTAINER}        //div[contains(@class,'css-1rrp9n9')]
${LOC_CREATE_NEW_FILE_BTN_ALT1}      //button[normalize-space(.)='Create new file']

# ---------- Overlay / Loader ----------
${LOC_GENERIC_OVERLAY_OR_SPINNER}    //div[contains(@class,'overlay') or contains(@class,'spinner') or contains(@class,'loading') or contains(@class,'backdrop')]

# ---------- Upload Process ----------
${LOC_PAYMENT_IFRAME}          //iframe[contains(@src,'/bizone/converter')]
${LOC_UPLOAD_PAYMENT}    //*[@id="layout-wrapper"]/div/div[3]/div[2]/div/div[2]/div[2]/div[2]/label/div
${LOC_CONFIRM_BTN}    //*[@id="layout-wrapper"]/div/div[3]/div[2]/div/div[3]/button[2]
${LOC_UPLOAD_FIELD}    //*[@id="layout-wrapper"]/div/div[2]/div[2]/div/div/div[3]/div/div
${LOC_UPLOAD_NEXT_BTN}    //*[@id="__next"]/main/footer/button

# ---------- Fill Information Process ----------
${LOC_TAX_ID}    //*[@id="modal-details"]/div[2]/div[1]/div[2]/label/div/input
${LOC_DROPDOWN_DEBIT}    //*[@id="modal-details"]/div[2]/div[2]/div[1]/div/label/div[1]
${LOC_DROPDOWN_PAYMENT}    //*[@id="modal-details"]/div[2]/div[2]/div[2]/div/label/div[1]
${LOC_DEBIT_SELECT}            //p[normalize-space(.)='147 1 05003 7']
${LOC_PAYMENT_SELECT}          //p[normalize-space(.)='Direct Debit']
${CALENDAR_BTN}    //*[@id="modal-details"]/div[2]/div[2]/div[3]/div/label/div[2]
${CURRENT_DATE}    //button[@role="gridcell" and @aria-current="date"]
${LOC_CONFIRM_UPLOAD}    //*[@id="layout-wrapper"]/div/div[3]/div[2]/div/div[3]/button[2]

# ---------- Generate ----------
${SELECT_ALL_TRANSACTIONS}    //input[@id="all"]
${GENERATE_BTN}    //button[normalize-space()='Generate file']


# ---------- Validate ----------
${VALIDATE_EFFECTIVE_DATE}    //div[@class='css-1kbit0o e6x6xlc0'][2]//div[@class='css-v0elue e6x6xlc0'][1]//p[@class='text-right css-diggpi ee0iwmm0']
${VALIDATE_DIRECT_DEBIT}    //div[@class='css-1kbit0o e6x6xlc0'][1]//div[@class='css-v0elue e6x6xlc0'][1]//p[@class='text-right css-diggpi ee0iwmm0']    



