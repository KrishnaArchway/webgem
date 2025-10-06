package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.*;
import java.text.*;
import java.util.*;
import java.sql.*;
import java.net.*;
import BlowfishJ.*;
import org.apache.regexp.RE;


//=============================================================================
// Main Class
//=============================================================================
/**
 * This object is used for static implementations of functions that need to
 * be available system wide in most cases.  I.E. The wds_utils.jar file will
 * be assumed to be in all compiling and executing class paths.
 */
public class wds_utils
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
     * This will encrypt the long value.
     */
    static public String encrypt( long l)
    { return encrypt( Long.toString( l)); }

    /*
     * This will encrypt the int value.
     */
    static public String encrypt( int i)
    { return encrypt( Integer.toString( i)); }

    /*
     * This will encrypt the String value.
     */
    static public String encrypt( String l_str)
    {
        BlowfishEasy l_easy = new BlowfishEasy (m_key);
        return l_easy.encryptString( l_str);
    }
    
    static public void dumpHashHtml( Hashtable a_hash, wds_stream a_out, String s)
    throws wds_stream_exception
    {
        Enumeration l_enum = a_hash.keys();
        
        a_out.println( "<div class=\"table-dump\">");
        a_out.println( "<table cellspacing=\"0\">");
        a_out.println( "<tr><th colspan=\"2\">" + s + "</th></tr>");
        while( l_enum.hasMoreElements())
        {
            String l_key = (String)l_enum.nextElement();
            String l_val = (String)a_hash.get( l_key);
            a_out.println( "<tr><td>" + l_key + "</td><td>" + l_val + "</td></tr>");
        }
        a_out.println( "</table>");
        a_out.println( "</div>");
    }

    /*
     * This will decrypt the string value.  The user may
     * have additional processing the value was a long or int value.
     */
    static public String decrypt( String l_str)
    {
        BlowfishEasy l_easy = new BlowfishEasy (m_key);
        return l_easy.decryptString( l_str);
    }
    
    
    /**
     * All of the values in the bar_delimited_string will have the corresponding
     * entry in the Vector passed back set to "Y", else "N".
     */
    static public Vector YNVector( String a_bar_delimited_string, int a_size)
    {
        String l_whole_list = "|" + a_bar_delimited_string + "|";
        Vector l_vec = new Vector ();
        for( int i = 0; i < a_size; ++i)
            l_vec.add( l_whole_list.indexOf( "|" + i + "|") == -1 ? "N" : "Y");
        return l_vec;
    }

    /*
     * This will will arbitarily print an table as an HTML dump using
     * the java.sql.ResultSetMetaData interface.
     */
    static public void printTableInfo( wds_stream a_out, ResultSet rs)
    throws wds_stream_exception
    {
        try
        {
            ResultSetMetaData l_rsmd = rs.getMetaData();
            a_out.println( "<span class=\"table-dump\">");
            a_out.println( "<table cellspacing=\"0\">");
            a_out.println( "<tr>");
            for( int i = 1; i <= l_rsmd.getColumnCount(); i++)
                a_out.println( "<th>" + (l_rsmd.getColumnName( i) == null ? "NULL" : l_rsmd.getColumnName( i)) + "</th>");
            a_out.println( "</tr>");
            while( rs.next())
            {
                a_out.println( "<tr>");
                for( int i = 1; i <= l_rsmd.getColumnCount(); i++)
                {
                    String l_str = rs.getString( i);
                    if(    (rs.wasNull())
                        || (l_str == ""))
                        a_out.println( "<td>&nbsp;</td>");
                    else
                        a_out.println( "<td>" + l_str + "</td>");
                }
                a_out.println( "</tr>");
            }
            a_out.println( "</table>");
            a_out.println( "</span>");
        }
        catch( java.sql.SQLException e)
        {
            int i = 0;
            do
            {
                a_out.println( "<h4>SQL Chained Exception: " + (i++) + "</h4>");
                a_out.println( "<pre>");
                a_out.dumpStackTrace( e);
                a_out.println( "</pre>");
            } while ((e = e.getNextException()) != null);
        }
        catch( wds_stream_exception e )
        {
            a_out.println( "<pre>");
            a_out.dumpStackTrace( e);
            a_out.println( "</pre>");
        }
    }

    /*
     * This will make a string CGI compatable: it can be used an a legal
     * URL argument after calling this function.
     */
    static public String escape( String l_str)
    throws java.io.UnsupportedEncodingException
    {
        return URLEncoder.encode( l_str, "UTF-8");
    }

    /*
     * This will print out an enumeration in an HTML table.
     */
    static public void printEnumeration( wds_stream a_out, Enumeration a_enum, String title)
    throws wds_stream_exception
    {
        a_out.println( "<span class=\"table-dump\">");
        a_out.println( "<table cellspacint=\"0\">");
        a_out.println( "<tr><th colspan=\"2\">" + title + ":</th></tr>");
        int l_iCount = 1;
        while( a_enum.hasMoreElements())
        {
            Object l_obj = a_enum.nextElement();
            a_out.println( "<tr><td>" + (l_iCount++) + "</td><td>" + l_obj + "</td></tr>");
        }
        a_out.println( "</table>");
        a_out.println( "</span>");
    }

    static public Vector getVectorPairs( String a_str)
    throws wds_pairs_exception
    { // SUB OPTIMAL
        Vector l_vals = split( a_str, "|");
        Vector l_vec = new Vector ();
        for( int t = 0; t < l_vals.size(); ++t)
        {
            Vector l_pair = split( (String)l_vals.get( t), "=");
            if( l_pair.size() != 2)
                throw new wds_pairs_exception( "Name value paris: Illegal Format: Use a=b|c=d");
            l_vec.add( new wds_ro_pair( (String)l_pair.get( 0), (String)l_pair.get( 1)));
        }
        return l_vec;
    }

    static public String join( Vector l_vec)
    throws wds_stream_exception
    {
        wds_sstream l_oss = new wds_sstream ();
        for( int i = 0; i < l_vec.size(); ++i)
            l_oss.print( (String)l_vec.get( i));
        return l_oss.str();
    }

    static public String join( Vector l_vec, String a_delim)
    throws wds_stream_exception
    {
        wds_sstream l_oss = new wds_sstream ();
        for( int i = 0; i < l_vec.size(); ++i)
        {
            if( i != 0)
                l_oss.print( a_delim);
            l_oss.print( (String)l_vec.get( i));
        }
        return l_oss.str();
    }

    /**
     * This is used to take the rightmost value from a delimited String.
     */
    static public String rightMost( String a_data, String a_delim)
    {
        if( a_data.indexOf( a_delim) == -1)
            return a_data;
        Vector l_vec = split( a_data, a_delim);
        return (String)l_vec.get( l_vec.size() - 1);
    }
    /*
     * This is an implementation of a generic string split function.  The input
     * is the string of data, and the delimiter used to parse it into descrete\
     * values.
     */
    static public Vector split( String l_value, String l_delimiter)
    {
        Vector v = new Vector();
        int l_iCount = 0;
        int pos;
        while(    (l_value.length() >= 0)
		       && ((pos = l_value.indexOf( l_delimiter)) != -1))
        {
        	String l_part = l_value.substring( 0, pos);
            v.addElement( l_part);
		    l_value = l_value.substring( pos + l_delimiter.length(), l_value.length());
        }

        if( l_value.length() > 0)
            v.addElement( l_value);
        else
            v.addElement( "");

        return v;
    }

    /*
     * This is a string replace function.
     * It uses a regular expressions input from the a_old parameter.  a_new
     * is not a regular expression.
     *
     */
    static public String regex_replace(String a_data, String a_old, String a_new)
    {
        return a_data.replaceAll( a_old, a_new);
    }
    
        //return a_data.replaceAll( a_old, a_new); 
    /*
     * This is a string replace function.  It uses split and then re-assembles
     * the values.
     */
    static public String replace(String a_data, String a_old, String a_new)
    {
        //return a_data.replaceAll( a_old, a_new); 
        
        Vector v = split( a_data, a_old);
        String l_str = "";
        for( int i = 0; i < v.size(); i++)
        {
            if( i != 0)
                l_str += a_new;
            l_str += (String)v.get( i);
        }
        
        return l_str;
    }

    /*
     * esq stand for "Escape Quotes".  It is used to fix database column values
     * so that they can be insert or updated in dynamic SQL strings.
     */
    static public String esq( String a_str)
    { return a_str.replaceAll( "'", "''"); }

    /*
     * esq stand for "Escape Quotes".  It is used to fix database column values
     * so that they can be insert or updated in dynamic SQL strings.
     */
    static public String esqt( String a_str)
    { return a_str.replaceAll( "\"", "&qt;"); }
    
    /**
     * This is used to escape the lessthen and greater then values
     * for display
     */
    static public String escltgt( String a_str)
    {
        String l_str = a_str.replaceAll( "<", "&lt;");
        l_str = l_str.replaceAll( ">", "&gt;");
    	return l_str;
    }

    /*
     * This will will arbitarily print an table as an HTML dump.
     */
    static public void printValueVector( wds_stream a_out, Vector a_vec, String a_name)
    throws wds_stream_exception
    {
        a_out.println( "<span class=\"table-dump\">");
        a_out.println( "<table cellspacing=\"0\">");
        a_out.println( "<tr>");
            a_out.println( "<th>" + a_name + "</th>");
        a_out.println( "</tr>");
        for( int i = 0; i < a_vec.size(); ++i)
        {
            a_out.println( "<tr>");
                String l_val = (String)a_vec.get( i);
                a_out.println( "<td>" + l_val + "</td>");
            a_out.println( "</tr>");
        }
        a_out.println( "</table>");
        a_out.println( "</span>");
    }

    /*
     * This will will arbitarily print an table as an HTML dump.
     */
    static public void printNameValueVector( wds_stream a_out, Vector a_vec, String a_name)
    throws wds_stream_exception
    {
        a_out.println( "<span class=\"table-dump\">");
        a_out.println( "<table cellspacing=\"0\">");
        a_out.println( "<tr>");
            a_out.println( "<th colspan=\"2\">" + a_name + "</th>");
        a_out.println( "</tr>");
        for( int i = 0; i < a_vec.size(); ++i)
        {
            a_out.println( "<tr>");
                wds_ro_pair l_pair = (wds_ro_pair)a_vec.get( i);
                a_out.println( "<td>" + l_pair.first() + "</td>");
                a_out.println( "<td>" + l_pair.second() + "</td>");
            a_out.println( "</tr>");
        }
        a_out.println( "</table>");
        a_out.println( "</span>");
    }
    
    public static void printVector( wds_stream l_out, Vector l_vec, String a_msg)
    throws wds_stream_exception
    {
        l_out.println( "<h3>" + a_msg + "<h3>");
        l_out.println( "<span class=\"table-dump\">");
        l_out.println( "<table cellspacing=\"0\">");
        l_out.println( "<tr>");
            l_out.println( "<th>Index</th>");
            l_out.println( "<th>Value</th>");
        l_out.println( "</tr>");
        for( int i = 0; i < l_vec.size(); ++i)
            l_out.println( "<tr>"
                         + "<td>" + i + "</td>"
                         + "<td>" + ((String)l_vec.get( i)) + "</td>"
                         + "</tr>"
                         );
            
        l_out.println( "</table>");
        l_out.println( "</span>");
    }
    
    public static Vector deDupVector( Vector l_vec)
    {
        Hashtable l_hash = new Hashtable ();
        Vector    l_dd_vec = new Vector ();
        for( int i = 0; i < l_vec.size(); ++i)
            if( !l_hash.containsKey( ((String)l_vec.get( i))))
            {
                l_hash.put( ((String)l_vec.get( i)), "");
                l_dd_vec.add( ((String)l_vec.get( i)));
            }
            
        return l_dd_vec;
    }
    
    public static Vector regExpSplit( String l_str, String l_regExp)
    {
        Vector l_skus = new Vector ();
    
        RE l_re = new RE( l_regExp);
        String[] l_s = l_re.split( l_str);
        //l_out.println( "<p>l_s.length: " + l_s.length);
        for( int l_idx = 0; l_idx < l_s.length; ++l_idx)
            l_skus.add( l_s[ l_idx]);
            
        return l_skus;            
    }

    public static void dump( wds_stream a_out, TreeMap l_map, String a_title)
    throws wds_stream_exception
    {
        a_out.println( "<span class=\"table-dump\">");
        a_out.println( "<table cellspacing=\"0\">");
        a_out.println( "<tr>");
        a_out.println( "<th colspan=\"3\">" + a_title + "</th>");
        a_out.println( "</tr>");
        a_out.println( "<tr>");
        a_out.println( "<th>Position</th>");
        a_out.println( "<th>Key</th>");
        a_out.println( "<th>Value</th>");
        a_out.println( "</tr>");
        Iterator l_i = l_map.keySet().iterator();
        int l_iCount = 0;
        while( l_i.hasNext())
        {
            String l_idx     = (String)l_i.next();
            String l_arg_val = (String)l_map.get( l_idx);
            a_out.println( "<tr>");
            a_out.println( "<td>" + l_iCount + "</td>");
            a_out.println( "<td>" + l_idx + "</td>");
            a_out.println( "<td>" + l_arg_val + "</td>");
            a_out.println( "</tr>");
            l_iCount++;
        }
        a_out.println( "</table>");
        a_out.println( "</span>");
    }
    
    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private static final String m_key = "W#%D^SRul^esD^ataApp$s";
}
