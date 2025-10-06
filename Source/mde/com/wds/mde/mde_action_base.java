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
 * This class is used as a base class that is common to all mde_action* classes.
 * It will provide services that are common to all of them.  Its main function
 * is to provide the execution scope with respect to exception handling, and
 * to devide that process into manageable member functions.
 *
 * This class will provide the JSP execution and it's output will be accumulated
 * in the passed in JspWriter class passed into it's constructor.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_base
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
     
    private boolean m_bUseSkin = true;
    
    public void printSaveMsg()
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    {
        if( m_page.parameterExists( wds_form.m_save_msg_parm_name))
        {
            m_out.println( "<div class=\"action-add-response-success-text\">");
            m_out.println( m_page.getParameterString( wds_form.m_save_msg_parm_name));
            m_out.println( "</div>");
        }            
    }

    public mde_action_base( HttpSession          a_session
                          , HttpServletRequest   a_request
                          , HttpServletResponse  a_response
                          , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( "wds.com.mde.mde_action_base");
        m_session         = a_session;
        m_request         = a_request;
        m_response        = a_response;
        m_grid_stylesheet = properties().http_base() + "/xlt/action_grid_request.xlt";

        if( m_bUseSkin)
        {
            m_jspw       = a_out;
            wds_sstream l_out = new wds_sstream ();
            m_out        = l_out;
            //m_out        = new wds_jspstream (a_out);
            m_out_writer = l_out.getWriter();
        }
        else
        {
            m_jspw       = a_out;
            m_out        = new wds_jspstream (a_out);
            m_out_writer = m_jspw;
        }
    }
    
    /**
     * This function returns the skin_dir defined as a session variable.
     */
    public String getSkinDir()
    throws wds_stream_exception
    {
        if( m_page == null)
        {
            String l_default_skin_dir = "wg_main";
            try
            {
                l_default_skin_dir = wds_properties.GetProperties().default_skin_dir();
            }
            catch( Exception e)
            {
            }
            return l_default_skin_dir;
        }
                    
        return m_page.session().getValue( "skin_dir");
    }

    /**
     * This is the man function used to execute an action.  It contains the
     * try catch block for the JSP page that is begin executed.
     *
     * @see com.wds.xml.wds_xml_properties
     * @see com.wds.mde.wds_xml_session_exception
     */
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
        //wds_xml_properties.initialize( m_session);
        wds_html_page.isDebug( m_request, m_session);

        // Pessimistic policy
        boolean l_bNoErrors       = false;
        boolean l_bCDATA          = false;
        boolean l_bSkinSuccessful = false;
        try
        {
            if( m_bUseSkin)
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 1: " + m_now.elapsed());
                m_out.println( "<html_doc "
                             + "logged=\"yes\" "
                             + "menupid=\"" + properties().menu_presentation_id() + "\" " 
                           //+ ("win_id=\"" + m_page.session().getValue( "win_ie") + "\" ")
                             +  m_extra_attributes.str() 
                             + " >");
                m_out.println( "<html_content>");
                m_out.println( "<![CDATA[");
                m_log.debug( "mde_action_base::execute: Checkpoint 2: " + m_now.elapsed());
            }
            
            execute_action();
            
            if( m_bUseSkin)
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 3: " + m_now.elapsed());
                m_out.println( "]]>");
                m_out.println( "</html_content>");
                
                // Print out the attributes
                m_out.println( strAttributesTag());
                
                m_out.println( "</html_doc>");
                m_log.debug( "mde_action_base::execute: Checkpoint 4: " + m_now.elapsed());
                l_bCDATA = true;

                try
                {
                    m_log.debug( "mde_action_base::execute: Creating XML doc");
                    m_log.debug( "mde_action_base::execute: Creating XML doc (FCS)");
                    
                    //=========================================================
                    // A fix for the nasty SYN character issue that was 
                    // breaking the stylesheets.
                    //
                    // old code:
                    //    wds_xml_doc l_xml_html_doc = new wds_xml_doc( m_out);
                    //========================================================= 
                    ByteArrayInputStream  l_bais = new ByteArrayInputStream (m_out.str().replace( (char)0x16, (char)0x3f).getBytes());
                    wds_xml_doc l_xml_html_doc = new wds_xml_doc( l_bais);

                    m_log.debug( "mde_action_base::execute: transforming");
                    
                    //m_log.debug( "------------ XML DUMP ---------------\n\n" + m_out.str());
                    
                    l_xml_html_doc.transform( properties().http_base() + "/skins/" + getSkinDir() + "/index.xlt", m_jspw);
                    m_log.debug( "mde_action_base::execute: after transform");
                    l_bSkinSuccessful = true;
                    m_log.debug( "mde_action_base::execute: after set success true");
                }
                catch( Exception e)
                {
                    m_log.debug( "mde_action_base::execute: ** STYLESHEET DATA ERROR: " + e.getMessage());
                    m_jspw.println( "<h1>STYLESHEET DATA ERROR</h1><p>" + e.getMessage() + "\n\n");
                    
                    //wds_htmlstream l_html = new wds_htmlstream();
                    //l_html.println( "<h1>ERROR CREATING SKIN</h1>\n\n");
                    //l_html.print( m_out.str());
                    //m_jspw.print( l_html.str());
                }
            }

            l_bNoErrors = true;
        }
        catch( wds_xml_session_exception e)
        {
            m_log.debug( "mde_action_base::execute: Checkpoint 5: " + m_now.elapsed());
            wds_html_page.clientSideTimedRedirect( m_out, m_logon_page, 2);
            m_out.println( "<h2>Session Terminated</h2>");
            //m_out.println( "<p>If you are not redirected to the logon page, click <a href=\"" + m_logon_page + "\">here</a>.</p>");
            if( wds_properties.GetProperties().show_unknown_exceptions())
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 6: " + m_now.elapsed());
                m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                m_out.println( "<pre>");
                m_out.dumpStackTrace( e);
                m_out.println( "</pre>");
            }
            if( !l_bCDATA)
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 7: " + m_now.elapsed());
                m_out.println( "]]>");
                m_out.println( "</html_content>");
            
                // Print out the attributes
                m_out.println( strAttributesTag());

                m_out.println( "</html_doc>");
            }
            try
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 8: " + m_now.elapsed());
                m_log.debug( "mde_action_base::execute: Creating XML doc: (excp1):");
                wds_xml_doc l_xml_html_doc = new wds_xml_doc( m_out);
                m_log.debug( "mde_action_base::execute: transforming");
                l_xml_html_doc.transform( properties().http_base() + "/skins/" + getSkinDir() + "/index.xlt", m_jspw);
                m_log.debug( "mde_action_base::execute: end transforming");
            }
            catch( Exception e2)
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 9: " + m_now.elapsed());
                m_log.debug( "mde_action_base::execute: in exception e2");
                wds_htmlstream l_html = new wds_htmlstream();
                l_html.println( "<h1>ERROR CREATING SKIN FOR SESSION EXPIRING</h1>\n\n");
                
                m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                m_out.println( "<pre>");
                m_out.dumpStackTrace( e);
                m_out.println( "</pre>");
                
                l_html.print( m_out.str());
                m_jspw.print( l_html.str());
                String l_excMessage = wds_properties.GetProperties().process_exception_email( e, "action_base: session exception exception");
                m_log.debug( l_excMessage);
            }
            m_log.debug( "mde_action_base::execute: Checkpoint 10: " + m_now.elapsed());
            //wds_html_page.forwardURL( m_session, m_request, m_response, m_jspw, m_logon_page);
            //wds_html_page.forwardRawURL( m_session, m_request, m_response, m_out, m_logon_page);
        }
        catch( Exception e)
        {
            m_log.debug( "mde_action_base::execute: Checkpoint 11: " + m_now.elapsed());
            m_log.debug( "------------------------------------------------------------------------");
            m_log.debug( "-- GENERAL EXCEPTION ENCOUNTERED: " + m_now.elapsed());
            m_log.debug( "------------------------------------------------------------------------");
            m_log.debug( " ");
            m_log.debug( "msg: " + e.getMessage());
            //debug( "\n------------ XML page so far ---------------\n" + m_out.str());
            m_log.debug( "mde_action_base::execute: in exception e");
            
            mde_error_handling l_mde_error_handling = null;
            if(    wds_properties.GetProperties().show_unknown_exceptions()
                || (m_scrn == null))
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 12: " + m_now.elapsed());
                m_out.println( "<h2>Processing Message</h2>");
                if( wds_properties.GetProperties().show_unknown_exceptions())
                {
                    l_mde_error_handling = m_scrn.process_error( e.getMessage());
                    m_log.debug( "mde_action_base::execute: Checkpoint 13: " + m_now.elapsed());
                    m_out.println( "<div class=\"known-exception-text\">"
                                 + (m_scrn == null ? "m_scrn == null" : l_mde_error_handling.output_error_text())
                                 + "</div>");
                    m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
                    m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                    m_out.println( "<pre>");
                    m_out.dumpStackTrace( e);
                    m_out.println( "</pre>");
                }
            }
            else
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 14: " + m_now.elapsed());
                m_out.println( "<h2>Processing Message</h2>");
                l_mde_error_handling = m_scrn.process_error( e.getMessage());
                m_out.println( "<div class=\"known-exception-text\">"
                             + l_mde_error_handling.output_error_text()
                             + "</div>");
                m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
            }
            if( !l_bCDATA)
            {
                m_log.debug( "mde_action_base::execute: Checkpoint 15: " + m_now.elapsed());
                m_out.println( "]]>");
                m_out.println( "</html_content>");
                
                // Print out the attributes
                m_out.println( strAttributesTag());

                m_out.println( "</html_doc>");
            }
            if(    (l_mde_error_handling == null)
                || (l_mde_error_handling.email_flag().equals("Y")))
            {
                String l_excMessage = wds_properties.GetProperties().process_exception_email( e, "action_base: exception");
                m_log.debug( "mde_action_base::execute: Checkpoint 16: " + m_now.elapsed());
                m_log.debug( l_excMessage);
            }
            try
            {
                m_log.debug( "mde_action_base::execute: Creating XML doc: (excp2):");
                //debug( "\n------------ XML page so far ---------------\n" + m_out.str());
                wds_xml_doc l_xml_html_doc = new wds_xml_doc( m_out);
                m_log.debug( "mde_action_base::execute: transforming");
                l_xml_html_doc.transform( properties().http_base() + "/skins/" + getSkinDir() + "/index.xlt", m_jspw);
                m_log.debug( "mde_action_base::execute: end transforming");
            }
            catch( Exception e2)
            {
                m_log.debug( "mde_action_base::execute: in exception e2a");
                wds_htmlstream l_html = new wds_htmlstream();
                l_html.println( "<h1>ERROR CREATING SKIN FOR GENERAL EXCEPTION HANDLER</h1>\n\n");

                m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                m_out.println( "<pre>");
                m_out.dumpStackTrace( e);
                m_out.println( "</pre>");

                l_html.print( m_out.str());
                m_jspw.print( l_html.str());
                String l_msg = wds_properties.GetProperties().process_exception_email( e, "action_base: exception exception");
                m_log.debug( l_msg);
            }
        }
        finally
        {
            if( m_pres != null)
            {
                m_pres.close();
                m_pres = null;
            }
        }
        
        //if( l_bNoErrors == false)
        //{
        //    try
        //    {
        //        m_log.debug( "mde_action_base::execute: Creating XML doc (exception)");
        //        wds_xml_doc l_xml_html_doc = new wds_xml_doc( m_out);
        //        m_log.debug( "mde_action_base::execute: transforming (exception)");
        //        l_xml_html_doc.transform( properties().http_base() + "/skins/" + getSkinDir() + "/index.xlt", m_jspw);
        //    }
        //    catch( Exception e)
        //    {
        //        if( wds_properties.GetProperties().show_unknown_exceptions())
        //        {
        //            m_out.println( "<h2>Illegal</h2>");
        //            mde_error_handling l_mde_error_handling = m_scrn.process_error( e.getMessage());
        //            m_out.println( "<div class=\"known-exception-text\">"
        //                         + (m_scrn == null ? "m_scrn == null" : l_mde_error_handling.process_error( e.getMessage()).output_error_text())
        //                         + "</div>");
        //            m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        //            m_out.println( "<pre>");
        //            m_out.dumpStackTrace( e);
        //            m_out.println( "</pre>");
        //        }
        //        else
        //            m_out.println( "<h4>Unknown Display Exception</h4>");
        //    }
        //}
    }


    /**
     * This funciton will execute the virtual function execute_page
     * that every class that derrives from this one should supply.
     * This will act as a defult implmentation.  Please note that
     * the stylesheet is determined in procted member data.
     */
    private void execute_action()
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
        m_log.debug( "mde_action_base::execute_action: enter");
        m_page = new wds_xml_page (m_session, m_request, m_out, "Show Data");

        m_log.debug( "mde_action_base::execute_action: dbg1");
        if( m_page.isDebug()) m_page.dump( m_out);

        //=====================================================================
        // Breadcrumbs at the top of the page
        //=====================================================================
        m_log.debug( "mde_action_base::execute_action: Checkpoint 200");
        set_breadcrumbs();

        //=====================================================================
        // Handle input variables here...
        //=====================================================================
        m_log.debug( "mde_action_base::execute_action: Checkpoint 201");
        if( m_request.getParameter( "AID") != null)
            m_url_args += "&AID=" + m_page.getParameterString( "AID");

        //=====================================================================
        // Srch Window parameter support
        //=====================================================================
        m_log.debug( "mde_action_base::execute_action: Checkpoint 202");
        if( m_request.getParameter( "FLDNAME") != null)
            m_url_args += "&FLDNAME=" + m_page.getParameterString( "FLDNAME");

        m_log.debug( "mde_action_base::execute_action: Checkpoint 203");
        if( m_request.getParameter( "FRMNAME") != null)
            m_url_args += "&FRMNAME=" + m_page.getParameterString( "FRMNAME");

        m_log.debug( "mde_action_base::execute_action: Checkpoint 204");
        if( m_request.getParameter( "SRCH_PRES_ID") != null)
            m_url_args += "&SRCH_PRES_ID=" + m_page.getParameterString( "SRCH_PRES_ID");

        m_log.debug( "mde_action_base::execute_action: Checkpoint 204");
        if( m_request.getParameter( "FILTERNAMES") != null)
            m_url_args += "&FILTERNAMES=" + m_page.getParameterString( "FILTERNAMES");

        m_log.debug( "mde_action_base::execute_action: Checkpoint 204");
        if( m_request.getParameter( "FILTERVALUES") != null)
            m_url_args += "&FILTERVALUES=" + m_page.getParameterString( "FILTERVALUES");

        m_log.debug( "mde_action_base::execute_action: Checkpoint 205");
        execute_page(); // action_menu_request();

        m_log.debug( "mde_action_base::execute_action: Checkpoint 206");
        m_page.bottom();
    }

    /**
     * This will set the breadcrumbs at the top of this page.  Breadcrumbs
     * will be implimented in the "stack" principle.  Then to set the breadcrumbs
     * into the list, we will "push" the URL for the page.  The breadcrumbs
     * will be displayed from bottom to top of the stack going from left to
     * right.
     */
    public void set_breadcrumbs()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    {
        if( m_request.getParameter( "BCSI") != null)
            m_page.session().popAdjustList( m_page.getParameterInt( "BCSI") - 1);
        m_page.session().generate_bc_html( m_out);
    }
    
    /**
     * This is uses to set session variables if the m_scrn currently being
     * rendered if wg_screen.set_session_vars has the name of the column
     * that is to become a new session variables.
     */
    public void set_session_vars( mde_presentation m_pres)
    throws wds_form_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , ParserConfigurationException
    , wds_stream_exception
    , wds_pairs_exception
    , IOException
    , wds_xml_session_exception
    {
        m_log.debug( "mde_action_base::set_session_vars");
        if( m_scrn.set_session_vars().length() > 0)
        {
            if( m_scrn.set_session_vars().indexOf( "|") != -1)
                throw new mde_form_exception ( m_scrn,"set_session_vars only supports a single entry (no bar delimted entries yet...)");
                
            String l_key   = m_scrn.set_session_vars();
            String l_value = m_scrn.set_session_vars();
            
            if( m_scrn.set_session_vars().indexOf( m_set_session_delim) != -1)
            {
                m_log.debug( "mde_action_base::set_session_vars: changing key");
                Vector l_vec = wds_utils.split( m_scrn.set_session_vars(), m_set_session_delim);
                l_key   = (String)l_vec.get( 0);
                l_value = (String)l_vec.get( 1);
            }
            m_log.debug( "mde_action_base::set_session_vars: key: " + l_key + " value: " + l_value);

            if( m_request.getParameter( l_key) != null)
            {            
                m_log.debug( "mde_action_base::set_session_vars: form parameter");
                m_page.session().addOrReplace( l_value, m_page.getParameterString( l_key));
                m_session.setAttribute( "setvars", m_page.session().getString());
                m_pres.sdebug( "<h4>Setting Session Var: ("
                             + " '" + l_value + "'"
                             + ","
                             + " '" + m_page.getParameterString( l_key)
                             + "')</h4>");
            }
            else if( m_request.getParameter( "I") != null)
            {
                m_log.debug( "mde_action_base::set_session_vars: I parameter");
                wds_hash l_pks = new wds_hash ( m_page.getParameterString( "I"));
                String l_val = l_pks.get( l_key);
                m_page.session().addOrReplace( l_value, l_val);
                m_session.setAttribute( "setvars", m_page.session().getString());
                m_pres.sdebug( "<h4>Setting PK Session Var: ("
                             + " '" + l_value + "'"
                             + ","
                             + " '" + l_val
                             + "')</h4>");
            }
            else
                m_log.debug( "mde_action_base::set_session_vars: COULD NOT FIND VARIABLE IN SESSION");


            //if( m_request.getParameter( m_scrn.set_session_vars()) != null)
            //{            
            //    m_log.debug( "mde_action_base::set_session_vars: form parameter");
            //    m_page.session().addOrReplace( m_scrn.set_session_vars(), m_page.getParameterString( m_scrn.set_session_vars()));
            //    m_session.setAttribute( "setvars", m_page.session().getString());
            //    m_pres.sdebug( "<h4>Setting Session Var: ("
            //                 + " '" + m_scrn.set_session_vars() + "'"
            //                 + ","
            //                 + " '" + m_page.getParameterString( m_scrn.set_session_vars())
            //                 + "')</h4>");
            //}
            //else if( m_request.getParameter( "I") != null)
            //{
            //    m_log.debug( "mde_action_base::set_session_vars: I parameter");
            //    wds_hash l_pks = new wds_hash ( m_page.getParameterString( "I"));
            //    String l_val = l_pks.get( m_scrn.set_session_vars());
            //    m_page.session().addOrReplace( m_scrn.set_session_vars(), l_val);
            //    m_session.setAttribute( "setvars", m_page.session().getString());
            //    m_pres.sdebug( "<h4>Setting PK Session Var: ("
            //                 + " '" + m_scrn.set_session_vars() + "'"
            //                 + ","
            //                 + " '" + l_val
            //                 + "')</h4>");
            //}
            //else
            //    m_log.debug( "mde_action_base::set_session_vars: COULD NOT FIND VARIABLE IN SESSION");

        }
    }

    /**
     * This is a virtual function that is designed to be overridden.
     * It will print a message if this function is used by mistake.
     */
    public void execute_page()
    throws SQLException
    , wds_oracle_exception
    , ParserConfigurationException
    , wds_stream_exception
    , wds_properties_exception
    , IOException
    , wds_xml_session_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    {
        m_out.println( "<h2>mde_action_base::execute_page is NOT IMPLEMEMTED and is intended to be overridden</h2>");
    }


    /**
     * This is used to print a single record at the top of the presentation.
     * We are expecting a passed primery key to the record that will be shown
     * at the top of the page.
     */
    public void printSingleRecord( mde_presentation a_pres)
    throws wds_pairs_exception
    , wds_stream_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , ParserConfigurationException
    , SQLException
    , IOException
    , wds_properties_exception
    , mde_select_exception
    , SAXException
    , wds_formating_exception
    , mde_grid_exception
    , TransformerException
    , TransformerConfigurationException
    , wds_form_exception
    , wds_xml_session_exception
    {
        m_log.debug( "mde_action_base::printSingleRecord enter");
        m_log.debug( "mde_action_base::printSingleRecord create new wds_hash l_srch_vars.");
        m_log.debug( "mde_action_base::printSingleRecord param: " + m_page.getParameterString( "I") + ".");
        wds_hash l_srch_vars = new wds_hash (m_page.getParameterString( "I"));
        m_log.debug( "mde_action_base::printSingleRecord got: I");
        if( m_request.getParameter( "FK") != null)
        {
            l_srch_vars.load_enc_delim( m_request.getParameter( "FK"));
            m_url_args += "&FK=" + m_request.getParameter( "FK");
            m_log.debug( "mde_action_base::printSingleRecord: got FK");
        }
        m_scrn.header( m_out);
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());
        m_page.session().addBreadcrumb( "GRQ" + m_page.getParameterString( "AID")
                                      , m_scrn.description()
                                      , m_page.return_this_page( m_url_args));
        m_log.debug( "mde_action_base::printSingleRecord: added Breadcrumb");
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        m_page.writeSession();
        m_log.debug( "mde_action_base::printSingleRecord: wrote Session");


        if( m_page.isDebug()) l_srch_vars.dump( m_out);
        String l_sql = m_scrn.grid_select( m_page.session()
                                         , l_srch_vars
                                         , "");
        m_log.debug( "mde_action_base::printSingleRecord: did grid select");
        if( m_page.isDebug()) m_out.println( "<h4>PK Select Sql</h4><pre>" + l_sql + "</pre>");
        wds_xml_query l_select_results = new wds_xml_query( a_pres.db().select( l_sql));
        m_log.debug( "mde_action_base::printSingleRecord: got select results");
        if( m_page.isDebug()) l_select_results.htmlXmlOut( m_out);

        // Now consolidate date into one last MXL document
        mde_pres_report l_report = new mde_pres_report( a_pres, l_select_results.get_wds_xml_doc());
        if( m_page.isDebug()) l_select_results.htmlXmlOut( m_out);
        m_log.debug( "mde_action_base::printSingleRecord: got pres report");
        wds_xml_doc l_rep_doc = l_report.getGridXML( m_scrn
                                                   , l_srch_vars.encrypt()
                                                   , m_page.getParameterString( "AID")
                                                   ,   m_request.getParameter( "FK") != null
                                                     ? m_request.getParameter( "FK")
                                                     : ""
                                                   );
        m_log.debug( "mde_action_base::printSingleRecord: called getGridXML");
        if( m_page.isDebug()) l_rep_doc.htmlXmlOut( m_out);

        // Transform into browser XHTML
        m_log.debug( "mde_action_base::printSingleRecord: transforming");
        l_rep_doc.transform( m_grid_stylesheet, m_out_writer);
        m_log.debug( "mde_action_base::printSingleRecord end");
    }
    
    public String strAttributesTag()
    throws wds_stream_exception
    , wds_properties_exception
    , wds_xml_exception
    {
        wds_stream l_oss = new wds_sstream ();
        
        l_oss.print( "<html_data ");

        //=====================================================================        
        // The user name attribute
        //=====================================================================        
        l_oss.print( "user_name=\"");
        if( m_scrn == null)
        {
            m_log.debug( "mde_action_base::execute: m_screen is null");
            //l_oss.print( "** No Screen Set");

            //=================================================================
            // This is in place of the "No Screen Set" printing.            
            //=================================================================
            try
            {
                String l_vars = (String)m_session.getAttribute( "setvars");
                if(    (l_vars != null)
                    && (!l_vars.equals( "")))
                {
                    wds_xml_session l_session = new wds_xml_session ( l_vars);
                    String l_str = l_session.getValue( "user_name");
                    l_oss.print( l_str);
                }
            }
            catch( wds_xml_session_exception e)
            { }
            catch( IOException e)
            { }
            catch( SAXException e)
            { }
            catch( SQLException e)
            { }
            catch( ParserConfigurationException e)
            { }
        }
        else
        {
            m_log.debug( "mde_action_base::execute: m_screen is not null");
            String l_str = m_scrn.getSessionString( "user_name");
            if( l_str != null)
            {
                m_log.debug( "mde_action_base::execute: l_str: " + l_str);
                l_oss.print( l_str);
            }
            else
            {
                m_log.debug( "mde_action_base::execute: l_str IS NULL");
                l_oss.print( "[NONE]");
            }
        }
        if( m_page != null)
            l_oss.print( " " + m_page.session().getValue( "user_id"));
        l_oss.print( "\" ");
        if( m_page != null)
            l_oss.print( " win_ie=\"" + m_page.session().getValue( "win_ie") + "\" ");

        //=====================================================================        
        // The change_password presentation_id
        //=====================================================================        
        m_log.debug( "mde_action_base::execute: change_password_presentation_id: " + properties().change_password_presentation_id());
        
        wds_hash l_pk = new wds_hash ();
        l_pk.add( "WG_PRESENTATION_ID", "" + properties().change_password_presentation_id());
        
        l_oss.print( "chpwd_pid=\"");
        l_oss.print( l_pk.encrypt());
        l_oss.print( "\" ");

        //=====================================================================        
        // The change_password action_id
        //=====================================================================        
        m_log.debug( "mde_action_base::execute: change_password_presentation_id: " + properties().change_password_action_id());
        l_oss.print( "action_id=\"");
        l_oss.print( properties().change_password_action_id());
        l_oss.print( "\" ");

        l_oss.print( "/>");

        return l_oss.str();
    }

    public final static String    m_logon_page = "logon.jsp";    

    public void FormatReturnedError( String l_errMsg)
    throws wds_stream_exception
    {
        m_out.println( "<div class=\"known-exception-text\">");
        if( l_errMsg.indexOf( "|") != -1)
        {
            Vector l_messages = wds_utils.split( l_errMsg, "|");
            m_out.println( "<ul>");
            for( int i = 0; i < l_messages.size(); ++i)
                m_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
            m_out.println( "</ul>");
        }
        else
            m_out.println( l_errMsg);
        m_out.println( "</div>");
        m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    }

    //=========================================================================
    // These need to be initialized by the calling page
    //=========================================================================
    protected HttpSession          m_session;
    protected HttpServletRequest   m_request;
    protected HttpServletResponse  m_response;
    protected wds_stream           m_out;
    protected Writer               m_out_writer;
    protected JspWriter            m_jspw;
    protected String               m_grid_stylesheet = "";

    protected final String         f_default_form_name = "main";

    //
    ////=========================================================================
    //// This instance will mange these
    ////=========================================================================
    protected mde_screen           m_scrn             = null;
    protected wds_dateobj          m_now              = new wds_dateobj ();
    protected String               m_url_args         = "";
    protected int                  m_SCRN_ID          = -1;
    protected int                  m_PRES_ID          = -1;
    protected int                  m_AID              = -1;
    protected wds_xml_page         m_page             = null;
    
    protected mde_presentation     m_pres             = null;
  //protected String               m_extra_attributes = "";
    protected wds_stream           m_extra_attributes = new wds_sstream ();
    
    private final String           m_set_session_delim = "->";
}
