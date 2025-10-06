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
 * This class will process the request of adding a single record of
 * data defined in the screens meta data.  The information passed in here
 * is the form elements generated from the previous page which is of the
 * class action_requewst.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_grid_response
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
    public mde_action_grid_response( HttpSession          a_session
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
        m_log.debug( "mde_action_grid_response::excute_page: enter");
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = Integer.parseInt( m_request.getParameter( "PRES_ID"));
        m_SCRN_ID = Integer.parseInt( m_request.getParameter( "SCRN_ID"));
        
        //if( m_page.isDebug()) m_out.println( "<h4>PRES_ID: " + m_PRES_ID + " SCRN_ID: "+ m_SCRN_ID + "</h4>");
        m_log.debug( "mde_action_grid_response::excute_page: PRES_ID: " + m_PRES_ID);
        m_pres = new mde_presentation( m_page, m_PRES_ID, m_SCRN_ID);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        Vector l_screens = m_pres.prepare_screens();
        
        m_scrn = (mde_screen)l_screens.get( 0); // There should only be one screen...
        m_scrn.header( m_out);
        
        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This response to action or action class action_grid_request is intended to run with a presentation with two screens.");
        
        if( m_page.isDebug()) m_pres.dump( m_out);    
        
        mde_actions     l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        mde_action_item l_item    = l_actions.get_action_item( 0);

        if( m_scrn.maintenance_procedure().length() == 0)
        {    
            m_log.debug( "mde_action_grid_response::excute_page: no maintenance_procedure");

            // Load up the values passed in...
            if( m_page.isDebug()) m_out.println( "<h2>Result</h2>");
            m_out.println( "<div class=\"action-add-response-success-text\">");
            m_out.println( "<ul>");
            
            for( int i = 0; i < Integer.parseInt( m_request.getParameter( "SIZE")); ++i)
            {
                String l_val_prepended = "R_" + i + "_";
                
                m_log.debug( "mde_action_grid_response::excute_page: i: " + i);
                wds_hash l_pks = new wds_hash ();
                l_pks.load_enc_delim( m_request.getParameter( "K_" + i));
                //if( m_page.isDebug()) l_pks.dump( m_out, "Pks Hash");

                wds_hash l_data = new wds_hash( l_val_prepended, m_request);
                //if( m_page.isDebug()) l_data.dump( m_out, "Data Hash");

                if( l_data.size() > 0)
                {
                    String l_update_sql = m_scrn.update_record( m_page.session(), l_data, l_pks);
                    if( m_page.isDebug()) m_out.println( "<p><b>Update SQL:</b> " + l_update_sql + "</p>");
                
                    m_pres.db().execute( l_update_sql);
                    m_out.println( "<li>Item " + (i + 1) + ": " + l_item.action_success_text() + "</li>");
                }
                else
                {
                    m_out.println( "<li>Item " + (i + 1) + ": Nothing Changed</li>");
                }
            }
                
            m_out.println( "</ul>");
            m_out.println( "</div>");
        }
        else
        {
            //m_out.println( "<h1>This page cannot be used on a screen utilizing a maintenance procedure</h4>");        
            
            // Trying to get this to work...
            m_log.debug( "mde_action_grid_response::excute_page: maintenance_procedure");

            // Load up the values passed in...
            m_out.println( "<div class=\"action-add-response-success-text\">");
            m_out.println( "<ul>");
            for( int i = 0; i < Integer.parseInt( m_request.getParameter( "SIZE")); ++i)
            {
                String l_val_prepended = "R_" + i + "_";
                
                m_log.debug( "mde_action_grid_response::excute_page: rec i: " + i);
                wds_hash l_data = new wds_hash( l_val_prepended, m_request, true); // true to load all data values
                wds_col l_Result = m_scrn.execute_procedure( l_data
                                                           , m_scrn.maintenance_procedure()
                                                           , false
                                                           , mde_fields.m_scr_validation_proc_input_seq);
                if( l_Result.getInt() < 0)
                    throw new mde_select_exception( "mde_action_grid_response::excute_page: maintenance_procedure failed with " + l_Result.getInt());

                //if( m_page.isDebug()) m_out.println( "<h2>Result</h2>");
                m_out.println( "<li>Item " + (i + 1) + ": " + l_item.action_success_text() + "</li>");
            }
            m_out.println( "</ul>");
            m_out.println( "</div>");
        }
        m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    }
}
