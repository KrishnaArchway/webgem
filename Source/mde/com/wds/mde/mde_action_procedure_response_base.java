package com.wds.mde;


//=============================================================================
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
 * This provides the execute_action response for the action_procedure class
 * of actions.  It is responsible for executing the procedure that the action
 * has been specified form.  It will check the result of the functions execution
 * and attempt to decode it when pssed in a negative return value that
 * (by convention) indicates an error in the execution.  This happens in the
 * mde_action_base main try catch block.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_procedure_response_base
extends mde_action_base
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
    public mde_action_procedure_response_base( HttpSession          a_session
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
        throw new mde_select_exception( "mde_action_procedure_response_base::procedure_results should never be called.  Derriving class should override." + a_Result.getInt());
    }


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
        m_log.debug( "mde_action_procedure_response_base::execute_page");
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = m_page.getParameterInt( "PRES_ID");
        m_url_args += "&PRES_ID=" + m_PRES_ID;

        m_log.debug( "mde_action_procedure_response_base::execute_page");
        m_SCRN_ID = m_page.getParameterInt( "SCRN_ID");
        m_url_args += "&SCRN_ID=" + m_SCRN_ID;

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_log.debug( "mde_action_procedure_response_base::execute_page: making presentation");
        m_pres = new mde_presentation( m_page, m_PRES_ID, m_SCRN_ID, "validation_proc_input_seq");
        //m_out.print( m_pres.metaDataXML());
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h1>Hello</h1>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");
        m_log.debug( "mde_action_procedure_response_base::execute_page: screens prepared");

        //=========================================================================
        // Now render a form for the screen:
        //=========================================================================

        //if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration " + i + ": " + m_now.elapsed() + "</h4>");
        //=====================================================================
        // Get the screen and the query of values from the screen...
        // There should only be one screen
        //=====================================================================
        m_log.debug( "mde_action_procedure_response_base::execute_page: getting screen");
        m_scrn = (mde_screen)l_screens.get( 0);
        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This response to action or action class action_procedure_request is intended to run with a presentation with one screen.");
        if( m_page.properties().show_page_screen_id())m_out.println(  m_scrn.stats());

        m_log.debug( "mde_action_procedure_response_base::execute_page: got screen");
        if( m_scrn.action_procedure().length() == 0)
            throw new mde_select_exception( "NO MAINTENANCE_PROCEDURE DEFINED");

        wds_hash l_data = new wds_hash ("K_0_", m_request);
        m_log.debug( "mde_action_procedure_response_base::execute_page: executing procedure");
        wds_col l_Result = m_scrn.execute_procedure( l_data);
        procedure_results( m_pres, l_Result);
    }
}
