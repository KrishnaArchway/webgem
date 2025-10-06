package com.wds.html;


import org.apache.log4j.Logger;
import com.wds.utils.*;


/**
 * This class embodies the single text box input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and max_length can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 *
 * This item extends the text object to do a caseless compare
 * which will always check that the field contains the string
 */
public class wds_ucontainslike extends wds_text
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
    public wds_ucontainslike( wds_form    a_form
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
    public wds_ucontainslike( wds_form    a_form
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
        m_log.debug( "wds_ucontainslike::init");
        m_log.debug( "wds_ucontainslike::init: val: " + val());

        //=====================================================================
        // DAE: 6/7/2005: This may be loaded initially with values that DO NOT HAVE
        // the surrounding percent signs.
        //=====================================================================
        String l_val = val();
        if( l_val.length() > 1)
        {
            if( l_val.substring( 0, 1).equals( "%"))
                l_val = l_val.substring( 1, l_val.length());
            
            if( l_val.substring( l_val.length() - 1, l_val.length()).equals( "%"))
                l_val = l_val.substring( 0, l_val.length() - 1);

            setVal( l_val);
        }
        
        //=====================================================================
        // DAE 6/7/2005: This only works any values > 0 are supposed to be '%' 
        // wrapped.  When we started loading initial values in here, this is no
        // longer valid
        //=====================================================================
        //if( val().length()> 0)
        //{
        //    setVal( val().substring( 1, val().length() - 1));
        //}
    }

    public void render()
    throws wds_stream_exception
    {
        init();
        super.render();
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.SQL_UCONT_LIKE; }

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
            String l_str = "l_str = CheckElemUContainsLike( "
				         + elemName()
				         + ", "
				         + pstElemName()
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
}
