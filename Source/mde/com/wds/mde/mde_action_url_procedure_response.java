package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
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
public class mde_action_url_procedure_response
extends mde_action_procedure_response_base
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
    public mde_action_url_procedure_response( HttpSession          a_session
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
        a_pres.sdebug( "<h4>Forware URL:</h4><pre>" + a_Result.getString() + "</pre>");
        wds_html_page.reportPopup( m_session, m_request, m_response, m_out, a_Result.getString());
    }
}
