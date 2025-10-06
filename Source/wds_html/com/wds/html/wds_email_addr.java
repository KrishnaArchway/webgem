package com.wds.html;


import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;


/**
 * This class implements a form element specific to inputting
 * or updating <b>Email Addresses</b>.  It will enfoce a format
 * of <b>name@subdomain.domain</b> to insure that a valid email
 * is entered.
 */
public class wds_email_addr extends wds_text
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
     * @param a_length    This specified the number of characters the text box will show.
     */
    public wds_email_addr( wds_form    a_form
                         , boolean     a_read_only
                         , String      a_text
                         , String      a_name
                         , String      a_val
                         , boolean     a_required
                         , int         a_length)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_length
    	     , a_length);
        //m_widgetText = "Any valid email";
    }

    /**
     * Constructor
     *
     * @param a_form        The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only   Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text        The text label for the HTML input form element
     * @param a_name        The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val         If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required    If <b>true</b> then the user must enter a value in this field to submit the form.
     * @param a_length      This specified the number of characters the text box will show.
     * @param a_max_length  This specified the maximum length which may exceed the number of characters the text box will show.
     *                      No more then this many characters will be allowed to be entered into the text box.
     */
    public wds_email_addr( wds_form    a_form
                         , boolean     a_read_only
                         , String      a_text
                         , String      a_name
                         , String      a_val
                         , boolean     a_required
                         , int         a_length
                         , int         a_max_length)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_length
    	     , a_max_length);
        //m_widgetText = "Any valid email";
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.EMAIL_ADDR_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the email form element.
     * The text will enforce a fomat of <b>name@subdomain.domain</b> as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemEMail</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemEMail"); }
}
