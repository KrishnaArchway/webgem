package com.wds.mde;


import com.wds.html.*;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.lang.Exception;


//=============================================================================
// Main Class
//=============================================================================
/*
 * This class is used to subclass some exceptions for the wds_stream interface
 * range of exceptions.
 *
 * @see com.wds.utils.wds_stream
 */
public class mde_form_exception
extends wds_form_exception
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /*
     * Thiswill initialze the exception with a String
     */
    public mde_form_exception ( mde_screen a_scrn, String a_msg)
    {
	    super( "wg_presentation_id: "
             + a_scrn.wg_presentation_id()
             + "wg_screen_id: "
             + a_scrn.wg_screen_id()
             + "\n"
             + a_msg);
    }
}
