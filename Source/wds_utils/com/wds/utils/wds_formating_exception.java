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
/*
 * This class is used to subclass some exceptions for the wds_stream interface
 * range of exceptions.
 *
 * @see com.wds.utils.wds_stream
 */
public class wds_formating_exception extends Exception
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
     * This will initialze the exception with a String
     */
    public wds_formating_exception ( String a_msg
                                   //, String a_data
                                   //, String a_example
                                   )
    {
	    super( a_msg);
        //m_data    = a_data;
        //m_example = a_example;
    }

    //public String data()
    //{ return m_data; }
    //
    //public String example()
    //{ return m_example; }
    //
    //private String m_data;
    //private String m_example;
}
