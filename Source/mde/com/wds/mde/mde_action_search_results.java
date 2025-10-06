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
import java.io.UnsupportedEncodingException;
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
public class mde_action_search_results
extends mde_action_search_base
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
    public mde_action_search_results( HttpSession          a_session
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

    public void UpdateBreadcrumbs()
    throws wds_xml_session_parm_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    , wds_xml_exception
    , wds_xml_session_exception
    { super.UpdateBreadcrumbs(); }
    
    /**
     * This is so a derrived class can force the Submit button to be
     * something else.
     */ 
    protected String get_submit_text( String a_value)
    {
        return super.get_submit_text( a_value);
    }

    /**
     * This gives derrived classes a shot at altering the form
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_search_results::beforeRenderingForm");
        super.beforeRenderingForm( a_form);
    }
    
    /**
     *
     */
    public mde_presentation preparePresentation()
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    , wds_pairs_exception
    , wds_formating_exception
    , SQLException
    , wds_properties_exception
    , wds_oracle_exception
    {
        if( m_request.getParameter( "filter") != null)
        {
            m_log.debug( "mde_action_search_results::execute_page: filter");
            if( m_page.isDebug()) m_out.println( "<h2>filter mode</h2>");
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_url_args += "&PRES_ID=" + m_PRES_ID;
            m_url_args += "&filter=" + m_request.getParameter( "filter");
        }
        else if(    (m_request.getParameter( "PRES_ID") != null)
                 && (m_request.getParameter( "I") != null))
        {
            m_log.debug( "mde_action_search_results::execute_page: PRES_ID and I");
            // This means that we have been given a primary key to filter by.
            // It is stored in "I".
            if( m_page.isDebug()) m_out.println( "<h2>PRES_ID and I mode</h2>");
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_passed_fks = m_request.getParameter( "I");
            m_url_args += "&PRES_ID=" + m_PRES_ID;
            m_url_args += "&I=" + m_request.getParameter( "I");
            //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0a: " + m_now.elapsed() + "</h4>");
        }
        else if( m_request.getParameter( "PRES_ID") != null)
        {
            m_log.debug( "mde_action_search_results::execute_page: PRES_ID mode");
            if( m_page.isDebug()) m_out.println( "<h2>PRES_ID mode</h2>");
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_url_args += "&PRES_ID=" + m_PRES_ID;
            //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0a: " + m_now.elapsed() + "</h4>");
        }
        else if( m_request.getParameter( "I") != null)
        {
            m_log.debug( "mde_action_search_results::execute_page: I mode");
            if( m_page.isDebug()) m_out.println( "<h2>I</h2>");
            m_url_args += "&I=" + m_request.getParameter( "I");
            m_log.debug( "mde_action_search_results::mde_action_search_results create new wds_hash l_pks.");
            m_log.debug( "mde_action_search_results::mde_action_search_results param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_pk = new wds_hash (m_page.getParameterString( "I"));
            if( m_page.isDebug()) l_pk.dump( m_out);
            m_PRES_ID     = l_pk.getSingleInt( "WG_PRESENTATION_ID");
        }
        m_log.debug( "mde_action_search_results::execute_page: parms over");
        if( m_request.getParameter( "ob") != null)
            m_url_args += "&ob=" + m_page.getParameterString( "ob");
        if( m_request.getParameter( "br") != null)
            m_url_args += "&ob=" + m_page.getParameterString( "br");
            
        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_log.debug( "mde_action_search_results::execute_page: making pres");
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0, "search_screen_seq", true);

        return m_pres;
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
        m_log.debug( "mde_action_search_results::execute_page: enter");
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        preparePresentation();

        if( m_page.isDebug()) m_pres.setDebug( m_out);
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        if( m_page.isDebug()) m_pres.dump( m_out);

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        m_log.debug( "mde_action_search_results::execute_page: prepare screens");
        Vector l_screens = m_pres.prepare_screens();

        printSaveMsg();        
        
        //=========================================================================
        // Now render a form for the screen:
        //=========================================================================
        m_scrn = (mde_screen)l_screens.get( 0);
        
        show_grid();
    }
        
    /**
     * This is used to allow a derriving class to alter the final grid
     * XML preparted for the stylesheet.
     */
    public void alterXMLGrid( wds_xml_doc a_doc)
    {
        super.alterXMLGrid( a_doc);
    }
    
    public void show_grid()
    throws wds_form_exception
    , wds_pairs_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , wds_oracle_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    , SQLException
    , wds_xml_session_exception
    , wds_properties_exception
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    , wds_formating_exception
    {
        m_log.debug( "mde_action_search_results::show_grid: set session_vars");
        set_session_vars( m_pres);
        
        m_log.debug( "mde_action_search_results::show_grid: printSearchResults");
        printSearchResults( m_pres
                          , m_passed_fks
                          , bShowSearchForm()
                          );
    }
    
    public void beforeGrid( wds_stream a_out)
    throws wds_stream_exception
    , SQLException
    , wds_xml_session_parm_exception
    {
    }
    
    public boolean bShowSearchForm()
    { return true; }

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
        m_log.debug( "mde_action_search_results::get_grid_xml_stylesheet");
        return super.get_grid_xml_stylesheet();
    }
    
    protected  String m_passed_fks = "";
}
