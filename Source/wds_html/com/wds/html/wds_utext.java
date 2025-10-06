package com.wds.html;


import com.wds.utils.*;


/**
 * This class embodies the single text box input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and maxlength can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 */
public class wds_utext extends wds_text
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
    public wds_utext( wds_form    a_form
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
        init();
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
     * @param a_maxlength  The maximum length that can be input by the user.  Please note that this may be greater then the number of characters specified for visual presentation (size).
     *
     * @see   wds_single
     */
    public wds_utext( wds_form    a_form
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
        init();
    }
    
    private void init()
    {
        setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.STRING_UCASE_TYPE; }
}
