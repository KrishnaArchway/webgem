function  processForm( p_form)
{
    dalert( 'action_custom_sku_pkg_profiles.js::processForm');

    if( p_form.btn_pressed.value == 'back_button')
    {
        p_form.action = 'action_custom_sku_pkg_profiles.jsp?back=Y';
        p_form.submit();
        return;
    }

    if( p_form.btn_pressed.value == 'next_button')
    {
        p_form.START_ROW.value = (parseInt( p_form.START_ROW.value) + g_iNumSkusPerPage);
        p_form.END_BEFORE.value = (parseInt( p_form.END_BEFORE.value) + g_iNumSkusPerPage);
        dalert( 'Reset START_ROW: ' + p_form.START_ROW.value + ' END_BEFORE: ' + p_form.END_BEFORE.value);
    }
    else if( p_form.btn_pressed.value == 'prev_button')
    {
        if( lessthen( p_form.START_ROW.value, g_iNumSkusPerPage))
        {
            p_form.START_ROW.value = 0;
            p_form.END_BEFORE.value = g_iNumSkusPerPage;
        }
        else
        {
            p_form.START_ROW.value = (parseInt( p_form.START_ROW.value) - g_iNumSkusPerPage);
            p_form.END_BEFORE.value = (parseInt( p_form.END_BEFORE.value) - g_iNumSkusPerPage);
        }
    }
    else if( p_form.btn_pressed.value == 'first_button')
    {
        p_form.START_ROW.value = 0;
        p_form.END_BEFORE.value = g_iNumSkusPerPage;
    }
    else if( p_form.btn_pressed.value == 'last_button')
    {
        p_form.START_ROW.value = g_iNumSkusTotal - g_iNumSkusPerPage;
        p_form.END_BEFORE.value = g_iNumSkusTotal;
    }
    else if( p_form.btn_pressed.value == 'save_button')
    {
        p_form.action = 'action_custom_sku_pkg_profiles_save.jsp';
    }
    dalert( 'START_ROW: ' + p_form.START_ROW.value + ' END_BEFORE: ' + p_form.END_BEFORE.value);

    p_form.submit();
}
