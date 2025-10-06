package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import org.apache.log4j.Logger;
import org.apache.log4j.BasicConfigurator;
import org.apache.log4j.PropertyConfigurator;

//=============================================================================
// Main Class
//=============================================================================
public class wds_logging extends Object
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    private static wds_properties_interface m_properties        = null;

    public static synchronized void set_properties( wds_properties_interface a_properties)
    { m_properties = a_properties; }

    public static synchronized boolean isPropertiesSet()
    { return (m_properties != null); }

    public static synchronized wds_properties_interface properties()
    throws wds_properties_exception
    {
        if( m_properties == null)
            throw new wds_properties_exception ( "** wds_loggin::m_properties have not been set...");

        return m_properties;
    }

    //==========================================================================
    // constructors
    //==========================================================================
    /*
     * This constructor will gat a log4j logger and use it as the base object
     * where all object will output log information.
     */
    public wds_logging( String a_log_name)
    {
        if( m_properties != null)
        {
            if( m_bConfigured == false)
            {
                PropertyConfigurator.configure( m_properties.log_property_file());
                m_bConfigured = true;
            }
            m_log = Logger.getLogger( a_log_name);
        }
    }

    //public void debug( String l_str)
    //{ if( m_log != null) m_log.debug( l_str); }

    //public void info( String l_str)
    //{ if( m_log != null) m_log.info( l_str); }

    //public void warn( String l_str)
    //{ if( m_log != null) m_log.warn( l_str); }

    //public void error( String l_str)
    //{ if( m_log != null) m_log.error( l_str); }

    //public void fatal( String l_str)
    //{ if( m_log != null) m_log.fatal( l_str); }

    /*
     * This will log the exception generated in sqash it.
     */
    public void critical_error( Exception a_error)
    {
        try
        {
            wds_sstream l_oss = new wds_sstream ();
            l_oss.dumpStackTrace( a_error);
            if( m_log != null) m_log.error( l_oss.str());
        }
        catch( wds_stream_exception e)
        {
            // Well, basic streams don't seem to be working.
            // Nothing to do.
        }
    }

    //==========================================================================
    // protected  protected  protected  protected  protected  protected  protect
    // protected  protected  protected  protected  protected  protected  protect
    // protected  protected  protected  protected  protected  protected  protect
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    protected static   Logger                  m_log = null;

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private boolean                            m_bConfigured = false;
}
