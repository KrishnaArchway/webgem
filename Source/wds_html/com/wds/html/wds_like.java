package com.wds.html;


import org.apache.log4j.Logger;
import com.wds.utils.*;


/**
 * This class embodies the single text box input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and max_length can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 */
public class wds_like extends wds_text
{
    //=========================================================================
    //=========================================================================
    // CONSTRUCTORS
    //=========================================================================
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
     * @param a_size      The size of the input text box.
     *
     * @see   wds_single
     */
    public wds_like( wds_form    a_form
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
             , a_size);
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
     * @param a_size        The size of the input text box.
     * @param a_max_length  The maximum length that can be input by the user.  Please note that this may be greater then the number of characters specified for visual presentation (size).
     *
     * @see   wds_single
     */
    public wds_like( wds_form    a_form
                   , boolean     a_read_only
                   , String      a_text
                   , String      a_name
                   , String      a_val
                   , boolean     a_required
                   , int         a_size
                   , int         a_max_length)
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required
             , a_size
             , a_max_length);
    }

    private void init()
    {
        m_log.debug( "wds_like::init");
        m_log.debug( "wds_like::init: val: " + val());
        if( val().length()> 0)
        {
            if(    (val().startsWith( "%"))
                && (val().endsWith( "%")))
            {
                m_bContains = true;
                setVal( val().substring( 1, val().length() - 1));
            }
            else if( val().startsWith( "%"))
            {
                m_bEndsWith = true;
                setVal( val().substring( 1, val().length()));
            }
            else if( val().endsWith( "%"))
            {
                m_bStartsWith = true;
                setVal( val().substring( 0, val().length() - 1));
            }
            else
                m_bExactlyAs = true;
        }
        else
            m_bContains = true;
    }

    public void render()
    throws wds_stream_exception
    {
        init();
        super.render();
        form().out().println( "<input type=\"radio\" value=\"SW\" name=\"" + name() + "_c\"" + (m_bStartsWith ? "checked" : "") + "><span class=\"radio-text\">Starts</span>&nbsp;&nbsp;");
        form().out().println( "<input type=\"radio\" value=\"EW\" name=\"" + name() + "_c\"" + (m_bEndsWith   ? "checked" : "") + "><span class=\"radio-text\">Ends</span>&nbsp;&nbsp;");
        form().out().println( "<input type=\"radio\" value=\"CN\" name=\"" + name() + "_c\"" + (m_bContains   ? "checked" : "") + "><span class=\"radio-text\">Contains</span>&nbsp;&nbsp;");
        form().out().println( "<input type=\"radio\" value=\"EX\" name=\"" + name() + "_c\"" + (m_bExactlyAs  ? "checked" : "") + "><span class=\"radio-text\">Exactly</span>");
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.SQL_LIKE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    {
        if( read_only() == false)
        {
            String l_str = "l_str = CheckElemLike( "
				         + elemName()
				         + ", "
				         + pstElemName()
				         + ", "
                         + " p_form." + name() + "_c"
				         + ", "
				         + "\"" + text() + "\", "
                         + (required() ? "true" : "false")
                         + ");\n"
                         + "if( l_str.length > 0)\n"
                         + "{\n"
                         + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"
                         + "    g_bErrorInForm = true;\n"
                         + "}\n"
                         ;

            m_form.out().println( l_str);
        }
    }

    private boolean m_bContains   = false;
    private boolean m_bExactlyAs  = false;
    private boolean m_bStartsWith = false;
    private boolean m_bEndsWith   = false;
}
