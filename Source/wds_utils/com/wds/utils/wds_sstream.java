package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.StringWriter;
import java.io.PrintWriter;
import java.io.Writer;


//=============================================================================
// Main Class
//=============================================================================
public class wds_sstream implements wds_stream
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
     * This initialized a StringWriter and PrintWriter object which is belived
     * to be the most effecient way to make a string stream.
     */
    public wds_sstream ()
    {
	    m_s = new StringWriter ();
    	m_p = new PrintWriter ( m_s);
    }

    //==========================================================================
    // methods
    //==========================================================================
    public void println( String str)
    throws wds_stream_exception
    {
        m_p.println( str);
    }


    public void print( String str)
    throws wds_stream_exception
    {
        m_p.print( str);
    }

    public void print( int i)
    throws wds_stream_exception
    {
        m_p.print( i);
    }

    public Writer getWriter()
    { return m_s; }

    public void dumpStackTrace( Throwable th)
    throws wds_stream_exception
    {
        th.printStackTrace( m_p);
    }

    /*
     * This will return a null of the string of the stream returns
     * null, otherwise the StringWriter.toString() member function
     * return value.
     */
    public String str()
    {
    	return m_s.toString() == null ? "" : m_s.toString();
    }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private StringWriter m_s;
    private PrintWriter  m_p;
}
