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
 * This is the action_search implementation for the form presented
 * to allow the user to specify a filter for the search.  This is known
 * as "search criteria".  It uses the main presentation processing provided
 * in the base class and handles the interpretation of the action's input
 * parameters.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_search_request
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
    public mde_action_search_request( HttpSession          a_session
                                    , HttpServletRequest   a_request
                                    , HttpServletResponse  a_response
                                    , JspWriter            a_out
                                    , String               a_next_page)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        m_next_page = a_next_page;
    }
    
    /**
     * Default constructor.
     */
    public mde_action_search_request( HttpSession          a_session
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
    
    /**
     * This gives derrived classes a shot at altering the form
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_search_request::beforeRenderingForm");
        a_form.addExtraResetButton();
        a_form.addExtraBackButton();
    }
    
    protected String get_submit_text()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    , wds_pairs_exception
    , SQLException
    {
        //=========================================================================
        // Get the page actions of the page that navigated to here.
        //=========================================================================
        mde_actions     l_last_page_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        mde_action_item l_last_page_action  = l_last_page_actions.get_action_item( 0);
        return l_last_page_action.action_button_text();
    }

    protected wds_hash getScreenFilter()
    {
        m_log.debug("mde_action_search_request::getScreenFilter: enter");
        return null;
    }
    
    protected boolean autoSubmit()
    {
        m_log.debug( "mde_action_search_request::autoSubmit: false");
        return false;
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
        m_log.debug( "mde_action_search_request::execute_page");
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        if( m_request.getParameter( "I") != null)
        {
            m_log.debug( "mde_action_search_request::mde_action_search_request create new wds_hash l_pks.");
            m_log.debug( "mde_action_search_request::mde_action_search_request param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_pk = new wds_hash (m_request.getParameter( "I"));
            m_PRES_ID     = l_pk.getSingleInt( "WG_PRESENTATION_ID");
            m_url_args += "&I=" + m_request.getParameter( "I");
        }
        else
        {
            m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
            m_url_args += "&PRES_ID=" + m_page.getParameterString( "PRES_ID");
        }
        m_url_args += "&AID=" + m_page.getParameterString( "AID");

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0, "search_screen_seq", true);
        
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        if( m_page.isDebug()) m_pres.dump( m_out);

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        
        //=========================================================================
        // Now render a form for the screen:
        //=========================================================================
        m_scrn = (mde_screen)l_screens.get( 0);
        m_scrn.header( m_out);
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());

        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This action or action class action_search_request is intended to run with a presentation with one screen.");

        //=========================================================================
        // Add Our Breadcrumb
        //=========================================================================
        if( m_bAddBreadcrumb)
        {
            m_page.session().addBreadcrumb( "SRQ" + m_page.getParameterString( "AID")
                                          , "Search " + m_scrn.description()
                                          , m_page.return_this_page( m_url_args));
            if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
            m_page.writeSession();
        }

        //=========================================================================
        // Get the page actions of the page that navigated to here.
        //=========================================================================
        //mde_actions     l_last_page_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        //mde_action_item l_last_page_action  = l_last_page_actions.get_action_item( 0);

        //=========================================================================
        // Get the page actions
        //=========================================================================
        mde_actions l_page_actions = m_scrn.get_page_actions();
        if( m_page.isDebug()) m_scrn.dump( m_out); // Make sure you called get_page_actions from mde_screen.

        //=========================================================================
        // Creating the calling form
        //=========================================================================
        wds_form l_form = new wds_form ( m_out, f_default_form_name, m_next_page);
        wds_query temp = m_scrn.get_wds_group_query(); // create validation group query
        m_log.debug( "mde_action_search_request::execute_page: setGroupQuery: " + temp.num_rows());
        l_form.setGroupQuery(temp);
        l_form.setPrefix(""); // because search screens use no prefix, will set it as a null string
        //l_form.setSubmitButtonText( l_last_page_action.action_button_text());
        l_form.setSubmitButtonText( get_submit_text());
        
        wds_hash l_filter = getScreenFilter();
        if(    (m_page.isDebug())
            && (l_filter != null))
            m_pres.sdebug( l_filter.htmlDump( "wds_hash: l_filter"));

        m_scrn.load_form( m_page.session()
                        , l_form
                        , ""
                        , ""
                        , false
                        , false
                        , (m_request.getParameter( "self") == null ? null : new wds_hash( m_request))
                        , mde_fields.m_scr_search_screen_seq
                        , null
                        , 0
                        , l_filter
                        , null
                        , null
                        );

        //l_form.add( new wds_transparent (l_form, "R", m_page.pass_return_page()));
        l_form.add( new wds_transparent (l_form, "AID", m_page.getParameterString( "AID")));
        if( m_request.getParameter( "FRMNAME") != null)
            l_form.add( new wds_transparent (l_form, "FRMNAME", m_request.getParameter( "FRMNAME")));
        if( m_request.getParameter( "FLDNAME") != null)
            l_form.add( new wds_transparent (l_form, "FLDNAME", m_request.getParameter( "FLDNAME")));

        if( m_request.getParameter( "FILTERNAMES") != null)
            l_form.add( new wds_transparent (l_form, "FILTERNAMES", m_request.getParameter( "FILTERNAMES")));
        if( m_request.getParameter( "FILTERVALUES") != null)
            l_form.add( new wds_transparent (l_form, "FILTERVALUES", m_request.getParameter( "FILTERVALUES")));

        //m_out.println( "<div class=\"breadcrumb-links\">");
        //m_out.println( "<a href=\"" + wds_utils.decrypt( m_page.pass_return_page()) + "\">Back</a>");
        //m_out.println( "</div>");

        if( showPageActions())
            l_page_actions.generate_html( m_out
                                        , m_page
                                        , m_PRES_ID
                                        , ""
                                        );

        if( m_bAddBreadcrumb == false)
        //=====================================================================
        // This is the mde_action_find_request sub class I am assuming
        //=====================================================================
        {
            l_form.add( new wds_transparent( l_form, "FLDNAME", m_page.getParameterString( "FLDNAME")));
            l_form.add( new wds_transparent( l_form, "FRMNAME", m_page.getParameterString( "FRMNAME")));
        }

        if( m_page.isDebug())
            m_pres.sdebug( l_form.htmlDump( "Main Form"));
        beforeRenderingForm( l_form);

        l_form.render_all();

        boolean l_bAutoSubmit = autoSubmit();        
        m_log.debug( "mde_action_search_request::execute_page: check auto: " + l_bAutoSubmit);
        if( l_bAutoSubmit)
        {
            if( !m_page.isDebug())
            {
                m_out.println( "<script language=\"JavaScript\">");
                m_out.println( "process" + l_form.form_name() + "( document." + l_form.form_name() + ", false);");
                m_out.println( "</script>");
            }
        }
    }

    protected boolean showPageActions()
    { return true; }

    protected boolean m_bAddBreadcrumb = true;
    protected String  m_next_page      = "action_search_results.jsp";
}
