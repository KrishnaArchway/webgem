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
 * This is the same as the action_update_results action, except for it is expectin
 * a pair of screens to be in the presentation.  The second screens is assumed to
 * be represent a child table of the first screens table.  In this case, the passed
 * in key can be considered the parent tables primary key, and a filter for the child
 * table.  This implies that the child table has to have part of or all of the columns
 * in common with the parent tables primary key.
 *
 * The results of the child table are presented in grid format the same as they are
 * for the only screen in a presentation in the action_update_request action.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_update_request2
extends mde_action_update_request_base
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
    public mde_action_update_request2( HttpSession          a_session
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
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
        m_url_args += "&PRES_ID=" + m_page.getParameterString( "PRES_ID");

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        if( m_page.isDebug()) m_pres.dump( m_out);

        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");
        m_log.debug( "mde_action_update_request2::mde_action_update_request2 create new wds_hash l_pks.");
        m_log.debug( "mde_action_update_request2::mde_action_update_request2 param: " + m_page.getParameterString( "I") + ".");
        wds_hash l_pks = new wds_hash ( m_page.getParameterString( "I"));
        if( m_page.isDebug()) l_pks.dump( m_out);
        m_url_args += "&I=" + m_page.getParameterString( "I");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        //if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration " + i + ": " + m_now.elapsed() + "</h4>");
        //=====================================================================
        // Get the screen and the query of values from the screen...
        //=====================================================================
        if( l_screens.size() == 2)
        {
            m_scrn = (mde_screen)l_screens.get( 0);
            printSingleRecord( m_pres
                             );
            m_scrn = (mde_screen)l_screens.get( 1);
            formUpdateScreen( m_pres, l_pks);
        }
        else
            m_out.println( "<h4>action_search_result2 was only designed to run for a presentation with a parent and child screen pair</h4>");
    }
}
