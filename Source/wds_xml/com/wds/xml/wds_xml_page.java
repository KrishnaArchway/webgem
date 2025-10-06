package com.wds.xml;


import org.apache.log4j.Logger;
import com.wds.html.*;
import com.wds.utils.*;

import java.io.IOException;
import java.io.Writer;
import java.sql.SQLException;
import java.util.Enumeration;
import java.util.Vector;
import java.util.TreeMap;
import java.util.Iterator;

import javax.servlet.jsp.JspWriter;
import javax.servlet.ServletContext;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;

import org.xml.sax.SAXException;

public class wds_xml_page extends wds_logging
{
    public wds_xml_page( javax.servlet.http.HttpSession          a_session
                       , javax.servlet.http.HttpServletRequest   a_request
                       , wds_stream                              a_out
                       , String                                  a_title)
    throws wds_stream_exception
    , ParserConfigurationException
    , SAXException
    , IOException
    , wds_xml_session_exception
    , wds_xml_exception
    , wds_properties_exception
    , SQLException
    {
        super( "com.wds.xml.wds_xml_page");
        m_session = a_session;
        m_request = a_request;
        m_out     = a_out;

        //wds_html_page.pageHeader( m_out, a_title);
        wds_html_page.printParameters( m_session, m_request, m_out);
        //if( wds_html_page.isDebug( m_request, m_session))
        //    a_out.println( "<h1>Debug On</h1>");
        String l_vars = (String)m_session.getAttribute( "setvars");
        if(    (l_vars == null)
            || (l_vars == ""))
            throw new wds_xml_session_exception( "Session Expired");
        m_xsession = new wds_xml_session ( l_vars);
        //if( wds_html_page.isDebug( m_request, m_session))
        //    m_xsession.htmlXmlOut( m_out);
    }
    public void htmlOut( Writer w)
    throws ParserConfigurationException
    , IOException
    , TransformerException
    , TransformerConfigurationException
    , wds_properties_exception
    , wds_xml_exception
    {
        wds_xml_doc l_xml = m_xsession.getDocument();
        l_xml.transform( properties().http_base() + "/xlt/wds_xml_session.xlt", w);
    }

    public final String mc_no_return_page = "NO RETURN PAGE SPECIFIED";
    
    public String nextPage( String a_session_wiz_name, String a_this_page)
    throws wds_xml_exception
    {
        Vector a_pages = wds_utils.split( (String)m_session.getAttribute( a_session_wiz_name), "|");
        return nextPage( a_pages
                       , a_this_page);
    }

    public String nextPage( Vector a_pages, String a_this_page)
    //throws wds_xml_exception
    {
        int i = 0;
        for( i = 0; i < a_pages.size(); ++i)
            if( ((String)a_pages.get( i)).toUpperCase().equals( a_this_page.toUpperCase()))
                return ( i != a_pages.size() - 1
                       ? ((String)a_pages.get( i + 1))
                       : ((String)a_pages.get( 0))
                       )
                       + "?ts=" + (new wds_dateobj ()).milliseconds()
                       ;
    
        //if( i == a_pages.size())
        //    throw new wds_xml_exception( "** UNEXPECTED: wds_xml_page::next_page cannot find " 
        //                               + a_this_page
        //                               + " in list ");
        return "action_custom_asn_sku_search.jsp"
             + "?ts=" + (new wds_dateobj ()).milliseconds()
             ;
    }

    public boolean parameterExists( String a_parm)
    { return (m_request.getParameter( a_parm) != null); }

    public String getParameter( String a_parm)
    {
        String l_str = m_request.getParameter( a_parm);
        if( l_str == null)
            return "";
        return l_str;
    }

    public String getParameterString( String a_parm)
    throws wds_xml_session_parm_exception
    {
        m_log.debug("wds_xml_page::getParameterString: begin with a_parm: " + a_parm + ".");
        if( m_request.getParameter( a_parm) == null)
            throw new wds_xml_session_parm_exception( "parameter '" + a_parm + "' was not defined.  Bad call to wds_xml_page::getParameterString");
        m_log.debug( "wds_xml_page::getParameterString: return: " + m_request.getParameter( a_parm) + ".");
        return m_request.getParameter( a_parm);
    }

    public int getParameterInt( String a_parm)
    throws wds_xml_session_parm_exception
    {
        return Integer.parseInt( getParameterString( a_parm));
    }

    public String return_this_page( String a_url_args)
    {
        if (m_request.getServletPath().length() > 1)
            return m_request.getServletPath().substring( 1, m_request.getServletPath().length()) + "?x=x" + a_url_args;

        return mc_no_return_page;
    }

    public wds_xml_session session()
    { return m_xsession; }

    public void writeSession()
    throws ParserConfigurationException
    , IOException
    , wds_xml_exception
    { m_session.setAttribute( "setvars", m_xsession.getString()); }

    public boolean isDebug()
    { return wds_html_page.isDebug( m_request, m_session); }

	public void Debug( String s )
    throws wds_stream_exception
    {
    	if( isDebug()) 
        	m_out.println( "<h3>" + s + "</h3>");	
    }

    //public String getBasePath()
    //{
    //    ServletContext l_context = m_session.getServletContext();
    //    String l_base_path = l_context.getRealPath( ".");
    //    if( l_base_path.substring( l_base_path.length() - 1, l_base_path.length()).equals( "."))
    //        return l_base_path.substring( 0, l_base_path.length() - 1);
    //
    //    return l_base_path;
    //}

    public void bottom()
    throws wds_stream_exception
    {
        //wds_html_page.pageFooter( m_out);
    }
    
    public void dump( wds_stream l_out, String a_str, Vector a_vec)
    throws wds_stream_exception
    {
        l_out.println( "<span class=\"table-dump\">");
        l_out.println( "<table border=\"2\" cellspacing=\"0\">");
        l_out.println( "<tr><th colspan=\"2\">" + a_str + "</th></tr>");
        l_out.println( "<tr><th>Name</th><th>Value</th></tr>");
        for( int i = 0; i < a_vec.size(); ++i)
        {
            wds_ro_pair l_pair = (wds_ro_pair)a_vec.get( i);
            l_out.println( "<tr><td>" + l_pair.first() + "</td><td>" + l_pair.second() + "</td></tr>");
        }
        l_out.println( "</table>");
        l_out.println( "</span>");
    }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        //ServletContext l_context = m_session.getServletContext();
        //
        //a_out.println( "contect.getRealPath( \".\"): "      + l_context.getRealPath( ".") + "<br/>");

        //a_out.println( "getBasePath(): "                    + getBasePath() + "<br/>");
        a_out.println( "getAuthType(): "                    + m_request.getAuthType() + "<br/>");
        a_out.println( "getAuthType(): "                    + m_request.getAuthType() + "<br/>");
        a_out.println( "getContextPath(): "                 + m_request.getContextPath() + "<br/>");
        a_out.println( "getMethod(): "                      + m_request.getMethod() + "<br/>");
        a_out.println( "getPathInfo(): "                    + m_request.getPathInfo() + "<br/>");
        a_out.println( "getPathTranslated(): "              + m_request.getPathTranslated() + "<br/>");
        a_out.println( "getPathTranslated2(): "             + m_request.getPathTranslated() + "<br/>");
        a_out.println( "getQueryString(): "                 + m_request.getQueryString() + "<br/>");
        a_out.println( "getRemoteUser(): "                  + m_request.getRemoteUser() + "<br/>");
        a_out.println( "getRequestedSessionId(): "          + m_request.getRequestedSessionId() + "<br/>");
        a_out.println( "getRequestURI(): "                  + m_request.getRequestURI() + "<br/>");
        a_out.println( "getRequestURL(): "                  + m_request.getRequestURL() + "<br/>");
        a_out.println( "getServletPath(): "                 + m_request.getServletPath() + "<br/>");
        a_out.println( "scriptName(): "                     + scriptName()               + "<br/>");
        a_out.println( "isRequestedSessionIdFromCookie(): " + m_request.isRequestedSessionIdFromCookie() + "<br/>");
        a_out.println( "isRequestedSessionIdFromURL(): "    + m_request.isRequestedSessionIdFromURL() + "<br/>");
        a_out.println( "isRequestedSessionIdValid(): "      + m_request.isRequestedSessionIdValid() + "<br/><br/>");
        a_out.println( "getRealPath( \".\"): "              + m_session.getServletContext().getRealPath( ".") + "<br/><br/>");

        m_xsession.dump( a_out);
    }
    
    public void bounceBackForm( String a_buttonText, String a_url)
    throws wds_stream_exception
    {
        wds_form l_form = new wds_form( m_out, "_x_y_z__p_d_q_", a_url + (a_url.indexOf( '?') == -1 ? '?' : '&') + "self=Y");
        Enumeration l_enum = m_request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name  = (String)l_enum.nextElement();
            String l_arg_value = m_request.getParameter( l_arg_name);
            l_form.add( new wds_hidden( l_form, l_arg_name, l_arg_value));
        }
        l_form.setSubmitButtonText( a_buttonText);
        l_form.m_table_class = "form-table-hide";
        l_form.render_all();
    }
    
    public static String http_base(javax.servlet.http.HttpServletRequest a_request)
    {
        String l_completeURL = a_request.getRequestURL().toString();
        Vector l_vec = wds_utils.split( l_completeURL, "/");
        return ((String)l_vec.get( 0))
             + "/"
             + ((String)l_vec.get( 1))
             + "/"
             + ((String)l_vec.get( 2));
    }

    public static String app_base(javax.servlet.http.HttpSession a_session)
    {
        return a_session.getServletContext().getRealPath( ".");
    }

    public String getRequestURI()
    { return m_request.getRequestURI(); }

    public String scriptName()
    { return wds_utils.rightMost( getRequestURI(), "/"); }

    public javax.servlet.http.HttpServletRequest request()
    { return m_request; }

    public wds_stream out()
    { return m_out; }

    /**
     * This function will potentially split two integers in a string
     * that are separated with an underscore '_' character.
     */
    public static String leadingZerosStr( String a_data, int a_size)
    {
        int l_iPosition = 0;
        if( (l_iPosition = a_data.indexOf( "_")) != -1)
            return leadingZeros( a_data.substring( 0, l_iPosition), a_size)
                 + "_" 
                 + leadingZeros( a_data.substring( l_iPosition + 1, a_data.length()), a_size);

        return leadingZeros( a_data, a_size);
    }

    /**
     * This function will add leading zeros to a string to make the string
     * a_size in width.  It will not do anything if the a_data.length() is 
     * greater then the size specified.  It will only append up to the number
     * of zeros in l_zero defined in the function.
     */
    public static String leadingZeros( String a_data, int a_size)
    {
        if(    (a_data.length() == a_size)
            || (a_data.length() > a_size))
            return a_data;
            
        if( a_size - a_data.length() > m_zeros.length())
            return m_zeros + a_data;
            
        return m_zeros.substring( 0, a_size - a_data.length()) + a_data;
    }

    //=========================================================================
    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    //=========================================================================
    protected javax.servlet.http.HttpSession          m_session;
    protected javax.servlet.http.HttpServletRequest   m_request;
    protected wds_xml_session                         m_xsession;
    protected wds_stream                              m_out;

    private static final String     m_zeros      = "0000000000000000000000000000000000000000";
}
