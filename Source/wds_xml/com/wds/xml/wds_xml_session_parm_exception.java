package com.wds.xml;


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
public class wds_xml_session_parm_exception extends Exception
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
    public wds_xml_session_parm_exception ( String a_msg)
    {
	    super( a_msg);
    }
}
