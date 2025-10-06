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
import java.util.*;

// Servlet Stuff
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.jsp.JspWriter;

// Exceptions
import java.sql.SQLException;
import java.io.IOException;
import java.lang.ClassNotFoundException;
import org.xml.sax.SAXException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;
import java.io.IOException;

/**
 * This is the same as the action_procedure_response except for the function called
 * is expected to raise an error if there is a problem, and provide a valid
 * URL that will be executed in the current HTTP page context.  That means you
 * have to be aware of your URL current directory if passing back a relative
 * URL.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_rpt_url_procedure_response
extends mde_action_url_procedure_response
// implements mde_action_interface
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
    public mde_action_rpt_url_procedure_response( HttpSession          a_session
                                                , HttpServletRequest   a_request
                                                , HttpServletResponse  a_response
                                                , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
    }

    public void procedure_results( mde_presentation a_pres, wds_col a_Result)
    throws mde_select_exception
    , wds_stream_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    , SQLException
    , wds_pairs_exception
    , IOException
    {
        m_log.debug( "mde_action_rpt_url_procedure_response::procedure_results: enter");
        String l_url = a_Result.getString();
        Vector l_vec = wds_utils.split( properties().http_report_url_checklist(), "|");
        boolean l_bAbsoluteURL = false;
        for( int l_chk_idx = 0; l_chk_idx < l_vec.size(); ++l_chk_idx)
        {
            String l_chk_val = ((String)l_vec.get( l_chk_idx)).toUpperCase();
            m_log.debug( "mde_action_rpt_url_procedure_response::procedure_results: l_chk_val: " + l_chk_val);
            if( l_url.length() > l_chk_val.length())
            {
                String l_beginning_url = l_url.substring( 0, l_chk_val.length()).toUpperCase();
                m_log.debug( "mde_action_rpt_url_procedure_response::procedure_results: l_beginning_url: " + l_beginning_url);
                if( l_chk_val.equals( l_beginning_url))
                {
                    l_bAbsoluteURL = true;
                    break;
                }
            }
        }

        if( !l_bAbsoluteURL)
        {
            m_log.debug( "mde_action_rpt_url_procedure_response::procedure_results: adding base");
            l_url =  properties().http_report_base() + l_url;
        }

        a_pres.sdebug( "<h4>Forward URL:</h4><pre>" + l_url + "</pre>");
        if( properties().report_presentation_method().toLowerCase().equals( "popup"))
            wds_html_page.reportPopup( m_session, m_request, m_response, m_out, l_url);
        else if( properties().report_presentation_method().toLowerCase().equals( "client_forward"))
            wds_html_page.forwardRawURL( m_session, m_request, m_response, m_out, l_url);
        else if( properties().report_presentation_method().toLowerCase().equals( "server_forward"))
            wds_html_page.redirectURL( m_session, m_request, m_response, m_out, l_url);
        else
            throw new wds_properties_exception( "The application parameter report_presentation_method must be either popup, client_forward or server_forward.");
    }
}
