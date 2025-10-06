package com.wds.mde;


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
 * This class is used to subclass some exceptions for the mde_stream interface
 * range of exceptions.
 *
 * @see com.wds.utils.mde_stream
 */
public class mde_select_exception extends Exception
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
    public mde_select_exception ( String a_msg)
    {
	    super( a_msg);
    }
}
