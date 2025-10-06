package com.wds.html;


import com.wds.utils.*;
import java.util.Enumeration;
import java.util.Vector;
import java.util.TreeMap;
import java.io.File;
import java.io.FileOutputStream;
import javax.servlet.ServletContext;
import javax.servlet.jsp.JspWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import java.io.IOException;


/**
 * This is a collection of functions used to supplement JSP files
 * implementation by encapsualating common operations between them.
 */
public class wds_html_page
{
    //public static String getBasePath( javax.servlet.http.HttpSession session)
    //{
    //    ServletContext l_context = session.getServletContext();
    //    String l_base_path = l_context.getRealPath( ".");
    //    if( l_base_path.substring( l_base_path.length() - 1, l_base_path.length()).equals( "."))
    //        l_base_path = l_base_path.substring( 0, l_base_path.length() - 1);
    //
    //    return l_base_path;
    //}

    /**
     * Using this at the top of the page will set the "debug" session variable.
     * Use is as a query parameter.  e.i.:
     *
     * .php?d17934862=Y
     * .php?var1=are&d17934862=N
     *
     * When you turn this on, debug will be on for the duration of the session
     * (and thus the session varaible) "debug".
     *
     * @param  request  The HTTP request submitted to render this JSP page.
     * @param  session  The session object of the JSP page.
     * @return <b>true</b> if we are running in <b>debug</b> mode, or false otherwise.
     */
    //public static boolean isDebug( javax.servlet.http.HttpServletRequest  request
    //                             , javax.servlet.http.HttpSession         session
    //                             , wds_properties_interface               a_properties)
    //{
    //    if( !wds_logging.isPropertiesSet())
    //        wds_logging.set_properties( a_properties);
    //    return isDebug( request, session);
    //}


    /**
     * Using this at the top of the page will set the "debug" session variable.
     * Use is as a query parameter.  e.i.:
     *
     * .php?d17934862=Y
     * .php?var1=are&d17934862=N
     *
     * When you turn this on, debug will be on for the duration of the session
     * (and thus the session varaible) "debug".
     *
     * @param  request  The HTTP request submitted to render this JSP page.
     * @param  session  The session object of the JSP page.
     * @return <b>true</b> if we are running in <b>debug</b> mode, or false otherwise.
     */
    public static boolean isDebug( javax.servlet.http.HttpServletRequest  request
                                 , javax.servlet.http.HttpSession         session)
    {
        if( request.getParameter( "d17934862") != null)
        {
            session.setAttribute( "debug", request.getParameter( "d17934862"));
            return request.getParameter( "d17934862").equals( "Y");
        }

        if( session.getAttribute( "debug") == null)
            return false;

        return session.getAttribute( "debug").equals( "Y");
    }


    /**
     * A quick little helper function to make a single string into a string
     * array of length one.
     * @param s The single string that we want to initialize the array of 1 with.
     * @return The String array of size one containing the argument in the array's first (0th) position.
     */
    public static String[] makeStrArray( String s)
    {
    	String[]ids = new String[1];
        ids[0] = s;
        return ids;
    }

    /**
     * This is used to forward a URL to another page.  If debug is turned on,
     * then it will present a link instead, without anctually forwarding the
     * page.
     * <p>
     * Please note that this function will have different behavior weather being
     * run in debug vs non-debug mode.  In debug, rather then actually forwarding,
     * it will instead give an anchor tag with the name of the page that we are
     * forwarding as the content and URL of the anchor.  That was we can see what
     * forwarding is going on when we run in debug mode.
     *
     * @param session   The session of the calling JSP page.
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param response  The HttpServletResponse object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @param url       The URL that we are forwarding to.
     * @see   wds_stream
     * @see   HttpSession
     * @see   HttpServletRequest
     * @see   HttpServletResponse
     */
    public static void reportPopup( javax.servlet.http.HttpSession          session
                                  , javax.servlet.http.HttpServletRequest   request
                                  , javax.servlet.http.HttpServletResponse  response
                                  , com.wds.utils.wds_stream                out
                                  , String                                  url)
                                  throws com.wds.utils.wds_stream_exception
                                  , IOException
    {
        String l_url = url;
        if( isDebug( request, session))
            out.println( "<a href=\"\" onClick=\"openReportWindow( '" + l_url + "'); return false;\">" + l_url + "</a>");
        else
        {
            out.println( "<script language=\"JavaScript\">");
            out.println( "openReportWindow( '" + l_url + "');");
            out.println( "history.go( -1);");
            out.println( "</script>");
        }
    }

    /**
     * This is used to forward a URL to another page.  If debug is turned on,
     * then it will present a link instead, without anctually forwarding the
     * page.
     * <p>
     * Please note that this function will have different behavior weather being
     * run in debug vs non-debug mode.  In debug, rather then actually forwarding,
     * it will instead give an anchor tag with the name of the page that we are
     * forwarding as the content and URL of the anchor.  That was we can see what
     * forwarding is going on when we run in debug mode.
     *
     * @param session   The session of the calling JSP page.
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param response  The HttpServletResponse object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @param url       The URL that we are forwarding to.
     * @see   wds_stream
     * @see   HttpSession
     * @see   HttpServletRequest
     * @see   HttpServletResponse
     */
    public static void forwardRawURL( javax.servlet.http.HttpSession          session
                                    , javax.servlet.http.HttpServletRequest   request
                                    , javax.servlet.http.HttpServletResponse  response
                                    , com.wds.utils.wds_stream                out
                                    , String                                  url)
                                    throws com.wds.utils.wds_stream_exception
                                    , IOException
    {
        String l_url = url;
        if( isDebug( request, session))
            out.println( "<a href=\"" + l_url + "\">" + l_url + "</a>");
        else
            response.sendRedirect( response.encodeURL( l_url));
    }

    /**
     * This is used to forward a URL to another page.  If debug is turned on,
     * then it will present a link instead, without anctually forwarding the
     * page.
     * <p>
     * Please note that this function will have different behavior weather being
     * run in debug vs non-debug mode.  In debug, rather then actually forwarding,
     * it will instead give an anchor tag with the name of the page that we are
     * forwarding as the content and URL of the anchor.  That was we can see what
     * forwarding is going on when we run in debug mode.
     *
     * @param session   The session of the calling JSP page.
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param response  The HttpServletResponse object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @param url       The URL that we are forwarding to.
     * @see   wds_stream
     * @see   HttpSession
     * @see   HttpServletRequest
     * @see   HttpServletResponse
     */
    public static void forwardURL( javax.servlet.http.HttpSession          session
                                 , javax.servlet.http.HttpServletRequest   request
                                 , javax.servlet.http.HttpServletResponse  response
                                 , JspWriter                               a_out
                                 , String                                  url)
                                 throws com.wds.utils.wds_stream_exception
                                 , wds_form_exception
    {
        wds_jspstream out = new wds_jspstream (a_out);
        String l_url = url
                     + (url.indexOf( "?") == -1 ? "?" : "&")
                     + "txxxxx="
                     + (new java.util.Date()).getTime();
        if( isDebug( request, session))
        {
            out.println( "<a href=\"" + l_url + "\">" + l_url + "</a>");
        }
        else
        {
            try
            {
                RequestDispatcher rd = request.getRequestDispatcher(url); 
                rd.forward( request, response);
            }
            catch( ServletException se)
            {
                throw new wds_form_exception( "wds_html_page encountered ServletException: " + se.getMessage() + " for URL:" + url);  
            }
            catch( IOException ioe)
            {
                throw new wds_form_exception( "wds_html_page encountered IOException: " + ioe.getMessage() + " for URL:" + url);  
            }
        }
    }

    public static void clientSideTimedRedirect( wds_stream a_out, String l_url, int a_time) // a_time in seconds
    throws wds_stream_exception
    {
        a_out.println( "<script language=\"JavaScript\">");
        a_out.println( "setTimeout( \"location.href='" + l_url + "'\", " + (a_time * 1000) + ");");
        a_out.println( "</script>");
    }
    /**
     * This is used to forward a URL to another page.  If debug is turned on,
     * then it will present a link instead, without anctually forwarding the
     * page.
     * <p>
     * Please note that this function will have different behavior weather being
     * run in debug vs non-debug mode.  In debug, rather then actually forwarding,
     * it will instead give an anchor tag with the name of the page that we are
     * forwarding as the content and URL of the anchor.  That was we can see what
     * forwarding is going on when we run in debug mode.
     *
     * @param session   The session of the calling JSP page.
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param response  The HttpServletResponse object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @param url       The URL that we are forwarding to.
     * @see   wds_stream
     * @see   HttpSession
     * @see   HttpServletRequest
     * @see   HttpServletResponse
     */
    public static void redirectURL( javax.servlet.http.HttpSession          session
                                  , javax.servlet.http.HttpServletRequest   request
                                  , javax.servlet.http.HttpServletResponse  response
                                  , com.wds.utils.wds_stream                out
                                  , String                                  url)
                                  throws IOException
                                  , com.wds.utils.wds_stream_exception
    {
        String l_url = url
                     + (url.indexOf( "?") == -1 ? "?" : "&")
                     + "txxxxx="
                     + (new java.util.Date()).getTime();
        if( isDebug( request, session))
        {
            out.println( "<a href=\"" + l_url + "\">" + l_url + "</a>");
        }
        else
        {
            response.sendRedirect( l_url);
        }
    }


    /**
     * Show any errors in the request on a styled span class.
     *
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @see   wds_stream
     * @see   HttpServletRequest
     */
    public static void showErrors( javax.servlet.http.HttpServletRequest  request
                                 , com.wds.utils.wds_stream            out)
                                 throws com.wds.utils.wds_stream_exception
    {
        String errorText = (String)request.getParameter( "err" );

        if(    (errorText != null)
            && (errorText.trim().length() > 0))
        {
            out.println( "<span class=\"error-text\">\n");
            out.println( errorText);
            //out.println( "<br/>");
            //out.println( "Please Try Again!");
            out.println( "</span>\n");
            //out.println( "<br/>");
        }
    }

    /**
     * Show any messages in the request on a styled span class.
     *
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @see   wds_stream
     * @see   HttpServletRequest
     */
    public static void showMessages( javax.servlet.http.HttpServletRequest  request
                                   , com.wds.utils.wds_stream            out)
                                   throws com.wds.utils.wds_stream_exception
    {
        String msgText = (String)request.getParameter( "msg" );

        if(    (msgText != null)
            && (msgText.trim().length() > 0))
        {
            out.println( "<span class=\"message-text\">\n");
            out.println( msgText);
            out.println( "</span>\n");
            out.println( "<br/>\n");
        }
    }

    /**
     * This is used to format a string in an <b>HTML &lt;table&gt;</b> cell.
     *
     * @param s The string that we want to write in the cell
     * @return &amp;nbsp; if the String is null or blank else the value of the
     *         string.
     */
    public static String fmt_HTMLCell( String s)
    {
        if( s == null)
            return "&nbsp;";
        if( s.trim().equals( ""))
            return "&nbsp;";
        return s;
    }

    /**
     * This is used to format a phone number or 10 digits to a more appealing
     * visual representation of the value.
     *
     * @param  s  The string containing the (hopefully) 10 digit nubmer that we want to format for presentation.
     * @return    The formatted phone number.
     */
    public static String fmt_PhoneNumber( String s)
    {
        if( s == null)
            return "";

        if( s.trim().equals( ""))
            return "";

        if( s.length() != 10)
            return "PHLEN OFF (" + s.length() + ")";

        return "("
             + s.substring( 0, 3)
             + ") "
             + s.substring( 3, 6)
             + "-"
             + s.substring( 6, 10);
    }

    /**
     * This will print all of the request.getParameters that are defined on this
     * processing page.
     *
     * @param session   The session of the calling JSP page.
     * @param request   The HttpServletRequest object of the calling JSP page.
     * @param out       The JspWrier object or HTML output stream of the calling JSP page.
     * @see   wds_stream
     * @see   HttpSession
     * @see   HttpServletRequest
     */
    public static void printParameters( javax.servlet.http.HttpSession         session
                                      , javax.servlet.http.HttpServletRequest  request
                                      , com.wds.utils.wds_stream            out)
    throws com.wds.utils.wds_stream_exception
    {
        if( isDebug( request, session))
        {
            TreeMap l_map = new TreeMap ();
            Enumeration l_enum = request.getParameterNames();
            for(; l_enum.hasMoreElements();)
            {
                String l_arg_name = (String)l_enum.nextElement();
                l_map.put( l_arg_name, request.getParameter( l_arg_name));
            }
            wds_utils.dump( out, l_map, "Page Variables");
            
            //Enumeration l_enum = request.getParameterNames();
            //out.println( "<table cellspacing=\"0\" border=\"1\">");
            //for(
            //   ; l_enum.hasMoreElements()
            //   ;
            //   )
            //{
            //    String l_arg_name = (String)l_enum.nextElement();
            //    out.println( "<tr><th>" + l_arg_name + "</th><td>" + request.getParameter( l_arg_name) + "</td></tr>");
            //}
            //out.println( "</table>");
        }
    }

    /**
     * This will return the file path for the given supplied script path.
     *
     * @param  a_scriptPath   The scipt fully qualified file path.
     * @return                The fully qualified images path for the web application.
     */
    //public static String getBasePath( String a_scriptPath)
    //{
    //    Vector l_vec = wds_utils.split( a_scriptPath, File.separator);
    //    String l_img_path = "";
    //    if( l_vec.size() > 2)
    //    {
    //        l_img_path = (String)l_vec.get( 0);
    //        for( int i = 1; i < l_vec.size() - 2; i++)
    //            l_img_path += File.separator + (String)l_vec.get( i);
    //        return l_img_path;
    //    }
    //
    //    return "";
    //}

    public static void pageFooter( com.wds.utils.wds_stream a_out)
    throws wds_stream_exception
    {
        a_out.println( "</body>");
        a_out.println( "</html>");
    }

    public static void pageHeader( com.wds.utils.wds_stream a_out
                                 , String                      a_title)
    throws wds_stream_exception
    {
        a_out.println( "<html>");
        a_out.println( "<head>");
        a_out.println( "<title>" + a_title + "</title>");
        a_out.println( "<link rel=\"stylesheet\" type=\"text/css\" href=\"styles/styles.css\"/>");
        a_out.println( "<script language=\"JavaScript\" src=\"csjs/client.js\"></script>");
        a_out.println( "<script language=\"JavaScript\" src=\"csjs/wds_dhtml.js\"></script>");
        a_out.println( "</head>");
        a_out.println( "<body>");
    }
}
