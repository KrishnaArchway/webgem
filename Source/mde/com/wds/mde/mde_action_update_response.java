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
public class mde_action_update_response
extends mde_action_base
// implements mde_action_interface
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
	
	private boolean needGoBackToBusinessPartnerPage = false;
	
    //==========================================================================
    // constructors
    //==========================================================================
    /**
     * Default constructor.
     */
    public mde_action_update_response( HttpSession          a_session
                                     , HttpServletRequest   a_request
                                     , HttpServletResponse  a_response
                                     , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
 
        try {
        	needGoBackToBusinessPartnerPage = 
        			a_request.getParameter("SCRN_ID").equals("539")
        			&& a_request.getParameter("PRES_ID").equals("600")
        			&& a_request.getParameter("AID").equals("954"); 
        } catch(Exception e) { 
        }
    }

    protected void successful_back_button()
    throws wds_stream_exception
    {
    	if(needGoBackToBusinessPartnerPage) {
            m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\""
                    + "javascript:document.location='action_search_request.jsp?"+ m_url_args +"';"
                    + "\"/>&nbsp;&nbsp;");
    	} else {
	        m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\""
	                     + "javascript:history.go( -1)"
	                     + "\"/>&nbsp;&nbsp;");
    	}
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
        m_log.debug( "mde_action_update_response::execute_page: Enter");

        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
        m_url_args += "&PRES_ID=" + m_page.getParameterString( "PRES_ID");

        m_SCRN_ID = Integer.parseInt( m_page.getParameterString( "SCRN_ID"));
        m_url_args += "&SCRN_ID=" + m_page.getParameterString( "SCRN_ID");

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, m_SCRN_ID);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
       
        //m_out.print( m_pres.metaDataXML());
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h1>Hello</h1>");
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Now render a form for the screen:
        //=========================================================================

        //if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration " + i + ": " + m_now.elapsed() + "</h4>");
        //=====================================================================
        // Get the screen and the query of values from the screen...
        // There should only be one screen
        //=====================================================================
        m_scrn = (mde_screen)l_screens.get( 0);
        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This response action or action class action_update_response is intended to run with a presentation with one screen.");
        if( m_page.isDebug()) m_scrn.dump( m_out);
        if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());


        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 3: " + m_now.elapsed() + "</h4>");
        wds_hash l_data = null; //new wds_hash ("K_0_", m_request);
        if( m_scrn.maintenance_procedure().length() > 0)
        {
            l_data = new wds_hash ("K_0_", m_request, true); // load all elements to maint proc
        }
        else
        {
           l_data = new wds_hash ("K_0_", m_request);  // load only changed element to hash for update
        }
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 4: " + m_now.elapsed() + "</h4>");
        if( m_page.isDebug()) m_out.println( "<h3>Request Data Hash</h3>");
        if( m_page.isDebug()) l_data.dump( m_out);

        if( l_data.size() == 0)
        {
            m_out.println( "<div class=\"action-add-response-success-text\">");
            m_out.println( "Nothing to Update");
            m_out.println( "</div>");
        }
        else
        {
            mde_actions     l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
            m_item = l_actions.get_action_item( 0);

            if( m_scrn.maintenance_procedure().length() > 0)
            {
                if( m_page.isDebug()) m_out.println( "<h4>Checkpoint 100a</h4>");
                wds_col l_Result = m_scrn.execute_procedure( l_data
                                                           , m_scrn.maintenance_procedure()
                                                           , false
                                                           , mde_fields.m_scr_validation_proc_input_seq);
                if( m_page.isDebug()) m_out.println( "<h4>Checkpoint 100b</h4>");
                if( l_Result.getInt() < 0)
                    throw new mde_select_exception( "maintenance_procedure failed with " + l_Result.getInt());

                if( m_page.isDebug()) m_out.println( "<h2>Result</h2>");
                m_out.println( "<div class=\"action-add-response-success-text\">");
                m_out.println( m_item.action_success_text());
                m_out.println( "</div>");
            }
            else
            {
                //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 5: " + m_now.elapsed() + "</h4>");
                m_log.debug( "mde_action_update_response::med_action_update_response create new wds_hash l_pks2.");
                m_log.debug( "mde_action_update_response::med_action_update_response param2: " + m_page.getParameterString( "K_0") + ".");
                wds_hash l_pks = new wds_hash (m_page.getParameterString( "K_0"));
                //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 6: " + m_now.elapsed() + "</h4>");
                String l_sql = m_scrn.update_record( m_page.session(), l_data, l_pks);
                if( m_page.isDebug()) m_out.println( "<h4>Update SQL:</h4><pre>" + l_sql + "</pre>");
                m_pres.db().execute( l_sql);
                //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 7: " + m_now.elapsed() + "</h4>");

                if( m_page.isDebug()) m_out.println( "<h2>Result</h2>");
                m_out.println( "<div class=\"action-add-response-success-text\">");
                m_out.println( m_item.action_success_text());
                m_out.println( "</div>");
            }
        }

        successful_back_button();
        //if( m_page.isDebug()) m_scrn.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Final: " + m_now.elapsed() + "</h4>");
    }

    protected mde_action_item m_item    = null;
}
