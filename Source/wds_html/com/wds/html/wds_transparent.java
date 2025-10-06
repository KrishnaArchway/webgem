package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.*;


/**
 * This form element type is used to add <b>HIDDEN</b> types to a form.
 *
 * @see wds_form
 * @see wds_element
 */
public class wds_transparent extends wds_hidden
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
     * @param a_name  The name of the hidden element.
     * @param a_val   The value of the hidden element.
     */
    public wds_transparent( wds_form    a_form
                          , String      a_name
                          , String      a_val)
    {
        super( a_form
             , a_name
             , a_val);
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.TRANSPARENT_TYPE; }
}
