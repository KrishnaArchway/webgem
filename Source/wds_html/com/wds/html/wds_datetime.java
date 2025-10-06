package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;
import java.io.*;

import com.wds.utils.wds_stream_exception;


public class wds_datetime extends wds_text
{
    //=========================================================================
    // Constructor
    //=========================================================================

    /**
     * Constructor
     *
     * @param a_form      The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text      The text label for the HTML input form element
     * @param a_name      The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val       If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required  If <b>true</b> then the user must enter a value in this field to submit the form.
     */
    public wds_datetime( wds_form    a_form
                       , boolean     a_read_only
                       , String      a_text
                       , String      a_name
                       , String      a_val
                       , boolean     a_required)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , 19);
        //m_widgetText = "MM/DD/YYYY HH:MI (HH is 00 - 23)";
    }

    /**
     * This adds the calendar popup to the right of the rendered control
     */
    public void render()
    throws wds_stream_exception
    {
        super.render();
		if( read_only() != true)
			form().out().println( "&nbsp;<a href=\"javascript:popupCalendar( " + elemName() + ");\"><img src=\"images/calendar.gif\" border=\"0\"/></a>");
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.DATE_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date time form element.
     * The text will enforce a fomat of MM/DD/YYYY HH:MI as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDateTime</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemDateTime"); }
}
