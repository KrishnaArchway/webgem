package com.wds.html;


import com.wds.utils.*;


/**
 * This class embodies the single text box with password protection
 * input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and maxlength can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 */
public class wds_pass extends wds_text
{
    public wds_pass( wds_form    a_form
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
        m_html_type = "PASSWORD";
    }

    /**
     * This will give a read only value for a particular code for this control
     * It will return a blank string since we dont ever want to display the password.
     */
    public String decodeValue( String a_code)
    { return ""; }
    
    public wds_pass( wds_form    a_form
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
        m_html_type = "PASSWORD";
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.PASSWORD_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemText"); }
}
