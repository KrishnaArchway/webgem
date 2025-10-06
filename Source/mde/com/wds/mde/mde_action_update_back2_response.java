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

/**
 * This will process the form elements provided in the action_update_request.
 * If there has been a maintenance_procedure defined for this screen, then it
 * is called.  If not, and update SQL statement will be generated implicitly
 * from the Meta Data defined in the fields of the screen that created the
 * uddate form.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_update_back2_response
extends mde_action_update_response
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
    public mde_action_update_back2_response( HttpSession          a_session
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

    protected void successful_back_button()
    throws wds_stream_exception
    {
        if( m_item != null)
        {
            try
            {                     
                String l_url = m_page.session().get_next_to_last_bc_url()
                             + "&" + wds_form.m_save_msg_parm_name + "=" 
                             + wds_utils.escape( m_item.action_success_text());
                //wds_html_page.forwardURL( m_session, m_request, m_response, m_jspw, l_url);
                if( m_page.isDebug())
                    m_out.println( "<a href=\"" + l_url + "\">" + l_url + "</a>");
                else
                    wds_html_page.clientSideTimedRedirect( m_out, l_url, 0);
                //m_out.println( "<p>Please wait a moment while forwarding to the search results page....</p>");
            }
            catch( Exception e)
            { throw new wds_stream_exception (e.getMessage()); }
        }
    }
}
