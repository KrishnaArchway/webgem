//=============================================================================
// function applyAll()
//=============================================================================
function applyAll( p_form, p_apply_all)
{
    var l_errs = checkGroupValidity( p_form
                                   , 0
                                   , g_iNumChildProfiles
                                   );
    var l_bApplyCurrent = true;
    var l_bApplyFuture  = true;
    var l_ApplyType     = 'All';
    if( p_apply_all == 'current')
    {
        l_bApplyFuture = false;    
        l_ApplyType    = 'Current';
    }
    if( p_apply_all == 'future')
    {
        l_bApplyCurrent = false;    
        l_ApplyType     = 'Future';
    }

    if( l_errs.length > 0)
    {
        l_errs = 'In the "Apply ' + l_ApplyType + '" section:\r\n\r\n'
               + l_errs
        alert( l_errs);
    }
    else if( confirm( 'Are you sure you want to Apply ' + l_ApplyType + '?\r\n\r\n'

                    + 'If you proceed, all of the ' + g_iNumBpsTotal + ' Stores defined in this query will be\r\n'
                    + 'updated with the values specified in the "Apply ' + l_ApplyType + '" section.\r\n\r\n'

                    + 'As a result of this action, any changes you have made below the\r\n'
                    + 'Apply ' + l_ApplyType + ' section will be ignored.'

                    + ( p_apply_all == null
                      ? '\r\n\r\n*** If either the current (top half) or future (bottom half) sections\r\n'
                      + 'are blank, then the values WILL BE REMOVED.'
                      : ''
                      )
                    ))
    {
        p_form.action = 'action_custom_store_profiles_save.jsp?apply_all=' + ( p_apply_all == null
                                                                             ? 'all'
                                                                             : p_apply_all);
        p_form.submit();
    }
}


//=============================================================================
// function checkGroupValidity( p_form, p_offset, p_delim, p_num_children)
//=============================================================================
function checkGroupValidity( p_form, p_row, p_num_children)
{
    var l_iNumControlsPerSeg = 4
                             + 7 * p_num_children;

    var l_iNumControlsPerRow = 2 * 4
                             + 2
                             + 2 * 7 * p_num_children;
    var l_iCurrOffset        = p_row * l_iNumControlsPerRow;

    // Make sure that the data is correct.
    dalert( 'checkGroupValidity( ' + p_row + ', ' + p_num_children + ')');
    dalert( 'checkGroupValidity: l_iNumControlsPerSeg: ' + l_iNumControlsPerSeg);
    dalert( 'checkGroupValidity: l_iNumControlsPerRow: ' + l_iNumControlsPerRow);
    dalert( 'checkGroupValidity: l_iCurrOffset: '        + l_iNumControlsPerRow);

    var l_iNumErrors = 0;
    var l_AllErrors  = '';
    
    var l_V_EFFD_NEW_FUTR = p_form[ l_iCurrOffset + l_iNumControlsPerSeg + 0];
    dalert( 'l_V_EFFD_NEW_FUTR.name: ' + l_V_EFFD_NEW_FUTR.name);
    var l_V_PMIN_NEW_CURR = p_form[ l_iCurrOffset + 0                    + 0];
    dalert( 'l_V_PMIN_NEW_CURR.name: ' + l_V_PMIN_NEW_CURR.name);
    var l_V_PMAX_NEW_CURR = p_form[ l_iCurrOffset + 0                    + 2];
    dalert( 'l_V_PMAX_NEW_CURR.name: ' + l_V_PMAX_NEW_CURR.name);
    var l_V_PMIN_NEW_FUTR = p_form[ l_iCurrOffset + l_iNumControlsPerSeg + 2];
    dalert( 'l_V_PMIN_NEW_FUTR.name: ' + l_V_PMIN_NEW_FUTR.name);
    var l_V_PMAX_NEW_FUTR = p_form[ l_iCurrOffset + l_iNumControlsPerSeg + 4];
    dalert( 'l_V_PMAX_NEW_FUTR.name: ' + l_V_PMAX_NEW_FUTR.name);

    var l_err = CheckElemDateFuture( l_V_EFFD_NEW_FUTR, 'Eff. Date', false);
    if( l_err.length > 0)
        l_AllErrors += '  ' + (++l_iNumErrors) + ') ' + l_err + '\r\n';
    dalert( 'l_AllErrors 1: ' + l_AllErrors);

    if(    (    (l_V_PMIN_NEW_CURR.value.length > 0)
             || (l_V_PMAX_NEW_CURR.value.length > 0)
           )
        && (    (l_V_PMIN_NEW_CURR.value.length == 0)
             || (l_V_PMAX_NEW_CURR.value.length == 0)
           )
      )
        l_AllErrors += '  ' + (++l_iNumErrors) + ') If Current Min or Max is filled out, then they BOTH must be filled out\r\n';
    dalert( 'l_AllErrors 2: ' + l_AllErrors);

    if(    (    (l_V_EFFD_NEW_FUTR.value.length > 0)
             || (l_V_PMIN_NEW_FUTR.value.length > 0)
             || (l_V_PMAX_NEW_FUTR.value.length > 0)
           )
        && (    (l_V_EFFD_NEW_FUTR.value.length == 0)
             || (l_V_PMIN_NEW_FUTR.value.length == 0)
             || (l_V_PMAX_NEW_FUTR.value.length == 0)
           )
      )
        l_AllErrors += '  ' + (++l_iNumErrors) + ') If a Future Eff. Date or Min or Max is filled out, then they ALL must be filled out\r\n';
    dalert( 'l_AllErrors 3: ' + l_AllErrors);

    if(    (l_V_PMIN_NEW_CURR.value.length > 0)
        && (l_V_PMAX_NEW_CURR.value.length > 0))
    {
        if( !isNumeric( l_V_PMIN_NEW_CURR.value))
            l_AllErrors += '  ' + (++l_iNumErrors) + ') The current Min value must be an integer\r\n';
        if( !isNumeric( l_V_PMAX_NEW_CURR.value))
            l_AllErrors += '  ' + (++l_iNumErrors) + ') The current Max value must be an integer\r\n';
        if(    (isNumeric( l_V_PMIN_NEW_CURR.value))
            && (isNumeric( l_V_PMAX_NEW_CURR.value))
            && (parseInt( l_V_PMIN_NEW_CURR.value) > parseInt( l_V_PMAX_NEW_CURR.value)))
            l_AllErrors += '  ' + (++l_iNumErrors) + ') The current Min value must less then the Max value\r\n';
    }
    dalert( 'l_AllErrors 4: ' + l_AllErrors);

    if(    (l_V_PMIN_NEW_FUTR.value.length > 0)
        && (l_V_PMAX_NEW_FUTR.value.length > 0))
    {
        if( !isNumeric( l_V_PMIN_NEW_FUTR.value))
            l_AllErrors += '  ' + (++l_iNumErrors) + ') The future Min value must be an integer\r\n';
        if( !isNumeric( l_V_PMAX_NEW_FUTR.value))
            l_AllErrors += '  ' + (++l_iNumErrors) + ') The future Max value must be an integer\r\n';
        if(    (isNumeric( l_V_PMIN_NEW_FUTR.value))
            && (isNumeric( l_V_PMAX_NEW_FUTR.value))
            && (parseInt( l_V_PMIN_NEW_FUTR.value) > parseInt( l_V_PMAX_NEW_FUTR.value)))
            l_AllErrors += '  ' + (++l_iNumErrors) + ') The future Min value must less then the Max value\r\n';
    }
    dalert( 'l_AllErrors 5: ' + l_AllErrors);
    
    var l_bFutureValidFlagSet = false;
    var l_valid_idx = 0;
    for( l_valid_idx = 0
       ; l_valid_idx < p_num_children
       ; ++l_valid_idx)
    {
        var l_valid_checkbox = p_form.elements[ l_iCurrOffset + l_iNumControlsPerSeg + 2 + 5 + (l_valid_idx * 7)];
        dalert( 'l_valid_checkbox.name: ' + l_valid_checkbox.name);
        if( l_valid_checkbox.value == 'Y')
        {
            l_bFutureValidFlagSet = true;
            break;
        }
    }
    if(    (l_bFutureValidFlagSet == true)
        && (    (l_V_EFFD_NEW_FUTR.value.length == 0)
             || (l_V_PMIN_NEW_FUTR.value.length == 0)
             || (l_V_PMAX_NEW_FUTR.value.length == 0)
           )
      )
        l_AllErrors += '  ' + (++l_iNumErrors) + ') If any future valid flags are set, then the future Eff. Date, Min and Max values must be set\r\n';
    dalert( 'l_AllErrors 6: ' + l_AllErrors);

    return l_AllErrors;
}

//=============================================================================
// function  processForm( p_form)
//=============================================================================
function  processForm( p_form)
{
    dalert( 'Processing Profile Form');
    
    if( p_form.btn_pressed.value == 'back_button')
    {
        p_form.action = 'action_custom_store_profiles.jsp?back=Y';
        p_form.submit();
        return;
    }

    dalert( 'processForm: Checking Validity');
    var l_row_idx = 0;
    var l_TotalErrors = '';
    var l_iTotalErrors = 0;
    for( l_row_idx = 1
       ; l_row_idx <= g_iNumBpsShown
       ; ++l_row_idx)
    {
        dalert( 'processForm: Checking Validity for row: ' + l_row_idx);
        var l_errs = checkGroupValidity( p_form
                                       , l_row_idx
                                       , g_iNumChildProfiles
                                       );
        if( l_errs.length > 0)
        {
            l_TotalErrors += (l_TotalErrors.length == 0 ? '' : '\r\n\r\n')
                           + 'For the Store listed on row ' + l_row_idx + ':\r\n\r\n'
                           + l_errs
            l_iTotalErrors++;
        }
        
        if( l_iTotalErrors > 4)
        {
            l_TotalErrors += '\r\n\r\n      Too Many Errors.  Stopped Checking.'
            break;
        }
    }
    
    if( l_TotalErrors.length > 0)
        alert( l_TotalErrors);
    else
    {
        if( p_form.btn_pressed.value == 'next_button')
        {
            p_form.START_ROW.value = (parseInt( p_form.START_ROW.value) + g_iNumBpsPerPage);
            p_form.END_BEFORE.value = (parseInt( p_form.END_BEFORE.value) + g_iNumBpsPerPage);
            dalert( 'Reset START_ROW: ' + p_form.START_ROW.value + ' END_BEFORE: ' + p_form.END_BEFORE.value);
        }
        else if( p_form.btn_pressed.value == 'prev_button')
        {
            if( lessthen( p_form.START_ROW.value, g_iNumBpsPerPage))
            {
                p_form.START_ROW.value = 0;
                p_form.END_BEFORE.value = g_iNumBpsPerPage;
            }
            else
            {
                p_form.START_ROW.value = (parseInt( p_form.START_ROW.value) - g_iNumBpsPerPage);
                p_form.END_BEFORE.value = (parseInt( p_form.END_BEFORE.value) - g_iNumBpsPerPage);
            }
        }
        else if( p_form.btn_pressed.value == 'first_button')
        {
            p_form.START_ROW.value = 0;
            p_form.END_BEFORE.value = g_iNumBpsPerPage;
        }
        else if( p_form.btn_pressed.value == 'last_button')
        {
            p_form.START_ROW.value = g_iNumBpsTotal - g_iNumBpsPerPage;
            p_form.END_BEFORE.value = g_iNumBpsTotal;
        }
        else if( p_form.btn_pressed.value == 'save_button')
        {
            p_form.action = 'action_custom_store_profiles_save.jsp';
        }
        dalert( 'START_ROW: ' + p_form.START_ROW.value + ' END_BEFORE: ' + p_form.END_BEFORE.value);
        
        p_form.submit();
    }
}
