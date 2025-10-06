package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import javax.servlet.jsp.JspWriter;


//=============================================================================
// Main Class
//=============================================================================
public class wds_jspstream implements wds_stream
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    public wds_jspstream ( JspWriter a_out)
    {
	    m_out = a_out;
    }

    //==========================================================================
    // methods
    //==========================================================================
    public void println( String str)
    throws wds_stream_exception
    {
        try
        {
            m_out.println( str);
        }
        catch( java.io.IOException e)
        {
            throw new wds_stream_exception( e.getMessage());
        }
    }


    public void print( String str)
    throws wds_stream_exception
    {
        try
        {
            m_out.print( str);
        }
        catch( java.io.IOException e)
        {
            throw new wds_stream_exception( e.getMessage());
        }
    }

    public void print( int i)
    throws wds_stream_exception
    {
        try
        {
            m_out.print( i);
        }
        catch( java.io.IOException e)
        {
            throw new wds_stream_exception( e.getMessage());
        }
    }

    public void dumpStackTrace( Throwable th)
    throws wds_stream_exception
    {
        try
        {
            wds_sstream l_wds = new wds_sstream();
            l_wds.dumpStackTrace( th);
            m_out.println( l_wds.str());
        }
        catch( java.io.IOException e)
        {
            throw new wds_stream_exception( e.getMessage());
        }
    }

    public String str()
    {   return ""; }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private JspWriter m_out;
}
