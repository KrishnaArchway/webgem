package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.IOException;


//=============================================================================
// Main Class
//=============================================================================
public class wds_properties
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    private wds_properties ()
    { }

    //==========================================================================
    // Static Functions
    //==========================================================================
    public static wds_properties_interface GetProperties()
    throws wds_properties_exception
    {
        return wds_logging.properties();
    }

    //public static wds_properties_interface GetProperties( String a_environment)
    //{
    //    if( a_environment.equals( "local"))
    //        return new wds_properties_local ();
    //    return null;
    //}
}
