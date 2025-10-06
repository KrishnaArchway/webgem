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
 * This is an implementation on the action_serach_request action, or jumping
 * into a grid presentation when a filter criteria set is known.  In either case
 * it will present the results in a HTML table grid defined with actions as
 * the result of a final transformation on the rowset XML.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_search_final_results2
extends mde_action_search_final_results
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
    public mde_action_search_final_results2( HttpSession          a_session
                                          , HttpServletRequest   a_request
                                          , HttpServletResponse  a_response
                                          , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        m_bShowBackButton = false;
    }

    //==========================================================================
    // 
    //==========================================================================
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
        preparePresentation();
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
            
            show_grid();
        
            if( m_bShowBackButton)
                m_out.println( "<br/><input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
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

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    
    /**
     * This determines what grid stylesheet is used.
     */
    protected String get_grid_xml_stylesheet()
    throws wds_properties_exception
    {
        m_log.debug( "mde_action_search_final_results2::get_grid_xml_stylesheet");
        return super.get_grid_xml_stylesheet();
    }
    
    protected boolean m_bShowBackButton = true;
}
