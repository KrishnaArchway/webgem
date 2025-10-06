package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.lang.Exception;


//=============================================================================
// Main Class
//=============================================================================
/**
 * This class is used to subclass some exceptions for the wds_oracle interface
 * range of exceptions.
 *
 * @see com.wds.utils.wds_oracle
 */
public class wds_oracle_exception extends Exception
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /**
     * Thiswill initialze the exception with a String
     */
    public wds_oracle_exception ( String a_msg)
    {
	    super( a_msg);
    }
}
