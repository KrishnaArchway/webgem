package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;
import java.io.*;


import com.wds.utils.wds_stream_exception;

/**
 * This class provides a <b>&ltTEXTAREA&gt;</b> form control element.
 */
public class wds_textarea extends wds_element
{
    private int         m_rows;
    private int         m_cols;
    private int         m_size;
    private String      m_wrap;

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.TEXTAREA_TYPE; }

    /**
     * Constructor
     *
     * @param a_form      The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text      The text label for the HTML input form element
     * @param a_name      The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val       If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required  If <b>true</b> then the user must enter a value in this field to submit the form.
     * @param a_size      The size of the input text box.
     * @param a_rows      The number of rows displayed in the text box.
     * @param a_cols      The number of columns displayed in the text box.
     * @param a_cols      The type of wrap used in the text box.
     */
    public wds_textarea( wds_form    a_form
                       , boolean     a_read_only
                       , String      a_text
                       , String      a_name
                       , String      a_val
                       , boolean     a_required
                       , int         a_size
                       , int         a_rows
                       , int         a_cols
                       , String      a_wrap
                       )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);

        m_rows = a_rows;
        m_cols = a_cols;
        m_size = a_size;
        m_wrap = a_wrap;
    }

    /**
     * The <b>HTML &lt;INPUT&gt;</b> tags implementation for the <b>wds_textarea</b>
     * form element.
     * @see wds_element.
     */
    public void render()
    throws wds_stream_exception
    {
        if( read_only() == true)
		{
			if( val() != "")
			{
//		        form().out().print( "<span class=\"read-only-text-area\">\n");
//		        form().out().print( "<table cellspacing=\"0\">\n");
//		        form().out().print( "<tr><td>" + val() + "</td></tr>\n");
//		        form().out().print( "</table>\n");
//		        form().out().print( "</span>\n");

				form().out().print( "<table cellspacing=\"0\">\n");
				form().out().print( "<tr><td>" );
				form().out().print( "<span class=\"read-only-value\">\n");
				form().out().print( val() );
				form().out().print( "</span>\n");
				form().out().print( "</td></tr>\n");
				form().out().print( "</table>\n");
			}
		}
		else
		{
        	String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

		    //form().out().print( "<span class=\"text-area-element\">\n");
			form().out().print( "<textarea " + l_class + " ");
			form().out().print( "name=\""      + name()
			               + "\" maxlength=\"" + m_size
			               + "\" onKeyUp=\" "
                                + "if( this.value.length > " + m_size + ") "
                                + "{"
                                + "this.value = this.value.substring( 0, " + m_size + "); "
                                + "alert( 'Truncating data input that is more then the " + m_size + " characters allowed.'); "
                                + "}"
			               + "\" rows=\""      + m_rows
			               + "\" cols=\""      + m_cols
                           );
			if( m_wrap.length() > 0)
				form().out().print( "\" wrap=\"" + m_wrap);
            //=================================================================
            // This is the final closing quote.  We can add getMoreAttrib
            // AFTER it.
            //=================================================================
			form().out().print( "\" " + getMoreAttrib() + ">\n");
			if( val().length() > 0)
				form().out().print( val());
			form().out().print( "</textarea>");
		    //form().out().print( "</span>\n");
		}
    }

    /**
     * The <b>Client Side JavaScript</b> code generated to enforce the size
     * limitation and check for input if element is <b>Read Only</b>.
     * @see wds_element.
     */
    public void client_js()
    throws wds_stream_exception
    {
        if( read_only() != true)
        {
            if( required() == true)
            {
                form().out().print( "if( document." + form().form_name() + "." + name() + ".value == \"\")\n");
                form().out().print( "{\n");
                form().out().print( "    g_ErrorString += ('' + g_ErrorCount++)  +  ') The " + text() + " field must be filled in\\n';\n");
                form().out().print( "    g_bErrorInForm = true;\n");
                form().out().print( "}\n");
                form().out().print( "else if( document." + form().form_name() + "." + name() + ".value.length > " + m_size + ")\n");
                form().out().print( "{\n");
                form().out().print( "    g_ErrorString += ('' + g_ErrorCount++)  +  ') The " + text() + " field has a max of " + m_size + " characters\\n';\n");
                form().out().print( "    g_bErrorInForm = true;\n");
                form().out().print( "}\n");
                form().out().print( "else\n");
                form().out().print( "    document.pst" + form().form_name() + "." + name() + ".value = "); // Make sure that there is a blank string
                form().out().print( "document." + form().form_name() + "." + name() + ".value;\n"); // Make sure that there is a blank string
            }
            else
            {
                form().out().print( "document.pst" + form().form_name() + "." + name() + ".value = "); // Make sure that there is a blank string
                form().out().print( "document." + form().form_name() + "." + name() + ".value;\n"); // Make sure that there is a blank string
            }
        }
    }
}
