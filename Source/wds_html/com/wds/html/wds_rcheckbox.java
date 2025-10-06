package com.wds.html;
import com.wds.utils.wds_stream;

//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.*;

import com.wds.utils.wds_stream_exception;


/**
 * This class implements a check box form element.  It will pass as
 * a result either a "Y" or a "N" depending on weather the box is
 * checked or not checked.  Converting the subit properties of the
 * checkbox element more closely matches the flag status used in
 * the database.
 */
public class wds_rcheckbox extends wds_element
{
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
    public wds_rcheckbox( wds_form    a_form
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
             , a_required);
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.RCHECK_BOX_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the check box form element.
     * The output is written to the form stream defined in m_form.out().
     */
    public void client_js()
    throws wds_stream_exception
    {
        if( read_only() == true)
        {
		    form().out().println( "document.pst"
                                + form().form_name()
                                + "."
                                + name()
                                + ".value = \""
                                + val()
                                + "\";");
        }
        else
        {
		    form().out().println( "if( document."
                                + form().form_name()
                                + "."
                                + name()
                                + ".checked)");
		    form().out().println( "    document.pst" + form().form_name() + "." + name() + ".value = \"" + wds_checkbox.m_false + "\";");
		    form().out().println( "else");
		    form().out().println( "    document.pst" + form().form_name() + "." + name() + ".value = \"" + wds_checkbox.m_true + "\";");
        }
    }

    /**
     * This is the <b>HTML &lt;INPUT&gt;</b> implementation for the check box.
     * The output is written to the form stream defined in m_form.out().
     */
    public void render()
    throws wds_stream_exception
    {
        if( read_only() == true)
		{
		    form().out().print( "<span class=\"read-only-value\">" + (val().equals( wds_checkbox.m_true) ? "No" : "Yes") + "</span>");
		}
		else
        {
		    String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

			form().out().print( "<input "
			                  + l_class
			                  + " type=\"checkbox\" "
			                  + "name=\"" + name() + "\" "
			                  + "value=\"" + wds_checkbox.m_true + "\"");
            if( m_ExtAttributes.length() > 0)
			    form().out().print( " " + m_ExtAttributes + " ");
            if( val().equals( wds_checkbox.m_false))
		        form().out().print( " checked");
            if( getMoreAttrib().length() > 0)
                form().out().print( " " + getMoreAttrib() + " ");
		    form().out().println( ">");
        }
    }

    /**
     * This will give a read only value for a particular code for this control
     * It will return "Yes" or "No"
     */
    public String decodeValue( String a_code)
    {
        m_log.debug( "wds_checkbox::decodeValue( '" + a_code + "')");
        if( a_code.equals( wds_checkbox.m_true))
            return "Yes";
        return "No";
    }
    
    protected String  m_ExtAttributes = "";
}
