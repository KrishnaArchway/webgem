package com.wds.html;

//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;


/**
 * This object extends the <b>wds_checkbox</b> object, and is visually
 * identical.  It does provide a framework where this is the only one
 * of multiple <b>wds_checkbox_single</b> form element objects that
 * is checked.
 *
 * @see  wds_checkbox
 */
public class wds_checkbox_single extends wds_checkbox
{
    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.CHECK_BOX_SIN_TYPE; }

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
    public wds_checkbox_single( wds_form    a_form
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
        m_ExtAttributes = "onClick=\"checkboxSelected( this);\"";
    }

    /**
     * This will generate a <b>Client Side JavaScript</b> function that will
     * enforce the single selection criteria for this form element.
     */
    public void cb_single_js()
    throws wds_stream_exception
    {
        m_form.out().println( "<script language=\"JavaScript\">");
        m_form.out().println( "var " + m_varName + " = false;");
        m_form.out().println( "function checkboxSelected( p_elem)");
        m_form.out().println( "{");
      //m_form.out().println( "    alert( '*1');");
        m_form.out().println( "    if( p_elem.checked == true)");
        m_form.out().println( "    {");
        m_form.out().println( "        " + m_varName + " = true;");
        for( int i = 0; i < m_form.list().size(); i++)
        {
            //m_form.out().println( "    alert( '*1a:" + i + "');");
            wds_element l_element = (wds_element)m_form.list().get( i);
            if( l_element.type() == wds_element.CHECK_BOX_SIN_TYPE)
            {
               m_form.out().println( "        if( " + l_element.elemName() + ".name != p_elem.name)");
             //m_form.out().println( "        {");
             //m_form.out().println( "            alert( 'changing it');");
               m_form.out().println( "            " + l_element.elemName() + ".checked = false;");
             //m_form.out().println( "        }");
            }
        }
        m_form.out().println( "    }");
        m_form.out().println( "    else");
        m_form.out().println( "        " + m_varName + " = false;");
        m_form.out().println( "}");
        m_form.out().println( "</script>");
    }

    /**
     * This is the extra_js that we need to call the above generated fucntion.
     */
    public static String extra_js()
    {
        return "if( " + m_varName + " == false)\n"
               + "{\n"
               + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') You must check at least one item\\n';\n"
               + "    g_bErrorInForm = true;\n"
               + "}\n"
               ;
    }

    private static String m_varName = "g_SingleCheckboxValueSelected";
}
