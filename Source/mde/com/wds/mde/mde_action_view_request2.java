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
 * This is an action_update_request except for that the form is "read_only"
 * instead of one that can be submitted for updating.  The idea is that the update
 * form contains the "complete information" representing the row that the pages
 * selection will return.  It is used for display only, and does not result
 * and any data changes.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_view_request2
extends mde_action_view_request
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
    public mde_action_view_request2( HttpSession          a_session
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

    protected void getViewScreenLoaded()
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
    , wds_oracle_exception
    {
        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_view_request2</h4>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");
        if( l_screens.size() != 2)
            throw new mde_form_exception ( m_scrn,"This request action or action class action_view_response is intended to run with a presentations with TWO screen.");

        //=====================================================================
        // This will print a single record.
        //=====================================================================
        m_scrn = (mde_screen)l_screens.get( 0);
        m_log.debug( "mde_action_add_request2.java::execute_page: printing single record");
        printSingleRecord( m_pres);
        
        //=====================================================================
        // Get the screen and the query of values from the screen...
        //=====================================================================
        m_scrn = (mde_screen)l_screens.get( 1);
    }
}
