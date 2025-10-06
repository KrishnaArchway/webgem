package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;

//import java.util.Vector;
//import java.util.Hashtable;
//import java.util.Enumeration;
import java.util.*;

import java.sql.SQLException;

import org.apache.log4j.Logger;

/**
 * This class will manage a particular screen in a presentation.  It is used
 * as a base object of the wds_presentation class.
 *
 * @see com.wds.mde.mde_presentation
 */
public class wds_hash extends wds_logging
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
     * Default constructor.
     */
    public wds_hash()
    {
        super( "com.wds.mde.wds_hash");
    }

    public wds_hash( String a_str)
    throws wds_pairs_exception
    {
        super( "com.wds.mde.wds_hash");
        m_log.debug( "wds_hash::wds_hash: call to load_enc_delim.");
        m_log.debug( "wds_hash::wds_hash: a_str: " + a_str + ".");
        load_enc_delim( a_str);
    }

    public wds_hash( String a_param, int a_value)
    throws wds_pairs_exception
    {
        super( "com.wds.mde.wds_hash");
        add( a_param, "" + a_value);
    }

    public wds_hash( String                                l_val_prepended
                   , javax.servlet.http.HttpServletRequest request)
    {
        super( "com.wds.mde.wds_hash");
        init(l_val_prepended, request, false);
    }

    public wds_hash( String                                l_val_prepended
                   , javax.servlet.http.HttpServletRequest request
                   ,boolean a_bLoadAll)
    {
        super( "com.wds.mde.wds_hash");
        init(l_val_prepended, request, a_bLoadAll);
    }

    public void init ( String                                l_val_prepended
                     , javax.servlet.http.HttpServletRequest request
                     , boolean                               a_bLoadAll)
    {
        m_log.debug( "wds_hash::wds_hash: (prepend, request)");
        Enumeration l_enum = request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name = (String)l_enum.nextElement();
            if(    (l_arg_name.length() > l_val_prepended.length())
                && (l_arg_name.substring( 0, l_val_prepended.length()).equals( l_val_prepended)))
            {
                String l_element_name = l_arg_name.substring( l_val_prepended.length()
                                                            , l_arg_name.length()).toUpperCase();
                m_log.debug( "wds_hash::wds_hash: l_element_name: " + l_element_name);

                String l_element_val = request.getParameter( l_arg_name);
                m_log.debug( "wds_hash::wds_hash: l_element_val: " + l_element_val);

                String l_element_ival = request.getParameter( "I_" + l_arg_name);
                if( l_element_ival == null)
                    l_element_ival = "";
                m_log.debug( "wds_hash::wds_hash: l_element_ival: " + l_element_ival);

                if (!a_bLoadAll)  // this was old way, loads only elements which have changed
                {
                   if(    (!l_element_val.equals( l_element_ival))
                       && (    (!l_element_val.equals( wds_form.f_null_option))
                            || (!l_element_ival.equals( ""))))
                   {
                       m_log.debug( "mde_action_grid_response::excute_page: l_element_name, val: " + l_element_name + ", " + l_element_val);
                       add( l_element_name, l_element_val);
                   }
                } // end load only changers
                else // new way, loads not changed elements, but not when wds_form.f_null_option or ""
                {
                   if(    (    (!l_element_val.equals( wds_form.f_null_option))
                            || (!l_element_ival.equals( ""))))
                   {
                       m_log.debug( "mde_action_grid_response::execute_page:load all: l_element_name, val: " + l_element_name + ", " + l_element_val);
                       add( l_element_name, l_element_val);
                   }
                }  // end add not changed elements
            }
        }
    }


    public wds_hash( javax.servlet.http.HttpServletRequest request)
    {
        super( "com.wds.mde.wds_hash");
        m_bIsRequest = true;
        m_log.debug( "wds_hash::wds_hash: (request)");
        Enumeration l_enum = request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name = (String)l_enum.nextElement();
            String l_arg_val  = request.getParameter( l_arg_name);
            add( l_arg_name, l_arg_val);
        }
    }

    public wds_hash( wds_query a_query)
    {
        super( "com.wds.mde.wds_hash");
        m_log.debug( "wds_hash::wds_hash: (wds_query)");
        for( int i = 0; i < a_query.num_rows(); ++i)
        {
            m_log.debug( "wds_hash::wds_hash: [ " + i + "]:" + a_query.col( i, 0).getString());
            add( a_query.col( i, 0).getString().toUpperCase()
               , a_query.col( i, 1).isNull()
                 ? ""
                 : a_query.col( i, 1).getString());
        }
    }

    public void load_delim( String a_str)
    throws wds_pairs_exception
    { // SUB OPTIMAL
        //m_log.debug( "wds_hash::load_delim: enter with string: " + a_str + ".");
        if( a_str.length() != 0)
        {
            //m_log.debug( "wds_hash::load_delim: [" + a_str + "]");
            Vector l_pairs = wds_utils.split( a_str, "|");
            for( int i = 0; i < l_pairs.size(); ++i)
            {
                Vector l_pair = wds_utils.split( (String)(l_pairs.get( i)), "=");
                if( l_pair.size() != 2)
                    throw new wds_pairs_exception ("Bad Static Data for wds_hash::load_delim");
                //m_log.debug( "wds_hash::load_delim: name=" + (String)(l_pair.get( 0)) + " value=" + (String)(l_pair.get( 1)));
                add( ((String)(l_pair.get( 0))).toUpperCase(), (String)(l_pair.get( 1)));
            }
        }
    }

    public void load_enc_delim( String a_str)
    throws wds_pairs_exception
    {
        m_log.debug( "wds_hash::load_enc_delim");
        load_delim( wds_utils.decrypt( a_str));
    }

    public void change( String a_name, String a_new_val)
    {
        m_hash.remove( a_name);
        add( a_name, a_new_val);
    }

    public void add( String a_name)
    { m_hash.put( a_name, ""); }

    public void add( String a_name, String a_val)
    { m_hash.put( a_name, a_val); }

    public boolean exists( String a_name)
    { return m_hash.containsKey( a_name); }

    public String get( String a_name)
    { return (String)m_hash.get( a_name); }

    public String getParameter( String a_name)
    { return (String)m_hash.get( a_name); }

    public Enumeration keys()
    { return m_hash.keys(); }

    public Enumeration sorted_keys()
    {
        Enumeration l_unsorted_keys = m_hash.keys();
        List l_keys = Collections.list( l_unsorted_keys);
        Collections.sort( l_keys);
        Enumeration l_sortedEnumeration = Collections.enumeration( l_keys);
        return l_sortedEnumeration;
        //return m_hash.keys();
    }

    public int getSingleInt( String a_name)
    throws wds_formating_exception
    {
        String l_strVal = (String)m_hash.get( a_name);
        return ( l_strVal == null
               ? 0
               : Integer.parseInt( l_strVal)
               );
    }

    public String htmlDump()
    throws wds_stream_exception
    {
        return htmlDump ("wds_hash dump");
    }

    public String htmlDump( String l_str)
    throws wds_stream_exception
    {
        wds_stream l_tmps = new wds_sstream ();
        l_tmps.println( "<h3>" + l_str + "</h3>");
        dump( l_tmps);
        return l_tmps.str();
    }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        dump( a_out, "");
    }

    public void dump( wds_stream a_out, String a_title)
    throws wds_stream_exception
    {
        Enumeration l_enum = sorted_keys();
        a_out.println( "<div class=\"table-dump\">");
        a_out.println( "<table cellspacing=\"0\">");
        a_out.println( "<tr><th colspan=\"2\">"
                     + ( a_title.length() > 0
                       ? a_title + " : "
                       : "")
                     + m_hash.size() + " items</th></tr>");
        while( l_enum.hasMoreElements())
        {
            String l_name = (String)l_enum.nextElement();
            a_out.println( "<tr><td>" + l_name + "</td><td>" + get( l_name) + "</td></tr>");
        }
        a_out.println( "</table>");
        a_out.println( "</div>");
    }

    public void debugDump( String l_title)
    throws wds_stream_exception
    {
        Enumeration l_enum = sorted_keys();
        m_log.debug( "wds_hash::debug: HASH DUMP: " + l_title);
        while( l_enum.hasMoreElements())
            m_log.debug( "wds_hash::debug: HASH DUMP: " + (String)l_enum.nextElement());
    }

    public int size()
    { return m_hash.size(); }

    public String pack ()
    throws wds_stream_exception
    {
        Enumeration l_enum = keys();
        int l_iCount = 0;
        wds_sstream l_oss = new wds_sstream ();
        while( l_enum.hasMoreElements())
        {
            if( l_iCount != 0)
                l_oss.print( "|");
            String l_name = (String)l_enum.nextElement();
            l_oss.print( l_name);
            l_oss.print( "=");
            l_oss.print( get( l_name));
            l_iCount++;
        }
        return l_oss.str();
    }

    public String encrypt ()
    throws wds_stream_exception
    {
        return wds_utils.encrypt( pack());
    }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private Hashtable m_hash = new Hashtable ();
    private boolean   m_bIsRequest = false;
}
