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
 * This extends mde_action_add_request_base by allowing a first
 * screen in a 2 screen presentation that is the parent record
 * of the passed "parent" primary key.  A single grid entry will be
 * presented at the top of the page that represents the data of the
 * row.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_add_request2
extends mde_action_add_request_base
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
    public mde_action_add_request2( HttpSession          a_session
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
        m_log.debug( "mde_action_add_request2.java::execute_page enter");
        m_pres = preparePresentation();
        m_log.debug( "mde_action_add_request2.java::execute_page: got page");
        Vector l_screens = m_pres.prepare_screens();

        //=====================================================================
        // Get the screen and the query of values from the screen...
        //=====================================================================
        if( l_screens.size() == 2)
        {
            m_log.debug( "mde_action_add_request2.java::execute_page: two screens found");
            m_scrn = (mde_screen)l_screens.get( 0);
            m_log.debug( "mde_action_add_request2.java::execute_page: printing single record");
            printSingleRecord( m_pres
                             );
            m_scrn = (mde_screen)l_screens.get( 1);
            m_log.debug( "mde_action_add_request2.java::execute_page: making form");
            formAddScreen( m_pres);
        }
        else
        {
            m_scrn = (mde_screen)l_screens.get( 0);
            if( l_screens.size() != 2)
                throw new mde_form_exception ( m_scrn,"This action or action class action_add_request2 is intended to run with a presentation with two screens.");

            m_log.debug( "mde_action_add_request2.java::execute_page: did not find two screens");
            m_out.println( "<h4>action_search_result2 was only designed to run for a presentation with a parent and child screen pair</h4>");
        }
    }
}
