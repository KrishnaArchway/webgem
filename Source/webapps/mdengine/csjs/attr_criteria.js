//=============================================================================
// function valuesPresent( p_elem)
//=============================================================================
function valuesPresent( p_elem)
{
    var l_form = document.attr_criteria;
    var l_null_option = "-null-";
	dalert( "valuesPresent: ENTER");
    var l_bIsText = false;
    if( l_form.CRIT_VALUE.type == 'text')
        l_bIsText = true;
	dalert( "valuesPresent: l_bIsText: " + l_bIsText);

    var l_bIsEmpty = false;
    if(    (    (l_bIsText == true)
             && (l_form.CRIT_VALUE.value == "")
           )
        || (    (l_bIsText == false)
             && (l_form.CRIT_VALUE.value == l_null_option)
           )
      )
        l_bIsEmpty = true;
	dalert( "valuesPresent: l_bIsEmpty: " + l_bIsEmpty);
        
    if(    (l_form.CATEGORY_ID.value == l_null_option)
        || (l_form.OPERATOR.value == l_null_option)
        || (l_bIsEmpty == true))
    {
	    dalert( "valuesPresent: some values empty");
        var l_iCount = 1;
        var l_str = "";
        if( l_form.CATEGORY_ID.value == l_null_option)
            l_str += "" + (l_iCount++) + ") Category must be specified\n";
        if( l_form.OPERATOR.value == l_null_option)
            l_str += "" + (l_iCount++) + ") Operator must be specified\r\n";
        if( l_bIsEmpty == true)
            l_str += "" + (l_iCount++) + ") Value must have something entered\r\n";
        
        l_str += "\r\nPlease correct and press 'Add Criteria' again.";
        
        alert( l_str);
            
	    dalert( "valuesPresent: return false");
        return false;
    }
    
    dalert( "valuesPresent: return true");
    return true;
}
