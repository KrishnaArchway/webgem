package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.*;
import com.wds.utils.*;


/**
 * This class is used to interject a line of instuction <em>between</em>
 * form elements in a rendered form.
 *
 * @see wds_form
 */
public class wds_frm_section extends wds_element
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================
    /**
     * Constructor
     *
     * @param a_form  The <b>wds_form</b> element that we are adding this text comment to.
     * @param a_val   The text message itself.
     */
    public wds_frm_section( wds_form    a_form
                      , String      a_val)
    {
        super( a_form
             , true
             , a_val
             , "frm_txt"
             , ""
             , false);
        setStyle( "wds-frm-section");
    }

    /**
     * Constructor
     *
     * @param a_form   The <b>wds_form</b> element that we are adding this text comment to.
     * @param a_val    The text message itself.
     * @param a_class  A style class that will wrap the mesasge if specified.
     */
    public wds_frm_section( wds_form    a_form
                      , String      a_val
                      , String      a_class)
    {
        super( a_form
             , true
             , a_val
             , "frm_txt"
             , ""
             , false);
        setStyle( a_class);
    }

    /**
     * Returns true if this is a not a data elements but is
     * an element that is used for form display.
     */
    public boolean isSeparator()
    { return true; }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.FRM_TEXT_TYPE; }

    /**
     * This will override the default version of post_form to NOT render anything
     * in the post form.
     *
     * @see wds_form
     */
    public void post_form()
    throws wds_stream_exception
    {
    }

    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
}
