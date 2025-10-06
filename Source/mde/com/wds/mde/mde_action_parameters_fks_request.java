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
 * This will present a form that is the input for a maintenance
 * function.  It is intended to be the web bridge to the packages
 * that execute appliaction processes.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_parameters_fks_request
extends mde_action_parameters_request_base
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
    public mde_action_parameters_fks_request( HttpSession          a_session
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

    public void get_parameters()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    {
        if( m_request.getParameter( "PRES_ID") != null)
        {
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_url_args += "&PRES_ID=" + m_PRES_ID;
        }
        else
            throw new mde_form_exception ( m_scrn, "action_parameters_fks_request expects PRES_ID to be passed in.");

        if( m_request.getParameter( "FK") != null)
        {
            m_log.debug( "mde_action_parameters_fks_request::preparePresentation use new wds_hash as a param for m_pres.set_fks.");
            m_log.debug( "mde_action_parameters_fks_request::preparePresentation param: " + m_request.getParameter( "FK") + ".");
            m_url_args += "&FK=" + m_request.getParameter( "I");
        }
    }
    
    public String get_processing_page()
    throws wds_form_exception
    { return "action_parameters_proc_response.jsp"; }
}
