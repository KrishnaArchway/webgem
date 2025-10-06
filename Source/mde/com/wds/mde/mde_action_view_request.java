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
public class mde_action_view_request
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
    public mde_action_view_request( HttpSession          a_session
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
        getPageParameters();
        getViewScreenLoaded();
        renderView();
    }
    
    protected void getPageParameters()
    throws wds_xml_session_parm_exception
    {
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
        m_url_args += "&PRES_ID=" + m_page.getParameterString( "PRES_ID");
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
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This response action or action class action_view_response is intended to run with a presentation with one screen.");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        //=====================================================================
        // Get the screen and the query of values from the screen...
        //=====================================================================
        m_scrn = (mde_screen)l_screens.get( 0);
    }

    protected void renderView()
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
        m_scrn.header( m_out);
        if( m_page.isDebug()) m_scrn.dump( m_out);
        
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());
        m_page.session().addBreadcrumb( "VRQ" + m_page.getParameterString( "AID")
                                      , m_scrn.description()
                                      , m_page.return_this_page( m_url_args));
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        m_page.writeSession();

        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());

        m_log.debug( "mde_action_view_request::mde_action_view_request create wds_hash l_pks.");
        m_log.debug( "mde_action_view_request::mde_action_view_request param: " + m_page.getParameterString( "I") + ".");

        wds_hash l_pks = new wds_hash ( m_page.getParameterString( "I"));
        if( m_page.isDebug()) l_pks.dump( m_out);

        wds_query l_load_query = m_scrn.load_values_primary( m_page.session(), l_pks);
        if( m_page.isDebug()) l_load_query.dump( m_out);
        //if( m_page.isDebug()) (new wds_xml_query (l_load_query)).htmlXmlOut( m_out);

        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration:(2) " + m_now.elapsed() + "</h4>");
        wds_form l_form = new wds_form ( m_out, f_default_form_name, "action_update_response.jsp");

        mde_actions l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        mde_action_item l_action = l_actions.get_action_item( 0);
        l_form.setSubmitButtonText( l_action.action_button_text());

        if( m_page.isDebug()) m_out.println( "<h1>Number of query rows: " + l_load_query.num_rows() + "</h1>");
        
        if( l_load_query.num_rows() != 1)
            throw new mde_form_exception ( m_scrn, "You are attempting to show one record in a view only form, but the query to load it returns " + l_load_query.num_rows() + " records.");

        int j = 0;
        wds_hash l_fks = m_scrn.getPKs( l_load_query, j);
        if( m_page.isDebug()) m_out.println( "<h1>FKs</h1>");
        if( m_page.isDebug()) l_fks.dump( m_out);

        String l_prefix = "K_0";
        m_scrn.load_form( m_page.session()
                        , l_form
                        , l_fks.encrypt()
                        , l_prefix
                        , false
                        , false
                        , (m_request.getParameter( "self") != null ? new wds_hash( m_request) : null)
                        , ""
                        , l_load_query
                        , 0);

        l_form.add( new wds_transparent (l_form, "K_0", l_fks.encrypt()));
        //l_form.add( new wds_transparent (l_form, "R", m_page.getParameterString( "R")));

        l_form.set_for_view();
        l_form.render_all();

        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Final: " + m_now.elapsed() + "</h4>");
    }
}
