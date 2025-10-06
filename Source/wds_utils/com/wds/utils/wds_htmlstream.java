package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.StringWriter;
import java.io.PrintWriter;


//=============================================================================
// Main Class
//=============================================================================
public class wds_htmlstream implements wds_stream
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
    public wds_htmlstream ()
    {
	    m_s = new StringWriter ();
    	m_p = new PrintWriter ( m_s);
    }

    //==========================================================================
    // methods
    //==========================================================================
    public void println( String str)
    throws wds_stream_exception
    { m_p.println( str); }

    public void print( String str)
    throws wds_stream_exception
    { m_p.print( str); }

    public void print( int i)
    throws wds_stream_exception
    { m_p.print( i); }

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
        String l_str = m_s.toString();
    	if( l_str == null)
            return "";

        l_str = wds_utils.regex_replace( l_str, "<", "&lt;");
        l_str = wds_utils.regex_replace( l_str, ">", "&gt;");
    	return l_str;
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
