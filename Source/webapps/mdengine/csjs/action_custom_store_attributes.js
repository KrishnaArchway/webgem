//=============================================================================
// function oldNewArray()
//
// Paralell Vectors
//=============================================================================
function oldNewArray ()
{
    this.m_old_array = new Array ();
    this.m_new_array = new Array ();
}


//=============================================================================
//=============================================================================
// Class formObj
//=============================================================================
//=============================================================================
function formObj_getDuples( p_duples, p_name)
{
    dalert( 'action_custom_store_attributes::formObj_getDuples');
    dalert( 'action_custom_store_attributes::formObj_getDuples: index ' + this.m_iIndex);
    dalert( 'action_custom_store_attributes::formObj_getDuples: elem_name ' + this.m_elements[ this.m_iIndex].name);
    dalert( 'action_custom_store_attributes::formObj_getDuples: p_name ' + p_name);

    while(    (this.m_iIndex < this.m_elements.length)
           && (this.m_elements[ this.m_iIndex].name.indexOf( p_name) == 0))
    {
        p_duples.m_new_array.push( this.m_elements[ this.m_iIndex++]);
        p_duples.m_old_array.push( this.m_elements[ this.m_iIndex++]);
        dalert( 'action_custom_store_attributes::formObj_getDuples: index inc ' + this.m_iIndex);
    }
    dalert( 'There are ' 
          + p_duples.m_new_array.length 
          + ' new and ' 
          + p_duples.m_old_array.length 
          + ' old values in it.');
}


function formObj_eachElementIsUnique( p_elem_array)
{
    dalert( 'formObj_eachElementIsUnique');
    var i = 0;
    var j = 0;
    for( i = 0; i < p_elem_array.length - 1; ++i)
    {
        dalert( 'formObj_eachElementIsUnique: i: ' + i);
        for( j = i + 1; j < p_elem_array.length; j++)
        {
            dalert( 'formObj_eachElementIsUnique: j: ' + j);
            if(g_DataType == 'LIST')
            {
                if(    (p_elem_array[ i].selectedIndex != null)
                    && (p_elem_array[ j].selectedIndex != null)
                    && (p_elem_array[ i].selectedIndex != 0)
                    && (p_elem_array[ j].selectedIndex != 0)
                    && (p_elem_array[ i].selectedIndex == p_elem_array[ j].selectedIndex))
                {
                    dalert( 'formObj_eachElementIsUnique: return false(1)');
                    return false;
                }
            }
            else
            {
                if(     (p_elem_array[ i].value.length > 0)
                     && (p_elem_array[ j].value.length > 0)
                     && (p_elem_array[ i].value == p_elem_array[ j].value))
                {
                    dalert( 'formObj_eachElementIsUnique: return false(2)');
                    return false;
                }
            }
        }
    }
    dalert( 'formObj_eachElementIsUnique: return true');
    return true;
}


function formObj_getItems( p_3code)
{
    if( p_3code == null)
        p_3code = 'VAL_';
        
    dalert( 'formObj_getItems: cp1');
    this.m_bp_id = this.m_elements[ this.m_iIndex++];
    dalert( 'formObj_getItems: cp2');
    this.getDuples( this.m_values, 'V_BP_CAT_' + p_3code);
    dalert( 'formObj_getItems: cp3');
    this.getDuples( this.m_effd, 'V_BP_SCH_EFFD_' + p_3code);
    dalert( 'formObj_getItems: cp4');
    this.getDuples( this.m_chg_values, 'V_BP_SCH_CAT_' + p_3code);
    dalert( 'formObj_getItems: cp5');
    
}

    
function formObj_verifyItems( p_bCheckCurrent, p_bCheckFuture)
{
    if( p_bCheckFuture == null)
        p_bCheckFuture = true;
    if( p_bCheckCurrent == null)
        p_bCheckCurrent = true;
        
    //=========================================================================
    // Now see if there are any errors...
    //=========================================================================
    
    //=========================================================================
    // Make sure the Date is valid
    //=========================================================================
    var i = 0;
    var l_err = '';
    if(    (p_bCheckFuture)
        && (this.m_effd.m_new_array.length == 1))
    {
        l_err = CheckElemDateFuture( this.m_effd.m_new_array[ 0]
                                   , this.m_effd.m_new_array[ 0]
                                   , 'Effective Date '
                                   , false);
        if( l_err.length > 0)
            this.m_error += '    - ' + l_err + '\r\n';
    }

    dalert( 'formObj_verifyItems: p_DataType: ' + g_DataType);
    if( g_DataType == 'NUMBER')
    {
        if( p_bCheckFuture)
            for( i = 0; i < this.m_chg_values.m_new_array.length; ++i)
            {
                l_err = CheckElemInt( this.m_chg_values.m_new_array[ i]
                                    , this.m_chg_values.m_new_array[ i]
                                    , 'Future Value '
                                    , false);
                if( l_err.length > 0)
                    this.m_error += '    - ' + l_err + '\r\n';
            }

        if( p_bCheckCurrent)
            for( i = 0; i < this.m_values.m_new_array.length; ++i)
            {
                l_err = CheckElemInt( this.m_values.m_new_array[ i]
                                    , this.m_values.m_new_array[ i]
                                    , 'Value '
                                    , false);
                if( l_err.length > 0)
                    this.m_error += '    - ' + l_err + '\r\n';
            }
    }

    if(    (p_bCheckCurrent)
        && (!this.eachElementIsUnique( this.m_values.m_new_array)))
        this.m_error += '    - The Value(s) are not unique\r\n';
    if(    (p_bCheckFuture)
        && (!this.eachElementIsUnique( this.m_chg_values.m_new_array)))
        this.m_error += '    - The Future Value(s) are not unique\r\n';
    
    //=========================================================================
    // If there any future values filled out, then there need to be an
    // effective date    
    //=========================================================================
    if( p_bCheckFuture)
    {
        dalert( 'this.m_chg_values.m_new_array.length: ' + this.m_chg_values.m_new_array.length);
        for( i = 0; i < this.m_chg_values.m_new_array.length; ++i)
        {
            dalert( 'type: ' + this.m_chg_values.m_new_array[ i].type);
            dalert( 'selectedIndex: ' + this.m_chg_values.m_new_array[ i].selectedIndex);
            if( this.m_chg_values.m_new_array[ i].type == 'select-one')
            {
                if( this.m_chg_values.m_new_array[ i].selectedIndex > 0)
                    break;
            }
            else
            {
                if (this.m_chg_values.m_new_array[ i].value.length != 0)
                    break;
            }
        }
        dalert( 'formObj_getItems: cp6');
        if( i < this.m_chg_values.m_new_array.length)
        {
            //=====================================================================
            // A Scheduled value was found
            //=====================================================================
            dalert( 'formObj_getItems: cp7');
            if( this.m_effd.m_new_array[ 0].value.length == 0)
            {
                dalert( 'formObj_getItems: cp8');
                this.m_error += '    - Future Value(s) entered, so Eff. Date must be specified.\r\n';
            }
        }
        else if (    (this.m_effd.m_new_array.length == 1)
                  && (this.m_effd.m_new_array[ 0].value.length > 0))
            this.m_error += '    - If Eff. Date is present, then at future value(s) must be specified.\r\n';
    }
    
    this.m_iStoreNumber++;
}


function formObj_index()
{ return this.m_iIndex; }


function formObj( p_form, p_start_idx)
{
    this.m_iIndex            = p_start_idx;
    this.m_iStoreNumber      = 1;
    this.m_elements          = p_form.elements;
    this.m_error             = '';

    this.bp_id               = null;    
    this.m_values            = new oldNewArray();
    this.m_effd              = new oldNewArray();
    this.m_chg_values        = new oldNewArray();
    this.m_null_option       = '-null-';

    this.getDuples           = formObj_getDuples;
    this.getItems            = formObj_getItems;
    this.verifyItems         = formObj_verifyItems;
    this.index               = formObj_index;
    this.eachElementIsUnique = formObj_eachElementIsUnique;
}


//=============================================================================
// Form verification functions
//=============================================================================
function verifyForm( p_form)
{
    dalert( 'verifyForm');

    var l_Messages = new Array ();
    var l_iIndex = 0;
    var l_iRowNumber = 1;
    var l_iErrorNumber = 1;
    while( l_iIndex < p_form.elements.length - 13) // < 20)
    {
        dalert( 'verifyForm: l_iIndex: ' + l_iIndex);
        var l_formObj = new formObj( p_form, l_iIndex);
        dalert( 'verifyForm: cp2');
        l_formObj.getItems();
        l_formObj.verifyItems();
        dalert( 'verifyForm: cp3');
        if( l_formObj.m_error.length > 0)
        {
            l_Messages.push( '' 
                           + l_iErrorNumber 
                           + ') On row '
                           + l_iRowNumber 
                           + '\r\n' 
                           + l_formObj.m_error);
            l_iErrorNumber++;
        }
        dalert( 'verifyForm: cp4');
        l_iIndex = l_formObj.index();
        dalert( 'verifyForm: cp5');
        l_iRowNumber++;
        if( l_Messages.length > 3)
        {
            l_Messages.push( 'Too Many Errors.  Stopped Checking...')
            break;
        }
    }
    
    if( l_Messages.length > 0)
    {
        alert( l_Messages.join( '\r\n') + '\r\n\r\nPlease fix and re-submit');
        return false;
    }
    
    return true;
}


//=============================================================================
//=============================================================================
// Form Event Handling Functions
//=============================================================================
//=============================================================================

//=============================================================================
// function  processForm( p_form, p_apply_all)
//=============================================================================
function applyAll( p_form, p_apply_all)
{
    dalert( 'action_custom_store_attributes::apply_all');
    dalert( 'action_custom_store_attributes::p_apply_all: ' + (p_apply_all == null ? 'is null' : 'is not null'));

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

    dalert( 'action_custom_store_attributes::apply_all: CP1');
    var l_formObj = new formObj( p_form, 0);
    dalert( 'action_custom_store_attributes::apply_all: CP2');
    l_formObj.getItems( 'APP_');
    dalert( 'action_custom_store_attributes::apply_all: CP3');
    l_formObj.verifyItems( l_bApplyCurrent, l_bApplyFuture);
    dalert( 'action_custom_store_attributes::apply_all: CP4');

    if( l_formObj.m_error.length > 0)
        alert( l_formObj.m_error);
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
        p_form.action = 'action_custom_store_attributes_save.jsp?apply_all=' + ( p_apply_all == null
                                                                             ? 'all'
                                                                             : p_apply_all)
                                                                             + '&ATTRIBUTE_ID='
                                                                             + g_AttrID
                                                                             + '&PARTNER_ID='
                                                                             + g_PtnrID
                                                                             + '&STATE_ID='
                                                                             + g_StatID
                                                                             + '&SORT_BY='
                                                                             + g_SortID
                                                                             + '&STATUS='
                                                                             + g_Status
                                                                             ;
        p_form.submit();
    }
    dalert( 'action_custom_store_attributes::apply_all: CP5');
}

    
//=============================================================================
// function  processForm( p_form)
//=============================================================================
function  processForm( p_form)
{
    dalert( 'processForm');

    if( p_form.btn_pressed.value == 'back_button')
    {
        p_form.action = 'action_custom_store_attributes.jsp?back=Y';
        p_form.submit();
        return;
    }
    
    if( !verifyForm( p_form))
        return false;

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
        p_form.action = 'action_custom_store_attributes_save.jsp';
    }
    dalert( 'START_ROW: ' + p_form.START_ROW.value + ' END_BEFORE: ' + p_form.END_BEFORE.value);
        
    p_form.submit();
}
