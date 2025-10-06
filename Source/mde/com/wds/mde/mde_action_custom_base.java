package com.wds.mde;

//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;
import java.util.Vector;

// Servlet Stuff
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.jsp.JspWriter;

// Exceptions
import java.sql.SQLException;
import java.io.IOException;
import java.io.Writer;
import java.io.ByteArrayInputStream;
import java.lang.ClassNotFoundException;
import org.xml.sax.SAXException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;


/**
 * This class is used as a base class that is common to all mde_action_custom* classes.
 * It will provide services that are common to all of them.  Its main function
 * is to provide the execution scope with respect to exception handling, and
 * to devide that process into manageable member functions.
 *
 * This class will provide the JSP execution and it's output will be accumulated
 * in the passed in JspWriter class passed into it's constructor.
 */
public class mde_action_custom_base
extends wds_logging
{
    /**
     * This class is designed to hold a reference to all of the JSP
     * page objects that will be needed to render the action HTML
     * response.
     *
     * @see javax.servlet.http.HttpSession
     * @see javax.servlet.http.HttpRequest
     * @see javax.servlet.http.HttpServletResponse
     * @see javax.servlet.http.JspWriter
     */
    public mde_action_custom_base( HttpSession          a_session
                                 , HttpServletRequest   a_request
                                 , HttpServletResponse  a_response
                                 , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( "wds.com.mde.mde_action_base");
        m_session         = a_session;
        m_request         = a_request;
        m_response        = a_response;
        m_jspw            = a_out;
    }

    public void execute()
    throws wds_xml_session_exception
    , wds_xml_exception
    , wds_xml_properties_exception
    , wds_properties_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    , ParserConfigurationException
    , SAXException
    , IOException
    , ClassNotFoundException
    , mde_select_exception
    {
        try
        {
            m_out = new mde_skinstream (m_jspw, " multi_form=\"Y\" ");

            //=============================================================================
            // Page Header
            //=============================================================================
            m_page = new wds_xml_parm_page (m_session, m_request, m_out, "Show Data");
            m_page.isDebug();
            if( m_page.isDebug()) m_page.dump( m_out);
            m_db = new mde_custom_page (m_page, m_out);
            if( m_page.isDebug()) m_out.print( "<h3>CP0a</h3>");

            execute_action();

            m_page.bottom();
            m_out.add_skin( m_page.session());
        }
        catch( wds_xml_session_exception e)
        {
            m_out.println( "<h2>Session Terminated</h2>");
            wds_html_page.clientSideTimedRedirect( m_out, mde_action_base.m_logon_page, 2);
            //m_out.println( "<p>If you are not redirected to the logon page, click <a href=\"" + mde_action_base.m_logon_page + "\">here</a>.</p>");
            if( wds_properties.GetProperties().show_unknown_exceptions())
            {
                m_out.println( "<h2>wds_xml_session_exception</h2>");
                m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                m_out.println( "<pre>");
                m_out.dumpStackTrace( e);
                m_out.println( "</pre>");
            }
            m_out.add_skin();
        }
        catch( Exception e)
        {
            m_out.println( "<h2>System Error</h2>");
            m_out.println( "<div class=\"known-exception-text\">"
                         + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                         + "</div>");
            if( wds_properties.GetProperties().show_unknown_exceptions())
            {
                m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                m_out.println( "<pre>");
                m_out.dumpStackTrace( e);
                m_out.println( "</pre>");
            }
            m_out.add_skin();
            wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
        }
        finally
        {
            if( m_db != null)
                m_db.close();
        }
    }

    public void execute_action()
    throws wds_stream_exception
    , wds_oracle_exception
    , wds_xml_session_parm_exception
    , wds_xml_session_exception
    , wds_xml_exception
    , ParserConfigurationException
    , SAXException
    , IOException
    , SQLException
    , wds_properties_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    , mde_select_exception
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    {
        throw new mde_grid_exception ("** UNEXPECTED: You need to derrive mde_action_custom_base::execute_action");
    }

    protected HttpSession          m_session;
    protected HttpServletRequest   m_request;
    protected HttpServletResponse  m_response;
    protected JspWriter            m_jspw;

    protected mde_skinstream       m_out  = null;
    protected mde_custom_page      m_db   = null;
    protected wds_xml_parm_page    m_page = null;
    protected wds_dateobj          m_now  = new wds_dateobj ();
}