package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;
import java.io.*;

import com.wds.utils.wds_stream_exception;


public class wds_float extends wds_text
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
    public wds_float( wds_form    a_form
                    , boolean     a_read_only
                    , String      a_text
                    , String      a_name
                    , String      a_val
                    , boolean     a_required
                    , int         a_size)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_size
             , a_size);
        //m_widgetText = "..DDDD.DDDDD..";
    }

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
    public wds_float( wds_form    a_form
                    , boolean     a_read_only
                    , String      a_text
                    , String      a_name
                    , String      a_val
                    , boolean     a_required
                    , int         a_size
                    , int         a_maxlength)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_size
             , a_maxlength);
        //m_widgetText = "..DDDD.DDDDD..";
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.FLOATS_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemFloat"); }
}
