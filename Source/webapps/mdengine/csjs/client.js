//=============================================================================
// function dalert( s)
//=============================================================================
function dalert( s)
{ 
	//alert( '*' + s);
}


//=============================================================================
// function xalert( s)
//=============================================================================
function xalert( s)
{ 
	alert( '*' + s);
}


//=============================================================================
// Supporting Functions  Supporting Functions  Supporting Functions  Supporting
// Supporting Functions  Supporting Functions  Supporting Functions  Supporting
// Supporting Functions  Supporting Functions  Supporting Functions  Supporting
//=============================================================================

//=============================================================================
// getDaysInMonth( p_month, p_year)
//=============================================================================
function getDaysInMonth( p_month, p_year)
{
    switch(p_month)
    {
        case 8 : /* September */
        case 3 : /* April     */
        case 5 : /* June      */
        case 10: /* November */
            return 30;
        break;
        case 1: /* February   */
            if (p_year % 4 != 0)
                return 28;
            else if (p_year % 400 == 0)
                return 29;
            else if (p_year % 100 == 0)
                return 28;
            else
                return 29;
        break;
    }
    return 31;
}


//=============================================================================
// openReportWindow( p_htmlPage)
//=============================================================================
function openReportWindow( p_fileName)
{
    var msgWindow = window.open( p_fileName
                               , "_blank"
                               , "toolbar=no,width=700,height=500,directories=no,status=no,scrollbars=yes,resizable=yes,menubar=no");
    msgWindow.focus();
}


//=============================================================================
// openWindow( p_htmlPage)
//=============================================================================
function openWindow( p_fileName)
{
    var msgWindow = window.open( p_fileName
                               , "displayWindow"
                               , "toolbar=no,width=350,height=250,directories=no,status=no,scrollbars=yes,resizable=yes,menubar=no");
}


//=============================================================================
// opensrch( p_htmlPage)
//=============================================================================
function openSrchBase( p_fileName		  //
                     , p_form			  //
                     , p_pst_form		  //
                     , p_prefix			  //
                     , p_filter_elements  //
                     , p_maximize_window  // maximize the popup window
                     , p_parameters		  // add this number of generic parameters parm1 .. parm2 etc.
                     )
{
    dalert( 'openSrch:1');
    var l_filter_names = "";
    var l_filter_vals  = "";
    var i              = 0;
    var l_prefix = p_prefix;
    if( l_prefix.length > 0)
        l_prefix = l_prefix + '_';
    if( p_filter_elements.length > 0)
    {
        dalert( 'openSrch:2 ' + l_prefix);
        var l_filter_cols = p_filter_elements.split( "|");
        dalert( 'openSrch:3:'+ l_filter_cols.length);
        for( i = 0; i < l_filter_cols.length; ++i)
        {
            var l_pieces = l_filter_cols[ i].split( "->");
            var l_element_name = l_filter_cols[ i];
            var l_target_name  = l_filter_cols[ i];
            if( l_pieces.length == 2)
            {
                l_element_name = l_pieces[ 0];
                l_target_name  = l_pieces[ 1];
            }

            dalert( 'openSrch:4:'+ i);
            if( i != 0)
            {
                l_filter_names += "|";
                l_filter_vals  += "|";
            }
            l_filter_names += l_target_name;
            if( p_form[ (l_prefix + l_element_name)] != null)
                l_filter_vals  += p_form[ (l_prefix + l_element_name) ].value;
            else if( p_pst_form[ (l_prefix + l_element_name)] != null)
                l_filter_vals  += p_pst_form[ (l_prefix + l_element_name) ].value;
            else
            {
                alert( '** Meta Data Error: SRCH_PRES_FILTER contains a column ' 
                     + (l_prefix + l_element_name) 
                     + '\r\n'
                     + 'which cannot be found in the ELEMENT_NAME column for this form.'
                     );
                return;
            }
        }
    }
    
//  var l_parameters = '';
//  if( p_parameters > 0 )
//  {
//     	var p = '';
//      try { p = document.f2[ 'PARAM1' ]; } catch {e} {}
//      if( p.length != 0 ) p = '&PARAM1=' + p;
//  } 
    
    dalert( 'openSrch:5:'+ l_filter_names);
    dalert( 'openSrch:6:'+ l_filter_vals);
    var msgWindow = window.open(   p_fileName
                                 + '&FILTERNAMES='
                                 + escape( l_filter_names)
                                 + '&FILTERVALUES='
                                 + escape( l_filter_vals)
                               , "_blank"
                               , "toolbar=no,width=550,height=350,directories=no,status=no,scrollbars=yes,resizable=yes,menubar=no"
                               );
    if( p_maximize_window )
    {
    	msgWindow.moveTo(0,0);
    	msgWindow.resizeTo(screen.width,screen.height);
    }                               
    msgWindow.focus();
}

//=============================================================================
// opensrch( p_htmlPage)
//=============================================================================
function openSrch( p_fileName, p_form, p_pst_form, p_prefix, p_filter_elements)
{
    dalert( 'openSrch:a');
	openSrchBase( p_fileName, p_form, p_pst_form, p_prefix, p_filter_elements,false,0);
}

//=============================================================================
// opensrch( p_htmlPage)
//=============================================================================
function openSrchSpec( p_fileName, p_form, p_pst_form, p_prefix, p_filter_elements, p_maximize_window )
{
    dalert( 'openSrch:b1');
	openSrchBase( p_fileName, p_form, p_pst_form, p_prefix, p_filter_elements,p_maximize_window,0);
}

//=============================================================================
// skipField(val, next, len)
//
// Return true if string s has digits for each character in the string.
//=============================================================================
function skipField(val, next, len)
{
    //alert( 'val:' + val + ', len:' + len);
    if(    (val.length == len)
	    && (next.value == ""))
        next.focus();
}


//=============================================================================
// parseInteger( num)
//
// This function will be like parseInt but it will NOT interpret a leading zero
// as an octal number.
//=============================================================================
function parseInteger( p_str)
{
    var i = 0;
    for( i = 0; i < p_str.length; i++)
        if( p_str.charAt( i) != '0') break;

    if( i == p_str.length)
        i--;
    var l_subStr = p_str.substring( i, p_str.length);
    return parseInt( l_subStr);
}


//=============================================================================
// function isValidDate
//=============================================================================
function isValidDate( p_mm, p_dd, p_yyyy, p_text)
{
    var l_str = "";

	dalert( 'isValidDate:2: ' + p_mm + '/' + p_dd + '/' + p_yyyy);

    var l_ErrorString = "";
    var l_iMonth      = parseInteger( p_mm);
    var l_iDate       = parseInteger( p_dd);
    var l_iYear       = parseInteger( p_yyyy);
    var l_iLargestDayInMonth = 0;

    if(    (l_iMonth < 1)
        || (l_iMonth > 12))
    {
		dalert( 'isValidDate:7a' + l_iMonth);
        l_ErrorString += p_text + ' Month is out of range\r\n';
    }
    else if(    (l_iDate > (l_iLargestDayInMonth = getDaysInMonth( l_iMonth - 1, l_iYear)))
             || (l_iDate < 1))
    {
		dalert( 'isValidDate:7b' + l_iDate + ':' + l_iLargestDayInMonth);
        l_ErrorString += p_text + ' Day is out of range for month ' + l_iMonth + ', max allowed is ' + l_iLargestDayInMonth + '\r\n';
    }
    if(    (l_iYear > 99)
        && (l_iYear < 1900))
    {
		dalert( 'isValidDate:7c' + l_iYear);
        l_ErrorString += p_text + ' Year is out of range. It must be greater then 1990.\r\n';
    }

    if( l_ErrorString.length > 0)
    {
	    l_str += p_text + ' has an illegal date:\r\n\r\n' + l_ErrorString;
        return l_str;
    }

    return l_str;
}


//=============================================================================
// function isValidDateStr
//=============================================================================
function isValidDateStr( p_str, p_text)
{
	dalert( 'isValidDateStr:0');
    if( p_str == '')
        return true;

    var re = new RegExp ("^([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9][0-9][0-9])$");
	dalert( 'isValidDateStr:1');
	var result = re.exec( p_str);
    if( result != null)
    {
        dalert( 'isValidDateStr:2:passed');

        // DATE VALIDATION...
        var l_str = isValidDate( RegExp.$1, RegExp.$2, RegExp.$3, p_text);
        if( l_str.length > 0)
        {
            alert( l_str);
            return false;
        }
	    dalert( 'isValidDateStr:3');
        return true;
    }
    else
        alert( 'For ' + p_text + ', ' + p_str + ' is an invalid date format.  Try mm/dd/yyyy');

	dalert( 'isValidDateStr:4');
    return false;
}


//=============================================================================
// function checkForNonWS( p_text)
//=============================================================================
function checkForNonWS( p_text)
{
    return p_text.match( /([^\n\r\t, ])/);
    
    //var re = new RegExp ("([^\n\r\t,])");
	//var result = re.exec( p_text);
    //return result != null ? true : false;
}


//=============================================================================
// function makeDate( p_date)
//=============================================================================
function makeDate( p_date)
{
    var l_text = "** UNEXPECTED: makeDate";

	dalert( 'makeDate:1: ' + p_date);
    var re = new RegExp ("^([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9][0-9][0-9]|[0-9][0-9])$");
	dalert( 'makeDate:2');
	var result = re.exec( p_date);
	dalert( 'makeDate:2a');
    if( result != null)
    {
	    dalert( 'makeDate:3:passed');
        // DATE VALIDATION...
        var l_errStr = isValidDate( RegExp.$1, RegExp.$2, RegExp.$3, l_text);
        if( l_errStr.length > 0)
        {
            alert( 'makeDate: ' + l_errStr);
            return null;
        }

	    dalert( 'makeDate:4');
        var l_iMonth = parseInteger( RegExp.$1);
	    dalert( 'makeDate:4a:'+l_iMonth);
        var l_iDate  = parseInteger( RegExp.$2);
	    dalert( 'makeDate:4b:'+l_iDate);
        var l_iYear  = parseInteger( RegExp.$3);
	    dalert( 'makeDate:4c:'+l_iYear);

        var l_century = l_iYear - (l_iYear % 100);
	    dalert( 'makeDate:5:' + l_century);
        if(    (l_century != 1900)
            && (l_century != 2000))
        {
	        dalert( 'makeDate:6');
            alert( '** UNEXPECTED: makeDate: INVALID century: ' + l_century);
            return null;
        }

        dalert( 'makeDate:7');
        //var l_tmpDate = new Date( l_iMonth, l_iDate, l_iYear % 100);
        //var l_tmpDate = new Date( l_iYear % 100, l_iMonth, l_iDate);
        var l_tmpDate = new Date( l_iYear, l_iMonth - 1, l_iDate);
        dalert( 'makeDate:7a' + l_tmpDate);
        return l_tmpDate;
    }
    else
    {
        alert( '** UNEXPECTED: makeDate: BAD DATE: ' + p_date);
        return null;
    }

    return null;
}


//=============================================================================
// FormatNumber( num)
// AK - This function was added to format number which not consider currency.
//      It was specifically added to display points correctly on the program
//      rules page.
//=============================================================================
function FormatNumber( num)
{
   var l_str = ("" + num); 
   var l_FormattedString = "";

    while( l_str.length > 3)
    {
        if( l_FormattedString.length != 0)
            l_FormattedString = l_str.substring( l_str.length - 3, l_str.length) + "," + l_FormattedString;
        else
            l_FormattedString = l_str.substring( l_str.length - 3, l_str.length);

        l_str = l_str.substring( 0, l_str.length - 3);
    }
    
    if( l_str.length != 0)
    {
        if( l_FormattedString.length != 0)
        {
            if( l_str == "-")
                l_FormattedString = l_str + l_FormattedString;
            else
                l_FormattedString = l_str + "," + l_FormattedString;
        }
        else
            l_FormattedString = l_str;
    }
    return l_FormattedString ;
}


//=============================================================================
// function TruncateFloat( num)
//=============================================================================
function TruncateFloat( num)
{
    var l_tmpStr = ("" + num);
    var l_tmpAry = l_tmpStr.split( ".");

    if( l_tmpAry.length > 1)
        return parseInt( l_tmpAry[ 0]);

    return num;
}


//=============================================================================
// isFunctions  isFunctions  isFunctions  isFunctions  isFunctions  isFunctions
// isFunctions  isFunctions  isFunctions  isFunctions  isFunctions  isFunctions
// isFunctions  isFunctions  isFunctions  isFunctions  isFunctions  isFunctions
//=============================================================================

//=============================================================================
// function isAlphaNumeric( p_str)
//=============================================================================
function isAlphaNumeric( p_str)
{
    dalert( 'isAlphaNumeric:1');
	var re = new RegExp ("^[a-zA-Z0-9]+$");
    var result = re.exec( p_str);
    dalert( 'result: ' + result);
    if( result != null)
        dalert( 'result[ 0] ' + result[ 0]);
    if(    (result != null)
        && (result[ 0] == p_str))
        return true;

    return false;
}


//=============================================================================
// function isNumeric( p_str)
//=============================================================================
function isNumeric( p_str)
{
    dalert( 'isNumeric:1: ' + p_str);
    var re = new RegExp ("^[0-9]+$");
	//var re = new RegExp ("^-(0,1)[0-9]+$");
    var result = re.exec( p_str);
    if( result != null)
    {
        dalert( 'isNumeric:2: passed');
        return true;
    }
    
    dalert( 'isNumeric:3');
    return false;
}


//=============================================================================
// isFloat (s /* string */)
//
// Return true if string s has digits for each character in the string.
//=============================================================================
function isFloat (s)
{
    dalert( 'isFloat:1: ' + s);

    //=========================================================================
    // Cover the integer case
    //=========================================================================
    if( isNumeric( s))
        return true;
        
    //=========================================================================
    // Cover the format .DDD....
    //=========================================================================
    dalert( 'isFloat:3');
    re     = new RegExp ("^[\.]([0-9]+)$");
	result = re.exec( s);
    if( result != null)
    {
        dalert( 'isFloat:4');
        return true;
    }

    //=========================================================================
    // Cover the format ...DDD.DDD...
    //=========================================================================
    dalert( 'isFloat:5');
    re     = new RegExp ("^([0-9]+)[\.]([0-9]*)$");
	result = re.exec( s);
    if( result != null)
    {
        dalert( 'isFloat:6');
        return true;
    }

    //=========================================================================
    // It did not follow one of the top three formats.  It must not be a float
    // value.
    //=========================================================================
    dalert( 'isFloat:7');

	return false;
}


//=============================================================================
// isPercent (s /* string */)
//
// Return true if string s has digits for each character in the string.
//=============================================================================
function isPercent (s)
{
    dalert( 'isPercent:1');
    
    if( !isFloat( s))
    {
        dalert( 'isPercent:2');
        return false;
    }
            
    var l_ary = s.split( ".");
            
    if( l_ary[ 0].length > 3)
    {
        dalert( 'isPercent:3');
        return false;
    }
    else if (    (l_ary[ 0].length == 3)
              && (l_ary[ 0] != "100"))
    {
        dalert( 'isPercent:4');
        return false;
    }

    //=========================================================================
    // Now we know that the left side is at most 100
    //=========================================================================

    //=========================================================================
    // If there is no right side, then it is a valid percentage
    //=========================================================================
    if( l_ary.length == 1)
    {
        dalert( 'isPercent:5');
        return true;
    }
        
    if(    (l_ary[ 0] == "100")
        && (parseInteger( l_ary[ 1]) != 0))
    {
        dalert( 'isPercent:6');
        return false
    }
    
    dalert( 'isPercent:END');
    return true;    
}


//=============================================================================
// Element Validation  Element Validation  Element Validation  Element Validati
// Element Validation  Element Validation  Element Validation  Element Validati
// Element Validation  Element Validation  Element Validation  Element Validati
// CheckElemAlphaNumeric
// CheckElemNumberic
// CheckElemText
// CheckElemLike
// CheckElemFilledInt
// CheckElemFloat
// CheckElemDate
// CheckElemTime
// CheckElemDateTime
// CheckElemInt
// CheckElemLength
// CheckElemList
// CheckElemTextarea
// CheckElemRadio
// CheckElemPhone
//=============================================================================

//=============================================================================
// function CheckElemAlphaNumeric( p_elem, p_name, p_required)
//=============================================================================
function CheckElemAlphaNumeric( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";

	dalert( 'CheckElemAlphaNumeric:1');

    if( p_elem.value == "")
    {
	    dalert( 'CheckElemAlphaNumeric:2:' + p_required);
        if( p_required)
        {
	        dalert( 'CheckElemAlphaNumeric:3');
            //p_elem.focus();
            l_str = p_text + ' is a required field';
            return l_str;
        }
	    dalert( 'CheckElemAlphaNumeric:4');
        p_pst_elem.value = p_elem.value;
        return "";
    }
    
    dalert( 'CheckElemAlphaNumeric:5');
    if( !isAlphaNumeric( p_elem.value))
    {
        l_str = p_text + ' must contain only letters and digits';
        //p_elem.focus();
        return l_str;
    }

    dalert( 'CheckElemAlphaNumeric:6');
    p_pst_elem.value = p_elem.value;
    return "";
}


//=============================================================================
// function CheckElemNumeric( p_elem, p_name, p_required)
//=============================================================================
function CheckElemNumeric( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";
	dalert( 'CheckElemNumeric:1');
    if( p_elem.value == "")
    {
	    dalert( 'CheckElemNumeric:2:' + l_required);
        if( l_required)
        {
            //p_elem.focus();
            l_str = p_text + ' is a required field';
        }
	    dalert( 'CheckElemNumeric:4');
        p_pst_elem.value = p_elem.value;
        return "";
    }
    
    dalert( 'CheckElemNumeric:5');
    if( !isNumeric( p_elem.value))
    {
        //p_elem.focus();
        l_str = p_text + ' must contain only letters and digits';
        return l_str;
    }
    dalert( 'CheckElemNumeric:6');
    p_pst_elem.value = p_elem.value;    
    return true;
}


//=============================================================================
// function CheckElemText( p_elem, p_text)
//=============================================================================
function CheckElemText( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";

	dalert( 'CheckElemText:1');
	if(    (p_required == true)
        && (p_elem.value == ""))
	{
	    dalert( 'CheckElemText:2');
		l_str = p_text + ' is a required field';
		//p_elem.focus();
        return l_str;
	}

	dalert( 'CheckElemText:3');
    p_pst_elem.value = p_elem.value;
	return l_str;
}


//=============================================================================
// function CheckTextSplit( p_elem_ary, p_pst_elem, p_text, p_required)
//
// This will be an all or nothing check.
//=============================================================================
function CheckTextSplit( p_elem_ary, p_pst_elem, p_text, p_required)
{
    var i;

    if( p_required == true)
    {
        for( i = 0; i < p_elem_ary.length; ++i)
            if( p_elem_ary[ i].value.length != p_elem_ary[ i].size)
                return p_text + ' must have every section filled out, it is required';
    }
    else
    {
        var l_bIsNull = true;
        for( i = 0; i < p_elem_ary.length; ++i)
            if( p_elem_ary[ i].value.length != 0)
                l_bIsNull = false;

        if( l_bIsNull == false)
        {
            for( i = 0; i < p_elem_ary.length; ++i)
                if( p_elem_ary[ i].value.length != p_elem_ary[ i].size)
                    return p_text + ' must have every section filled out, or have all empty';
        }
    }

	dalert( 'CheckElemText:3');
    var l_join = new Array ();
    for( i = 0; i < p_elem_ary.length; ++i)
        l_join.push( p_elem_ary[ i].value);

    p_pst_elem.value = l_join.join( '');

	return "";
}

//=============================================================================
// function CheckCostCntr( p_elem_ary, p_pst_elem, p_text, p_required)
//
// This will be an all or nothing check.
//=============================================================================
function CheckCostCntr( p_elem_ary, p_pst_elem, p_text, p_required)
{
    var i;

    if( p_required == true)
    {
        for( i = 0; i < p_elem_ary.length; ++i)
            if( p_elem_ary[ i].value.length != p_elem_ary[ i].size)
                return p_text + ' must be 26 digits long, it is required';
    }
    else
    {
        var l_bIsNull = true;
        for( i = 0; i < p_elem_ary.length; ++i)
            if( p_elem_ary[ i].value.length != 0)
                l_bIsNull = false;

        if( l_bIsNull == false)
        {
            for( i = 0; i < p_elem_ary.length; ++i)
                if( p_elem_ary[ i].value.length != p_elem_ary[ i].size)
                    return p_text + ' must be 26 digits long, or be blank';
        }
    }

	dalert( 'CheckElemText:3');
    var l_join = new Array ();
    for( i = 0; i < p_elem_ary.length; ++i)
        l_join.push( p_elem_ary[ i].value);

    p_pst_elem.value = l_join.join( '');

	return "";
}

//=============================================================================
// This is also for the wds_text_split widget.
//=============================================================================
function textSplitOnFocus( p_this, p_next)
{
    if( p_this.value.length == p_this.size)
        //p_this.select(); 
        value = '';
    if(    (p_next != null)
        && (p_next.value.length == p_next.size)
      )
        p_next.value = '';
}

function textSplitOnKeyUp( p_this, p_next)
{
    if(    (p_next              != null)
        && (p_this.value.length == p_this.size)
      )
    {
        dalert( 'textSplitChange: ' + p_this.name);
        p_next.focus();
        p_next.select();
    }
}


//=============================================================================
// function CheckElemUCText( p_elem, p_text)
//=============================================================================
function CheckElemUCText( p_elem, p_pst_elem, p_text, p_required)
{
	dalert( 'CheckElemUCText:1');
    var l_str = CheckElemText( p_elem, p_pst_elem, p_text, p_required);
    if( l_str.length == 0)
    {
    	dalert( 'CheckElemUCText:2');
        p_elem.value     = p_pst_elem.value.toUpperCase();
        p_pst_elem.value = p_pst_elem.value.toUpperCase();
    }
    dalert( 'CheckElemUCText:3');
	return l_str;
}


//=============================================================================
// function CheckElemLCText( p_elem, p_text)
//=============================================================================
function CheckElemLCText( p_elem, p_pst_elem, p_text, p_required)
{
	dalert( 'CheckElemLCText:1');
    var l_str = CheckElemText( p_elem, p_pst_elem, p_text, p_required);
    if( l_str.length == 0)
    {
    	dalert( 'CheckElemLCText:2');
        p_elem.value     = p_pst_elem.value.toLowerCase();
        p_pst_elem.value = p_pst_elem.value.toLowerCase();
    }
    dalert( 'CheckElemLCText:3');
	return l_str;
}


//=============================================================================
// function CheckElemLike( p_elem, p_elem_vis, p_elem_radio, p_text, p_required)
//=============================================================================
function CheckElemLike( p_elem, p_pst_elem, p_elem_radio, p_text, p_required)
{
    var l_str = "";
    dalert( 'CheckElemLike:1');
    if( p_elem.value == "")
    {       
        if( p_required)
        {
            l_str = p_text + " is a required field";
            //p_elem.focus();
        }
        p_pst_elem.value = '';
        return l_str;
    }
    
    dalert( 'CheckElemLike:2');
    dalert( 'CheckElemLike:2a: ' + p_elem_radio[ 0].checked);
    dalert( 'CheckElemLike:2b: ' + p_elem_radio[ 1].checked);
    dalert( 'CheckElemLike:2c: ' + p_elem_radio[ 2].checked);
    dalert( 'CheckElemLike:2d: ' + p_elem_radio[ 3].checked);
    if( p_elem_radio[ 0].checked)
    {
        // Starts With
        dalert( 'CheckElemLike:3');
        p_pst_elem.value = p_elem.value + '%';
    }
    else if( p_elem_radio[ 1].checked)
    {
        // Ends With
        dalert( 'CheckElemLike:4');
        p_pst_elem.value = '%' + p_elem.value;
    }
    else if( p_elem_radio[ 2].checked)
    {
        // Contains
        dalert( 'CheckElemLike:3');
        p_pst_elem.value = '%' + p_elem.value + '%';
    }
    else // Assume 'Exactly' must be checked...
    {
        // Exactly As
        dalert( 'CheckElemLike:3');
        p_pst_elem.value = p_elem.value;
    }
    
    dalert( 'CheckElemLike:4');
	return "";
}


//=============================================================================
// function CheckElemUContainsLike( p_elem, p_elem_vis, p_text, p_required)
//=============================================================================
function CheckElemUContainsLike( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";
    dalert( 'CheckElemUContainsLike:1');
    if( p_elem.value == "")
    {       
        if( p_required)
        {
            l_str = p_text + " is a required field";
            //p_elem.focus();
        }
        p_pst_elem.value = ''; // to clear out post form
        return l_str;
    }
    
    dalert( 'CheckElemUContainsLike:2');
    // Contains
    p_pst_elem.value = '%' + p_elem.value + '%';
    p_pst_elem.value = p_pst_elem.value.toUpperCase();
    
    dalert( 'CheckElemUContainsLike:3');
	return "";
}

//=============================================================================
// function CheckElemCheckbox( p_elem, p_elem_vis, p_elem_radio, p_text, p_required)
//=============================================================================
function CheckElemCheckbox( p_elem, p_hidden_elem)
{
    dalert( 'CheckElemCheckbox:1');
    if( p_elem.checked)
    {
        dalert( 'CheckElemCheckbox:2');
        p_hidden_elem.value = "Y";
    }
    else
    {
        dalert( 'CheckElemCheckbox:3');
        p_hidden_elem.value = "N";
    }
    dalert( 'CheckElemCheckbox:4');
	return true;
}


//=============================================================================
// function CheckElemFilledInt( p_elem, p_text, p_size, p_required)
//=============================================================================
function CheckElemFilledInt( p_elem, p_text, p_size, p_required)
{
	dalert( 'CheckElemFilledInt:1');

    if(    (p_elem.value == "")
        && (p_required == false))
    {
	    dalert( 'CheckElemFilledInt:2');
        return true;
    }

	dalert( 'CheckElemFilledInt:3');
    if( !CheckElemNumeric( p_elem, p_text, p_required))
    {
	    dalert( 'CheckElemFilledInt:4');
        return false;
    }

	dalert( 'CheckElemFilledInt:5');
	if( p_elem.value.length != p_size)
	{
		alert( p_text + ' need ' + p_size + ' digits entered to be valid.');
		//p_elem.focus();
		dalert( 'CheckElemFilledInt:6');
		return false;
	}

	dalert( 'CheckElemFilledInt:7');
	return true;
}


//=============================================================================
// function CheckElemPercent( p_elem, p_pst_elem, p_text, p_required)
//=============================================================================
function CheckElemPercent( p_elem, p_pst_elem, p_text, p_required)
{
	dalert( 'CheckElemPercent:1');
    var l_str = CheckElemFloat( p_elem, p_pst_elem, p_text, p_required);
	dalert( 'CheckElemPercent:2');
    if( l_str.length != 0)
    {
	    dalert( 'CheckElemPercent:3');
        return l_str;
    }
    
	dalert( 'CheckElemPercent:4');
    // Here, we know it is at lease a float.
    if( p_elem.value.length > 0)
    {
	    dalert( 'CheckElemPercent:5');
        if( parseFloat( p_pst_elem.value) < 0)
            return p_text + " cannot be less then zero 0.00";
	    dalert( 'CheckElemPercent:6');
        if( parseFloat( p_pst_elem.value) >= 100)
            return p_text + " must be less then 100.00";
	    dalert( 'CheckElemPercent:7');
        
        // This does not work.  There seems to be some rounding issues...
        //var l_num = parseFloat( p_pst_elem.value) / 100;

        // Lets handle the case with no decimal
        var re = new RegExp ("^([0-9]*)$");
	    var result = re.exec( p_pst_elem.value);
	    dalert( 'CheckElemPercent:7a');
        if( result != null)
        {
	        dalert( 'CheckElemPercent:7b');
	        dalert( 'CheckElemPercent:7b1' + RegExp.$1);
            if( RegExp.$1.length == 1)
                p_pst_elem.value = "0.0" + RegExp.$1;
            else if( RegExp.$1.length == 2)
                p_pst_elem.value = "0." + RegExp.$1;
            else
                return p_text + " has unexpected error 1";
	        dalert( 'CheckElemPercent:7b2: ' + p_pst_elem.value);
            return "";
        }

        // Lets handle the case with a decimal
        re = new RegExp ("^([0-9]*)[\.]([0-9]*)$");
	    result = re.exec( p_pst_elem.value);
	    dalert( 'CheckElemPercent:7c');
        if( result != null)
        {
	        dalert( 'CheckElemPercent:7d1: ' + RegExp.$1);
	        dalert( 'CheckElemPercent:7d2: ' + RegExp.$2);
            if( RegExp.$1.length == 0)
                p_pst_elem.value = "0.00" + RegExp.$2;
            else if( RegExp.$1.length == 1)
                p_pst_elem.value = "0.0" + RegExp.$1 + RegExp.$2;
            else if( RegExp.$1.length == 2)
                p_pst_elem.value = "0." + RegExp.$1 + RegExp.$2;
            else
                return p_text + " has unexpected error 1";
	        dalert( 'CheckElemPercent:7d3: ' + p_pst_elem.value);
            return "";
        }
        
	    dalert( 'CheckElemPercent:8');
        p_pst_elem.value = "" + l_num;
	    dalert( 'CheckElemPercent:9');
    }

    dalert( 'CheckElemPercent:10');
    return "";        
}


//=============================================================================
// function CheckElemFloat( p_elem, p_pst_elem, p_text, p_required)
//=============================================================================
function CheckElemFloat( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";
    
	dalert( 'CheckElemFloat:1');

    if( p_elem.value == "")
    {
    	dalert( 'CheckElemFloat:2');
        if (p_required)
        {
            return p_text + ' is a required field';
            //p_elem.focus();
            return l_str;
        }
        else
        {
            p_pst_elem.value = p_elem.value;
            return "";
        }
    }

	dalert( 'CheckElemFloat:3');
	if( !isFloat( p_elem.value))
	{
		l_str = p_text + ' is not a valid decimal number.';
		dalert( 'CheckElemFloat:3a');
	}
	dalert( 'CheckElemFloat:4');
    p_pst_elem.value = p_elem.value;
	return l_str;
}


//=============================================================================
// function CheckElemFMoney( p_elem, p_text, p_required, p_size)
//=============================================================================
function CheckElemMoney( p_elem, p_pst_elem, p_text, p_required)
{
    // See if it is even a valid float value...
    var l_str = CheckElemFloat( p_elem, p_pst_elem, p_text, p_required);
	dalert( 'CheckElemMoney:1');
    if( l_str.length != 0)
    {
	    dalert( 'CheckElemMoney:2');
        return l_str;
    }
	
    //=========================================================================
    // If we always want to:
    //
    // 1) Output a consistent format
    // 2) Reject any input with more then two decimal places
    //    (Maybe using a float should be considered if not enforcting
    //    two decimal places.)
    //=========================================================================
    dalert( 'CheckElemMoney:5');
    if( p_elem.value == '')
    {
        dalert( 'CheckElemMoney:5a');
        p_pst_elem.value = p_elem.value;
    }
    else
    {
        dalert( 'CheckElemMoney:5b:' + p_elem.value);
        var l_parts = p_elem.value.split( ".");
		dalert( 'CheckElemMoney:6');
        if( l_parts.length == 1)
        {
		    dalert( 'CheckElemMoney:6a');
            p_pst_elem.value = l_parts[ 0] + ".00";
        }
        else if ((l_parts.length == 2) && (l_parts[ 1].length == 0))
        {
		    dalert( 'CheckElemMoney:6b');
            p_pst_elem.value = l_parts[ 0] + ".00";
        }
        else if ((l_parts.length == 2) && (l_parts[ 1].length == 1))
        {
		    dalert( 'CheckElemMoney:6c');
            p_pst_elem.value = l_parts[ 0] + "." + l_parts[ 1] + "0";
        }
        else if ((l_parts.length == 2) && (l_parts[ 1].length == 2))
        {
		    dalert( 'CheckElemMoney:6d');
            p_pst_elem.value = p_elem.value;
        }
        else
        {
            dalert( 'CheckElemMoney:6e');
            //p_elem.focus();
            return p_text + " can only have two digits after the decimal point"
                          + "\r\n"
                          + "A number with an options cents after a decimal point.  Examples:\r\n"
                          + "\r\n"
                          + "1.12\r\n"
                          + "100\r\n"
                          + "100098789.34\r\n\r\n"
                          ;
        }
    }
    return "";
}


//=============================================================================
// function CheckElemDate( p_elem, p_pst_elem, p_text, p_required)
//=============================================================================
function CheckElemDate( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";

	dalert( 'CheckElemDate:0');
	if( p_required == null)
		p_required = false;
	dalert( 'CheckElemDate:1');

	if( p_elem.value.length == 0)
    {
	    dalert( 'CheckElemDate:2');
        if( p_required)
    	{
    		dalert( 'CheckElemDate:3');
    		l_str += p_text + ' must have a date entered';
    		//p_elem.focus();
            return l_str;
    	}
        else
        {
    		dalert( 'CheckElemDate:4');
            p_pst_elem.value = p_elem.value;
            return l_str;
        }
    }
	dalert( 'CheckElemDate:5');

    var re = new RegExp ("^([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9][0-9][0-9])$");
	dalert( 'CheckElemDate:6');
	var result = re.exec( p_elem.value);
    if( result != null)
    {
        dalert( 'CheckElemDate:7:passed');

        // DATE VALIDATION...
        l_str += isValidDate( RegExp.$1, RegExp.$2, RegExp.$3, p_text);
        if( l_str.length > 0)
            return l_str;

        var l_date = RegExp.$1 + "/" + RegExp.$2 + "/" + RegExp.$3;
        p_elem.value = l_date;
    }
    else
    {
        l_str += p_text + ' is not a legal date format: try mm/dd/yyyy'
        //l_str += p_text + ' is not a legal date format:\r\n'
        //      + '\r\n'
        //      + 'Date Input Formats are month/day/year:\r\n'
        //      + '\r\n'
        //      + '10/12/2002\r\n'
        //      + '01-01-1986\r\n'
        //      + '1.1.1986\r\n'
        //      ;
        p_elem.select();
        //p_elem.focus();
        return l_str;
    }

    dalert( 'CheckElemDate:9:');
    p_pst_elem.value = p_elem.value;
	return l_str;
}


//=============================================================================
// function CheckElemDateMMYYYY( p_elem, p_pst_elem, p_text, p_required)
//=============================================================================
function CheckElemDateMMYYYY( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";

	dalert( 'CheckElemDateMMYYYY:0');
	if( p_required == null)
		p_required = false;
	dalert( 'CheckElemDateMMYYYY:1');

	if( p_elem.value.length == 0)
    {
	    dalert( 'CheckElemDateMMYYYY:2');
        if( p_required)
    	{
    		dalert( 'CheckElemDateMMYYYY:3');
    		l_str += p_text + ' must have a date entered';
    		//p_elem.focus();
            return l_str;
    	}
        else
        {
    		dalert( 'CheckElemDateMMYYYY:4');
            p_pst_elem.value = p_elem.value;
            return l_str;
        }
    }
	dalert( 'CheckElemDateMMYYYY:5');

    var re = new RegExp ("^([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9][0-9][0-9])$");
	dalert( 'CheckElemDateMMYYYY:6');
	var result = re.exec( p_elem.value);
    if( result != null)
    {
        dalert( 'CheckElemDateMMYYYY:7:passed');

        // DATE VALIDATION...
        l_str += isValidDate( RegExp.$1, '1', RegExp.$2, p_text);
        if( l_str.length > 0)
            return p_text + ' is not a valid month or year.';

        var l_date = RegExp.$1 + "/" + RegExp.$2;
        p_elem.value = l_date;
    }
    else
    {
        l_str += p_text + ' is not a legal date format\r\n'
              + '\r\n'
              + 'Date Input Formats are MM/YYYY:\r\n'
              + '\r\n'
              + '10/2002\r\n'
              + '01-1986\r\n'
              + '1.1986\r\n'
              ;
        p_elem.select();
        //p_elem.focus();
        return l_str;
    }

    dalert( 'CheckElemDateMMYYYY:9:');
    p_pst_elem.value = p_elem.value;
	return l_str;
}


//=============================================================================
// function CheckElemTime( p_elem, p_text, p_required, p_focus_field)
//=============================================================================
function CheckElemTime( p_elem, p_pst_elem, p_text, p_required)
{
	dalert( 'CheckElemTime:0');
	if( p_required == null)
		p_required = false;
	dalert( 'CheckElemTime:1');

	if( p_elem.value.length == 0)
    {
	    dalert( 'CheckElemTime:2');
        if( p_required)
    	{
    		dalert( 'CheckElemTime:3');
    		alert( p_text + ' must have a Time entered');
    		//p_elem.focus();
    		return false;
    	}
        else
        {
    		dalert( 'CheckElemTime:4');
            return true;
        }
    }
	dalert( 'CheckElemTime:5');

    var re = new RegExp ("^([0-9][0-9]|[0-9])[:]([0-9][0-9]|[0-9])[:]([0-9][0-9]|[0-9])$");
	dalert( 'CheckElemTime:6');
	var result = re.exec( p_elem.value);
    if( result != null)
    {
        dalert( 'CheckElemTime:7:passed');

    	var l_tmpAry = p_elem.value.split( ":");
		var l_hour   = parseInteger( l_tmpAry[ 0]);
		var l_min    = parseInteger( l_tmpAry[ 1]);
		var l_sec    = parseInteger( l_tmpAry[ 2]);

		if( l_hour > 23)
		{
			alert( p_text + ' must have an hour from 0 - 23');
			return false;
		}
		if( l_min > 59)
		{
			alert( p_text + ' must have a minute from 0 - 59');
			return false;
		}
		if( l_sec > 59)
		{
			alert( p_text + ' must have a second from 0 - 59');
			return false;
		}

        var l_Time = ((l_hour < 10) ? "0" : "") + l_hour
		           + ":"
		           + ((l_min  < 10) ? "0" : "") + l_min
		           + ":"
		           + ((l_sec  < 10) ? "0" : "") + l_sec
				   ;
        p_elem.value = l_Time;
    }
    else
    {
        alert( p_text + ' is not a legal time format\r\n'
             + '\r\n'
             + 'Time Input Formats are HH:MI:SS\r\n'
             + 'HH range from 00 - 23 (military time)\r\n'
             + 'MI range from 00 - 59\r\n'
             + '\r\n'
             + '10:22:00\r\n'
             + '1:1:1\r\n'
             + '23:59:59\r\n'
             );
        p_elem.select();
        //p_elem.focus();
        return false;
    }

    p_pst_elem.value = p_elem.value;
    dalert( 'CheckElemTime:9:');
	return true;
}


//=============================================================================
// function CheckElemDateTime( p_elem, p_text, p_required, p_focus_field)
//=============================================================================
function CheckElemDateTime( p_elem, p_pst_elem, p_text, p_required)
{
	//alert( 'CheckElemDateTime:: NOT IMPLEMENTED YET');

    var l_str = "";
    
	dalert( 'CheckElemDateTime:0');
	if( p_required == null)
		p_required = false;
	dalert( 'CheckElemDateTime:1');
    
	if( p_elem.value.length == 0)
    {
	    dalert( 'CheckElemDateTime:2');
        if( p_required)
    	{
    		dalert( 'CheckElemDateTime:3');
    		l_str += p_text + ' must have a date entered';
    		//p_elem.focus();
            return l_str;
    	}
        else
        {
    		dalert( 'CheckElemDateTime:4');
            p_pst_elem.value = p_elem.value;
            return l_str;
        }
    }
	dalert( 'CheckElemDateTime:5');
    
    var re = new RegExp ("^([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9]|[0-9])[-/\. ]([0-9][0-9][0-9][0-9]|[0-9][0-9]) ([0-9][0-9]|[0-9]):([0-9][0-9]|[0-9])$");
	dalert( 'CheckElemDateTime:6');
	var result = re.exec( p_elem.value);
    if( result != null)
    {
        var l_re1 = RegExp.$1;
        var l_re2 = RegExp.$2;
        var l_re3 = RegExp.$3;
        var l_re4 = RegExp.$4;
        var l_re5 = RegExp.$5;
        
        //alert( 's1 ------------------------\r\n'
        //     + 're1: ' + RegExp.$1 + ' -> ' + l_re1 + '\r\n'
        //     + 're2: ' + RegExp.$2 + ' -> ' + l_re2 + '\r\n'
        //     + 're3: ' + RegExp.$3 + ' -> ' + l_re3 + '\r\n'
        //     + 're4: ' + RegExp.$4 + ' -> ' + l_re4 + '\r\n'
        //     + 're5: ' + RegExp.$5 + ' -> ' + l_re5 + '\r\n'
        //     );

        dalert( 'CheckElemDateTime:7:passed');
    
        // DATE VALIDATION...
        l_str += isValidDate( l_re1, l_re2, l_re3, p_text);
        if( l_str.length > 0)
        {
            p_elem.select();
            //p_elem.focus();
            return l_str;
        }

        //alert( 's2 ------------------------\r\n'
        //     + 're1: ' + RegExp.$1 + ' -> ' + l_re1 + '\r\n'
        //     + 're2: ' + RegExp.$2 + ' -> ' + l_re2 + '\r\n'
        //     + 're3: ' + RegExp.$3 + ' -> ' + l_re3 + '\r\n'
        //     + 're4: ' + RegExp.$4 + ' -> ' + l_re4 + '\r\n'
        //     + 're5: ' + RegExp.$5 + ' -> ' + l_re5 + '\r\n'
        //     );

        if(    (l_re4 == null)
            || (l_re4 == "")
            || (!isNumeric( l_re4))
            || (parseInt( l_re4) < 0)
            || (parseInt( l_re4) >= 24))
        {
            l_str += p_text + ' is not a legal date format.  The hour is invalid...\r\n'
                  + '\r\n'
                  + 'Date Input Formats are MM/DD/YYYY HH:MI\r\n'
                  + 'HH range from 00 - 23 (military time)\r\n'
                  + 'MI range from 00 - 59\r\n'
                  + 'e.g.:\r\n'
                  + '10/12/2002 10:22\r\n'
                  + '1/1/99 8:0\r\n'
                  + '01-01-86 23:59\r\n'
                  + '1.1.1986 00:00\r\n'
                  ;
            p_elem.select();
            //p_elem.focus();
            return l_str;
        }

        //alert( 's3 ------------------------\r\n'
        //     + 're1: ' + RegExp.$1 + ' -> ' + l_re1 + '\r\n'
        //     + 're2: ' + RegExp.$2 + ' -> ' + l_re2 + '\r\n'
        //     + 're3: ' + RegExp.$3 + ' -> ' + l_re3 + '\r\n'
        //     + 're4: ' + RegExp.$4 + ' -> ' + l_re4 + '\r\n'
        //     + 're5: ' + RegExp.$5 + ' -> ' + l_re5 + '\r\n'
        //     );

        if(    (l_re5 == null)
            || (l_re5 == "")
            || (!isNumeric( l_re5))
            || (parseInt( l_re5) < 0)
            || (parseInt( l_re5) >= 60))
        {
            l_str += p_text + ' is not a legal date format.  The minutes "' + l_re5 + ' is invalid...\r\n'
                  + '\r\n'
                  + 'Date Input Formats are MM/DD/YYYY HH:MI\r\n'
                  + 'HH range from 00 - 23 (military time)\r\n'
                  + 'MI range from 00 - 59\r\n'
                  + 'e.g.:\r\n'
                  + '10/12/2002 10:22\r\n'
                  + '1/1/99 8:0\r\n'
                  + '01-01-86 23:59\r\n'
                  + '1.1.1986 00:00\r\n'
                  ;
            p_elem.select();
            //p_elem.focus();
            return l_str;
        }
        var l_date = l_re1 
                   + "/" 
                   + l_re2 
                   + "/" 
                   + l_re3 
                   + " " 
                   + l_re4 + ":" 
                   + l_re5
                   ;
        p_elem.value = l_date;
    }
    else
    {
        dalert( 'CheckElemDateTime:6x:');
        l_str += p_text + ' is not a legal date format\r\n'
              + '\r\n'
              + 'Date Input Formats are MM/DD/YYYY HH:MI\r\n'
              + 'HH range from 00 - 23 (military time)\r\n'
              + 'MI range from 00 - 59\r\n'
              + 'e.g.:\r\n'
              + '10/12/2002 10:22\r\n'
              + '1/1/99 8:0\r\n'
              + '01-01-86 23:59\r\n'
              + '1.1.1986 00:00\r\n'
              ;
        p_elem.select();
        //p_elem.focus();
        return l_str;
    }
    
    dalert( 'CheckElemDateTime:9:');
    p_pst_elem.value = p_elem.value;
	return l_str;

    //return "";
}


//=============================================================================
// function CheckElemInt( p_elem, p_text, p_required)
//=============================================================================
function CheckElemInt( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";
	dalert( 'CheckElemInt:1');

    if( p_elem.value == "")
    {
	    dalert( 'CheckElemInt:2');
        if( p_required == true)
        {
    	    dalert( 'CheckElemInt:3');
    	    l_str += p_text + ' must have a number entered';
    		//p_elem.focus();
    		p_pst_elem.value = p_elem.value;
            return l_str;
        }
        else
        {
    	    dalert( 'CheckElemInt:4');
            p_pst_elem.value = p_elem.value;
            return "";
        }
    }
    
	dalert( 'CheckElemInt:5');
    if( !isNumeric( p_elem.value))
    {
	    dalert( 'CheckElemInt:6');
   		l_str += p_text + ' is not an integer value';
   		//p_elem.focus();
   		p_pst_elem.value = p_elem.value;
         return l_str;
    }

    dalert( 'CheckElemInt:7');
    p_pst_elem.value = p_elem.value;
	dalert( 'CheckElemInt:5: ' + p_pst_elem.value);
	return "";
}


//=============================================================================
// function checkElementLargerThan(element, text, largerThanValue)
//=============================================================================
function checkElementLargerThan(element, text, largerThanValue) {
	var value = element.value;
	
	if(element.value) { 
		if(!isNumeric(element.value)) {
	   		alert(text + ' is not an integer value');
			element.value = ""; 
			return;
	    }
	    
	    curValue = parseInt(value, 10);
	    if(curValue <= largerThanValue) {
	    	alert(text + ' must be larger than ' + largerThanValue + '.');
	    	element.value = "";
	    	return;
	    }
    }
}

//=============================================================================
// function CheckElemLength( p_elem, p_text, p_len)
//=============================================================================
function CheckElemLength( p_elem, p_text, p_len)
{
    dalert( 'CheckElemLength:1');
    if( p_elem.value.length != p_len)
    {
        dalert( 'CheckElemLength:2');
        alert( p_text + ' must be of length ' + p_len);
        p_elem.value = "";
        //p_elem.focus();
        return false;
    }
    dalert( 'CheckElemLength:3');

    return true;
}


//=============================================================================
// function CheckElemList( p_elem, p_text, p_not_picked)
//=============================================================================
function CheckElemList( p_elem, p_text, p_not_picked)
{
	dalert( 'CheckElemList:1');

    if( p_not_picked == null)
        p_not_picked = '0';

	if( p_elem.value == p_not_picked)
	{
		alert( p_text + ' is a required field');
		//p_elem.focus();
		return false;
	}

	dalert( 'CheckElemList:2');
	return true;
}


//=============================================================================
// function CheckElemTextarea( p_elem, p_text, p_size, p_required)
//=============================================================================
function CheckElemTextarea( p_elem, p_text, p_size, p_required)
{
	dalert( 'CheckElemTextarea:1');

    if( p_required == null)
        p_required = false;

    if(    (p_required)
        && (p_elem.value.length == 0))
    {
		alert( p_text + ' is a required field');
		//p_elem.focus();
		return false;
    }

	if( p_elem.value.length > p_size)
	{
		alert( p_text + ' has to many characters.\r\nThe maximum size allowed is ' + p_size);
		//p_elem.focus();
		return false;
	}

	dalert( 'CheckElemTextarea:2');
	return true;
}


//=============================================================================
// function CheckElemRadio( p_elem, p_pst_elem, p_text, p_required)
//
// Null is detected by an entry that is passed into this function by the last 
// argument.
//=============================================================================
function CheckElemRadio( p_elem, p_pst_elem, p_text, p_required, p_null_option)
{
    var l_iChecked = -1;
    var l_val      = "";

    dalert( 'CheckElemRadio:1');
    
   	for( var i = 0; i < p_elem.length; i++)
   	{
   	    if( p_elem[ i].checked)
   	    {
            dalert( 'CheckElemRadio:2:' + i);
            l_iChecked = i;
            l_val = p_elem[ i].value;
            dalert( 'CheckElemRadio:2a:' + l_val);
   	    }
   	}
    
    dalert( 'CheckElemRadio:3');
    if(    (p_required)
        && (l_iChecked == -1))
    {
        dalert( 'CheckElemRadio:3a');
        return p_text + ' is a required field so you must select an option';
    }
    
    if( l_iChecked == -1)
    {
        dalert( 'CheckElemRadio:4a');
        p_pst_elem.value = "";
    }
    else
    {
        dalert( 'CheckElemRadio:4b');
        p_pst_elem.value = l_val;
    }
    
    return "";
}



//=============================================================================
// function CheckElemPhone( p_elem, p_text, p_required)
//=============================================================================
function CheckElemPhone( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";

	dalert( 'CheckElemPhone:0');
	if( p_required == null)
		p_required = false;
	dalert( 'CheckElemPhone:1:' + p_elem.value + ':');
	p_elem.value = trim( p_elem.value);
	dalert( 'CheckElemPhone:1a:' + p_elem.value + ':');
	if( p_elem.value.length == 0)
    {
	    dalert( 'CheckElemPhone:2');
        if( p_required)
    	{
    		dalert( 'CheckElemPhone:3');
    		l_str += p_text + ' is a required field';
    	}
        else
        {
    		dalert( 'CheckElemPhone:4');
        }
    	return l_str;
    }
	dalert( 'CheckElemPhone:5');

    var re = new RegExp ("^[\(]?([0-9][0-9][0-9])[\)\. -]*([0-9][0-9][0-9])[-\. ]*([0-9][0-9][0-9][0-9])$");
	dalert( 'CheckElemPhone:6');
	var result = re.exec( p_elem.value);
    if( result != null)
    {
        dalert( 'CheckElemPhone:7:passed');
        var l_phone = RegExp.$1 + RegExp.$2 + RegExp.$3;
        p_pst_elem.value = l_phone;
    }
    else
    {
        l_str += p_text + ' must have 10 digits\r\n'
             + '\r\n'
             + 'Phone Input Formats:\r\n'
             + '\r\n'
             + '(987) 654-3210\r\n'
             + '987-654-3210\r\n'
             + '987.654.3210\r\n'
             + '9876543210\r\n'
             ;
        return l_str;
    }

    dalert( 'CheckElemPhone:9:');
	return l_str;
}


//=============================================================================
// function CheckElemZip( p_zip_elem, p_pst_zip_elem, p_text, p_required)
//=============================================================================
function CheckElemZip( p_zip_elem, p_pst_zip_elem, p_text, p_required)
{
    var l_str = "";

	dalert( 'CheckElemZip:0');
	if( p_required == null)
		p_required = false;
	dalert( 'CheckElemZip:1:' + p_zip_elem.value + ':');
	p_zip_elem.value = trim( p_zip_elem.value);
	dalert( 'CheckElemZip:1a:' + p_zip_elem.value + ':');
	if( p_zip_elem.value.length == 0)
    {
	    dalert( 'CheckElemZip:2');
        if( p_required)
    	{
    		dalert( 'CheckElemZip:3');
    		l_str += p_text + ' is a required field';
    	}
        else
        {
            p_pst_zip_elem.value = '';
    		dalert( 'CheckElemZip:4');
        }
    	return l_str;
    }
	dalert( 'CheckElemZip:5');

    var l_error = p_text + ' be either DDDDD or DDDDD-DDDD (D is Digit)\r\nYou Entered "' + p_zip_elem.value + '"';
    var re;
    if( p_zip_elem.value.length == 5)
    {
	    dalert( 'CheckElemZip:5a');
        re = new RegExp ("^([0-9][0-9][0-9][0-9][0-9])$");
    }
    else if( p_zip_elem.value.length == 10)
    {
	    dalert( 'CheckElemZip:5a');
        re = new RegExp ("^([0-9][0-9][0-9][0-9][0-9]-[0-9][0-9][0-9][0-9])$");
    }
    else
    {
	    dalert( 'CheckElemZip:5c');
        return l_error;
    }

    dalert( 'CheckElemZip:6b');
    var result = re.exec( p_zip_elem.value);
    dalert( 'CheckElemZip:6c');
    var l_Zip = "";
    if( result != null)
    {
        dalert( 'CheckElemZip:6d');
        if( RegExp.$1.length == p_zip_elem.value.length)
        {
            l_Zip = RegExp.$1;
            p_pst_zip_elem.value = l_Zip;
            dalert( 'CheckElemZip:6e:' + l_Zip);
        }
        else
            l_str = l_error;
    }
    else
        l_str = l_error;

    dalert( 'CheckElemZip:9:');
	return l_str;
}


//=============================================================================
// function dateCompare( p_date1, p_date2)
//
// This function assumes that the dates are arlready valid date strings: MM/DD/YYYY
//
// Return Value:
//
// -1 : p_date1 is less then p_date2
// 0  : p_date1 equals p_date2
// 1  : p_date1 is greater then p_date2
//=============================================================================
function dateCompare( p_date1, p_date2)
{
    dalert( 'dateCompare:1');
    var l_date1 = makeDate( p_date1);
    dalert( 'dateCompare:2');
    var l_date2 = makeDate( p_date2);

    dalert( 'dateCompare:3:'+ l_date1 + ":" + l_date2 + " result: " + (l_date1 < l_date2));
    if( l_date1 < l_date2)
        return -1;

    dalert( 'dateCompare:4:'+ l_date1 + ":" + l_date2 + " result: " + (l_date2 < l_date1));
    if( l_date2 < l_date1)
        return 1;

    dalert( 'dateCompare:5');
    return 0;
}


//=============================================================================
// function CheckElemDateBetween( p_elem, p_text, p_required, p_begin_range, p_end_range)
//=============================================================================
function CheckElemDateBetween( p_elem, p_text, p_required, p_begin_range, p_end_range)
{
    dalert( 'CheckElemDateBetween:1');
    if( !CheckElemDate( p_elem, p_text, p_required))
        return false;

    if(    (p_elem.value == "")
        && (p_required == false))
        return true;

    dalert( 'CheckElemDateBetween:2');
    var l_entered_date = makeDate( p_elem.value);
    dalert( 'CheckElemDateBetween:3');
    var l_begin_date   = makeDate( p_begin_range);
    dalert( 'CheckElemDateBetween:4');
    var l_end_date     = makeDate( p_end_range);
    dalert( 'CheckElemDateBetween:5');

    if(    (l_begin_date != null)
        && (l_end_date   != null))
    {
        dalert( 'CheckElemDateBetween:6');
        if(    (l_entered_date.getTime() < l_begin_date.getTime())
            || (l_entered_date.getTime() > l_end_date.getTime()))
        {
            dalert( 'CheckElemDateBetween:7');
            alert( p_text + ' must have the date ' + p_elem.value + ' between dates ' + p_begin_range + ' and ' + p_end_range);
            return false;
        }
        else
        {
            dalert( 'CheckElemDateBetween:8');
            return true;
        }
    }
    else
        alert( '** UNEXPECTED: CheckElemDateBetween: BAD DATE(s)');

    return false;
}


//=============================================================================
// function CheckElemDateFuture( p_elem, p_text, p_required)
//=============================================================================
function CheckElemDateFuture( p_elem, p_pst_elem, p_text, p_required)
{
    dalert( 'CheckElemDateFuture:1');
    var l_str = CheckElemDate( p_elem, p_pst_elem, p_text, p_required);
    if( l_str.length > 0)
        return l_str;
        
    dalert( 'CheckElemDateFuture:1a "' + p_elem.value + ' len: ' + p_elem.value.length);
    if( p_elem.value.length == 0)
        return '';

    dalert( 'CheckElemDateFuture:2');
    var l_entered_date = makeDate( p_elem.value);
    dalert( 'CheckElemDateFuture:3');
    var l_todays_date = new Date ();
    dalert( 'CheckElemDateFuture:5');

    if( l_entered_date != null)
    {
        dalert( 'CheckElemDateFuture:6');
        if( l_entered_date.getTime() < l_todays_date.getTime())
        {
            dalert( 'CheckElemDateFuture:7');
            l_str = p_text + ' must have a date greater then todays.';
        }
        else
        {
            dalert( 'CheckElemDateFuture:8');
        }
    }
    else
        alert( '** UNEXPECTED: CheckElemDateFuture: BAD DATE(s)');

    return l_str;
}


//=============================================================================
// function CheckElemEMail( p_elem, p_text, p_required)
//=============================================================================
function CheckElemEMail( p_elem, p_pst_elem, p_text, p_required)
{
    var l_str = "";

    dalert( 'CheckElemEmail:1');
    if( p_elem.value == "")
    {
        dalert( 'CheckElemEmail:2');
        if (p_required)
        {
            l_str = p_text + ' is a required field';
            //p_elem.focus();
            return l_str;
        }
        else
        {
            p_pst_elem.value = p_elem.value;
            return "";
        }
    }

    dalert( 'CheckElemEmail:3');
    var re     = new RegExp ("^[A-Za-z0-9]+[A-Za-z0-9_\.\-]*[\x40][A-Za-z0-9]+[A-Za-z0-9_\-]*[\.][A-Za-z0-9]+[A-Za-z0-9_\.\-]*$");
	var result = re.exec( p_elem.value);
    if( result == null)
    {
        dalert( 'CheckElemEmail:4');
        l_str += p_text + ' is not a proper email address\r\n'
              +  'such as username@companydomain.publicdomain\r\n\r\n'
              +  'Examples:\r\n'
    		  +  'johndoe@macrosoft.com\r\n'
    		  +  'johndoe@mycompany.com\r\n'
              ;
        //p_elem.focus();
        return l_str;
    }

    p_pst_elem.value = p_elem.value;
    return l_str;
}


//=============================================================================
// Report Navigation  Report Navigation  Report Navigation  Report Navigation  
// Report Navigation  Report Navigation  Report Navigation  Report Navigation  
// Report Navigation  Report Navigation  Report Navigation  Report Navigation  
//=============================================================================

//=============================================================================
// function prevSelected( p_elem, p_maxrows)
//=============================================================================
var l_bButtonPressed = false;

function prevSelected( p_elem, p_maxrows)
{
    //=========================================================================
    // Only allow one button to be pushed
    //=========================================================================
    if( l_bButtonPressed )
        return true;
    l_bButtonPressed = true;

    //=========================================================================
    // Since the next position is pointed 15 records AFTER this position, we
    // need to decrement it p_mx_ros to get it to point to the current first 
    // records, and another 15 to point to the proper record.
    //=========================================================================
	dalert( 'prevSelected:1');
	var l_CurrentStart = parseInt( p_elem.value);
	dalert( 'prevSelected:2:' + l_CurrentStart);
	var l_NewStart = l_CurrentStart - 2 * p_maxrows;
    if( l_NewStart < 1)
        l_NewStart = 1;
	dalert( 'prevSelected:3:' + l_NewStart);
	p_elem.value = l_NewStart;
	dalert( 'prevSelected:4');

	return true;
}


//=============================================================================
// function trim( s)
//=============================================================================
function trim( s)
{
    if( s == null)
        return "";

    var l_idx = 0;
    var l_str = "";
    for( l_idx = 0; l_idx < s.length; l_idx++)
        if(    (s.charAt( l_idx) != ' ')
            && (s.charAt( l_idx) != '\t'))
            l_str += s.charAt( l_idx);

    return l_str;
}


//=============================================================================
// function showOne( Menu, num, total, sub1)
//=============================================================================
function showOne( Menu, num, total, sub1)
{
    for( var i = 1; i <= total; i++)
    {
        var l_menu_name = "";
        if( sub1 == null)
            l_menu_name = Menu + i;
        else
            l_menu_name = Menu + sub1 + i;
        //alert( 'l_menu_name: ' + l_menu_name);

        if( i == num)
        {
            //alert( 'showing ' + l_menu_name);
            show( l_menu_name);
        }
        else
            hide( l_menu_name);
            
    }
}


//=============================================================================
// function openDynamicPreview( url )
//=============================================================================
function openDynamicPreview( url )
{
	//alert( 'openDynamicPreview');
  	window.open( url, 'DynamicPreview', 'menubar=no,scrollbars=yes,dependent=yes,resizable=yes,toolbar=no,status=no,width=750,height=500');
}


//=============================================================================
// function opentracking( url )
//=============================================================================
function opentracking( url )
{
	//alert( 'openpopup');
  	window.open( url, 'CategoryTracking', 'menubar=yes,scrollbars=yes,dependent=yes,resizable=yes,toolbar=yes,status=no,width=750,height=500');
}


//=============================================================================
// function openList( name, url )
//=============================================================================
function openList( name, url )
{
	//alert( 'openList');
  	var l_win = window.open( url, name, 'menubar=no,scrollbars=yes,dependent=yes,resizable=yes,toolbar=no,status=no,width=600,height=500');
    l_win.focus();
    return l_win;
}


//=============================================================================
// function openpopup( url )
//=============================================================================
function openpopup( url )
{
	//alert( 'openpopup');
  	window.open( url, 'CategoryItem', 'menubar=no,scrollbars=yes,dependent=yes,resizable=yes,toolbar=no,status=no,width=600,height=500');
}


//=============================================================================
// function openpopup2( url )
//=============================================================================
function openpopup2( url )
{
	alert( 'openpopup2 : ' + url);
  	window.open( url, 'CategoryPictures', 'menubar=no,scrollbars=yes,dependent=yes,resizable=yes,toolbar=no,status=no,width=600,height=500');
    return false;
}


//=============================================================================
// function chkInt( p_elem)
//=============================================================================
function chkInt( p_elem)
{
    if( !isNumeric( p_elem.value))
    {
        alert( p_elem.value + ' is not a positive number.\r\nYour Quantity value will be reset to one.');
        p_elem.value = '1';
        //p_elem.focus();
    }
    //else if (parseInt( p_elem.value) <= 0)
    //{
    //    alert( p_elem.value + ' must not be zero.');
    //    p_elem.value = '1';
    //    p_elem.focus();
    //}
}


//=============================================================================
// function chkIntUnits( p_elem, p_units)
//=============================================================================
function chkIntUnits( p_elem, p_units)
{
    if( !isNumeric( p_elem.value))
    {
        alert( p_elem.value + ' is not a positive number.\r\nYour Quantity value will be reset to one.');
        p_elem.value = '0';
        //p_elem.focus();
    }
    else if (parseInt( p_elem.value) <= 0)
    {
        alert( p_elem.value + ' must not be zero.');
        p_elem.value = '0';
        //p_elem.focus();
    }
    else if (parseInt( p_elem.value) % p_units != 0)
    {
        alert( p_elem.value + ' must a multiple of unit quantity ' + p_units + '\r\n'
             + 'i.,e.: ' + (1 * p_units)
             + ', ' + (2 * p_units)
             + ', ' + (3 * p_units)
             + ', ' + (5 * p_units)
             + ' etc...');

        p_elem.value = '0';
        //p_elem.focus();
    }
}


//=============================================================================
//=============================================================================
function selectSwatchForWF( p_list, p_type)
{
    //alert( 'selectSwatchForWF');
    //alert( 'selectSwatchForWF' + p_list.name);
    var url = "searchWFCatalog.jsp?type=" + p_type + "&name=" + escape( p_list.name);
    //alert( 'selectSwatchForWF url ' + url);
  	window.open( url, 'SearchSwatches', 'menubar=no,scrollbars=yes,dependent=yes,resizable=yes,toolbar=no,status=no,width=600,height=500');
}


//=============================================================================
// function checkOrder( p_form)
//=============================================================================
function checkOrder( p_form)
{
    var l_msg = "";
    var i = 0;
    var l_bFoundUnselected = false;
    var l_iCount = 0;

    for( i = 0; i < p_form.elements.length; i++)
    {
        //alert( 'i: ' + i);
        //alert( 'name: ' + p_form.elements[ i].name);
        if( p_form.elements[ i].name.toUpperCase().substring( 0, 6) == "SWATCH")
        {
            //alert( 'value: ' + p_form.elements[ i].value);
            if( p_form.elements[ i].value != "-1")
            {
                if( l_bFoundUnselected == true)
                    return "You must select items from the top down.";
                else
                    l_iCount++;
            }
            else
                l_bFoundUnselected = true;
        }
    }

    return l_msg;
}


//=============================================================================
// function LZBAddressChange( p_selection, p_textarea, p_array)
//=============================================================================
function LZBAddressChange( p_selection, p_textarea, p_array)
{
    //alert( 'LZBAddressChange');
    var l_idx = p_selection.selectedIndex;
    //alert( 'l_idx: ' + l_idx);
    p_textarea.value = p_array[ l_idx];
    //alert( 'set text: ' + l_idx);
}


//=============================================================================
// function MarkSelection( p_sel_number)
//=============================================================================
function MarkSelection( p_sel_number)
{
    var i;
    for( i = 0; i < document.srchFrm.s1.length; i++)
        if( document.srchFrm.s1.options[ i].value == p_sel_number)
        {
            document.srchFrm.s1.options[ i].selected = true;
            return;
        }
    for( i = 0; i < document.srchFrm.s2.length; i++)
        if( document.srchFrm.s2.options[ i].value == p_sel_number)
        {
            document.srchFrm.s2.options[ i].selected = true;
            return;
        }
}

//=============================================================================
// function popupCalendar( p_dateField)
//=============================================================================
function popupCalendar( p_dateField)
{
	window.dateField = p_dateField;
	cal = window.open( 'calendar.html','cal','WIDTH=220,HEIGHT=290');
}

//=============================================================================
// function CheckElemSelection( p_elem, p_pst_elem, p_text, p_required, p_null_option)
//=============================================================================
function CheckElemSelection( p_elem, p_pst_elem, p_text, p_required, p_null_option)
{
    dalert( "CheckElemSelection:1:" + p_elem.name);
    var l_str = "";
    if(    (p_required)
        && (p_elem.value == p_null_option))
    {
        dalert( "CheckElemSelection:2");
        p_pst_elem.value = p_elem.value;
        return p_text + ' must have a selection';
    }
        
    dalert( "CheckElemSelection:3");
    p_pst_elem.value = p_elem.value;

    dalert( "CheckElemSelection:4");
    return "";
}

//=============================================================================
// function CheckElemMultipleSelection( p_elem, p_pst_elem, p_text, p_required, p_null_option)
//=============================================================================
function CheckElemMultipleSelection( p_elem, p_pst_elem, p_text, p_required, p_null_option)
{
    //dalert( "CheckElemMultipleSelection:1:" + p_elem.name);
    //var l_str = "";
    //if(    (p_required)
    //    && (p_elem.value == p_null_option))
    //{
    //    dalert( "CheckElemMultipleSelection:2");
    //    p_pst_elem.value = p_elem.value;
    //    return p_text + ' must have a selection';
    //}
    //    
    //dalert( "CheckElemMultipleSelection:3");
    //p_pst_elem.value = p_elem.value;
    //
    //dalert( "CheckElemMultipleSelection:4");
    //return "";

    dalert( "CheckElemMultipleSelection:1:" + p_elem.name);
    var l_iSelectionCount = 0;
    var l_ary = new Array ();
    for( i = 0; i < p_elem.options.length; i++)
    {
        //dalert( "CheckElemMultipleSelection:2");
        if( p_elem.options[ i].selected)
        {
            dalert( "CheckElemMultipleSelection:3");
            l_ary.push(  p_elem.options[ i].value);
        }
    }
    
    dalert( "CheckElemMultipleSelection:4");
    if(    (p_required)
        && (l_ary.length == 0))
    {
        dalert( "CheckElemMultipleSelection:5");
        return p_text + ' must have at least one selection';
    }
    else
    {
        p_pst_elem.value = l_ary.join( '|');
        dalert( "CheckElemMultipleSelection:6: " + p_pst_elem.value);
    }
        
    return "";
}


//=============================================================================
// function setAllSelections( p_form, p_set_form)
//=============================================================================
function setAllSelections( p_form, p_set_form)
{
    //alert( 'In setAllSelections');
    //alert( 'In setAllSelections: name: ' + p_form.name);
    //alert( 'In setAllSelections: name: ' + p_form.CHANGE_AOL_PROFILE.name);
    if( !p_form.CHANGE_AOL_PROFILE.options[ 0].selected)
    {
        //alert( 'Object Selected 0: ' + p_set_form.elements[ 0].type);
        //alert( 'Object Selected 1: ' + p_set_form.elements[ 1].type);
        for( i = 0; i < p_set_form.length; ++i)
            if( p_set_form.elements[ i].type == "select-one")
                p_set_form.elements[ i].value = p_form.elements[ 0].value;
        //alert( 'All Objects Set');
    }
    else
        alert( 'Nothing Picked');

    return false;
}

//=============================================================================
// function setButtonPresses( p_form_name, p_button_name, p_name)
//
// This is used to support pages forms that are using input type="file" pages.
// These pages do not use the pst form so they need to change the hidden 
// variable in the main (visible) form.
//=============================================================================
function setButtonPresses( p_form_name, p_button_name, p_name)
{
    dalert( 'setButtonPresses 1');
    if(    (document[ p_form_name] != null)
        && (document[ p_form_name][ p_button_name] != null)
      )
    {
        dalert( 'setButtonPresses 2');
        document[ p_form_name][ p_button_name].value = p_name;
    }
            
    dalert( 'setButtonPresses 3');
    if(    (document[ 'pst' + p_form_name] != null)
        && (document[ 'pst' + p_form_name][ p_button_name] != null)
      )
    {
        dalert( 'setButtonPresses 4');
        document[ 'pst' + p_form_name][ p_button_name].value = p_name;
    }

    dalert( 'setButtonPresses 5');
    return true;
}

function lessthen( p_left_val, p_right_val)
{ return (p_left_val < p_right_val); }

function getSelectValue(selectObj) {
	return selectObj.options[selectObj.options.selectedIndex].value;
}

	
function trimAll(strValue) {
	var objRegExp = /^(\s*)$/;

    //check for all spaces
    if(objRegExp.test(strValue)) {
       strValue = strValue.replace(objRegExp, '');
       if( strValue.length == 0)
          return strValue;
    }
   	//check for leading & trailing spaces
   	objRegExp = /^(\s*)([\W\w]*)(\b\s*$)/;
   	if(objRegExp.test(strValue)) {
       	//remove leading and trailing whitespace characters
       	strValue = strValue.replace(objRegExp, '$2');
    }
  	return strValue;
}

/**
 *  Validates that a string is not all blank (whitespace) characters.	 
 */	
function isAllBlank(input) {

	if(input == null || input == "") {
		return true;
	}
		
	temp = trimAll(input);
	if(temp.length > 0) {
		return false;
	} else {
		return true;
	}
}


String.prototype.isEmpty=isEmpty;

function isEmpty() {
	return isAllBlank(this);
}

function isObjectDateValid(dateObj, text) {
	if(dateObj.value) {
		parts = dateObj.value.split('/');
		if(parts.length == 3) {
			return isValidDate( parts[0], parts[1], parts[2], text);
		} else {
			return false;
		}	
	} 
	return true;
}

/**
 * check if the date is greater than other date.
 * days: how many days greater than today
 */
function greaterThanDate(dateInput, text, days) {
	if(dateInput.value) {  
		curParts = dateInput.value.split('/');
		if(curParts.length == 3) {  
 
		if(isValidDate(curParts[0], curParts[1], curParts[2], text).length == 0) {  
				myDate = new Date();
				myDate.setDate(myDate.getDate() + days);	
				
				dateObj = getDateFromStr(dateInput.value);
				if(dateObj < myDate) {
					alert(text + " must be greater than " + days + " days from today's date.");
					
					dateInput.select();
					dateInput.focus();
					
					return false;
				}
			}
		}	
	} 
	return true;
} 

/**
 * get a date obj from date string.
 */
function getDateFromStr(dateStr) {
	parts = dateStr.split("/");
	
	dateObj = new Date();
  	dateObj.setFullYear(getCorrectedYear(parseInt(parts[2], 10)), parseInt(parts[0], 10) - 1, parseInt(parts[1], 10));
  	return dateObj; 	
}

function getCorrectedYear(year) 
{
    year = year - 0;
    if (year < 70) return (2000 + year);
    if (year < 1900) return (1900 + year);
    return year;
}