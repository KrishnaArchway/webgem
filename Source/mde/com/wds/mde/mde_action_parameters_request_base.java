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
public class mde_action_parameters_request_base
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
    public mde_action_parameters_request_base( HttpSession          a_session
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

    public String get_processing_page()
    throws wds_form_exception
    {
        throw new mde_form_exception ( m_scrn,"mde_action_parameters_request_base::get_processing_page must be overridden by deriving class");
    }

    public void get_parameters()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    {
        if( m_request.getParameter( "self") != null)
        {
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_url_args += "&PRES_ID=" + m_PRES_ID;
        }
        else if( m_request.getParameter( "PRES_ID") != null)
        {
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_url_args += "&PRES_ID=" + m_PRES_ID;
        }
        else
        {
            m_log.debug( "mde_action_parameters_request_base::execute_page create new wds_hash l_pk.");
            m_log.debug( "mde_action_parameters_request_base::execute_page param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_pk = new wds_hash (m_page.getParameterString( "I"));
            if( m_page.isDebug()) l_pk.dump( m_out);
            m_PRES_ID = l_pk.getSingleInt( "WG_PRESENTATION_ID");
            m_url_args += "&I=" + m_page.getParameterString( "I");
        }
    }

    
    public wds_hash get_fks()
    { return null; } // easy default
    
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
        m_log.debug( "mde_action_parameters_request_base::execute_page");

        //=====================================================================
        // Get the Paramters
        //=====================================================================
        get_parameters();

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        m_pres.sdebug( "<h2>mde_action_parameters_request_base::execute_page</h2>");

        if( m_request.getParameter( "FK") != null)
        {
            wds_hash l_fks = new wds_hash (m_request.getParameter( "FK"));
            m_pres.set_fks( l_fks);
        }
        
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        //if( m_page.isDebug()) m_out.print( m_pres.metaDataXML());
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Now render a form for the screen:
        //=========================================================================
        m_scrn = (mde_screen)l_screens.get( 0);
        
        m_scrn.header( m_out);
        
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 3: " + m_now.elapsed() + "</h4>");
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());

        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This action or action class action_parameters_request is intended to run with a presentation with one screen.");

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 4: " + m_now.elapsed() + "</h4>");
        m_page.session().addBreadcrumb( "PRQ" + m_page.getParameterString( "AID")
                                      , m_scrn.description()
                                      , m_page.return_this_page( m_url_args));
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        m_page.writeSession();

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 5: " + m_now.elapsed() + "</h4>");
        mde_actions l_page_actions = m_scrn.get_page_actions();

        if( m_page.isDebug()) m_scrn.dump( m_out);

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 6: " + m_now.elapsed() + "</h4>");
        wds_form l_form = new wds_form ( m_out, f_default_form_name, get_processing_page());

        mde_actions     l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        mde_action_item l_action  = l_actions.get_action_item( 0);
        l_form.setSubmitButtonText( l_action.action_button_text());

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 7: " + m_now.elapsed() + "</h4>");
        wds_hash l_filter = null;
        //if( m_page.parameterExists( "I"))
        //{
        //    l_filter = new wds_hash (m_page.getParameterString( "I"));
        //    if( m_page.isDebug()) l_filter.dump( m_out);
        //}
        String l_prefix = getPrefix();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8: " + m_now.elapsed() + "</h4>");
        m_scrn.load_form( m_page.session() // a_session
                        , l_form           // a_form
                        , ""               // a_pks
                        , l_prefix         // a_prefix
                        , false            // a_bForceWriteable
                        , false            // a_bForceReadOnly
                        , (m_request.getParameter( "self") != null ? new wds_hash( m_request) : null) // a_m_request
                        , mde_fields.m_scr_order_seq // a_filterSeq
                        , null             // a_vals
                        , 0                // a_row
                        , l_filter         // a_filter
                        , get_fks() //null // a_fks
                        , null             // a_fks2
                        );
        l_form.add( new wds_transparent( l_form, "ACTION_PROCEDURE", wds_utils.encrypt( m_scrn.action_procedure())));
        l_form.add( new wds_transparent( l_form, "ACTION_NUM_PARMS", m_scrn.action_num_parms()));
        //l_form.add( new wds_transparent( l_form, "R", m_page.pass_return_page()));
        l_form.add( new wds_transparent( l_form, "AID", m_page.getParameterString( "AID")));

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9: " + m_now.elapsed() + "</h4>");
        //m_out.println( "<div class=\"breadcrumb-links\">");
        //m_out.println( "<a href=\"" + wds_utils.decrypt( m_page.pass_return_page()) + "\">Back</a>");
        //m_out.println( "</div>");

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 10: " + m_now.elapsed() + "</h4>");
        if( showPageActions())
            l_page_actions.generate_html( m_out
                                        , m_page
                                        , m_PRES_ID
                                        , ""
                                        );

        l_form.render_all();

        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Final: " + m_now.elapsed() + "</h4>");
    }
    
    protected boolean showPageActions()
    { return true; }
    
    protected String getPrefix()
    { return "K_0"; }
}
