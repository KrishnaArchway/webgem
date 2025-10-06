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
 * This is the base class ofr the action_procedure_request class of actions.
 * as a base object of the wds_presentation class.  It provides for the bulk
 * of the processing for the action allowing derrived classes to provide a
 * slightly different spin on the presentation and execution of the action.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_procedure_request_base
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
    public mde_action_procedure_request_base( HttpSession          a_session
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

    /*
     * This is used to print a single record at the top of the presentation.
     * We are expecting a passed primery key to the recond that will be shown.
     */
    public mde_presentation preparePresentation()
    throws wds_pairs_exception
    , wds_oracle_exception
    , wds_stream_exception
    , wds_xml_session_parm_exception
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
    {
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        if( m_request.getParameter( "self") != null)
        {
            m_PRES_ID = m_page.getParameterInt( "PRES_ID");
            m_url_args += "&PRES_ID=" + m_PRES_ID;

			/*Added by Shrinivas for heat ticket# 150270 */
			m_url_args += "&I=" + wds_utils.encrypt( "WG_PRESENTATION_ID=" + m_PRES_ID);
			/*Ends */

        }
        else
        {
            m_log.debug( "mde_action_procedure_request_base::preparePresentation create new wds_hash l_pk.");
            m_log.debug( "mde_action_procedure_request_base::preparePresentation param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_pk = new wds_hash (m_request.getParameter( "I"));
            m_PRES_ID = l_pk.getSingleInt( "WG_PRESENTATION_ID");
            m_url_args += "&I=" + m_page.getParameterString( "I");
        }

        //=====================================================================
        // Prespare the Presentation and Screens
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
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

        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This action or action class action_procedure_request is intended to run with a presentation with one screen.");

        return m_pres;
    }
    
    protected void beforeRenderingForm( wds_form a_form)
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    , mde_form_exception
    {
        m_log.debug( "mde_action_procedure_request_base::beforeRenderingForm");
        // Dont do anything in the base.
        wds_hash l_url_hash = new wds_hash ();
        l_url_hash.add( "WG_PRESENTATION_ID", "" + m_pres.wg_presentation_id());
        a_form.resetURL( "?I="
                       + l_url_hash.encrypt()
                       + "&AID="
                       + m_page.getParameterString( "AID"));
        a_form.addExtraBackButton();
    }

    /*
     * This is used to print a single record at the top of the presentation.
     * We are expecting a passed primery key to the recond that will be shown.
     */
    public void formRequestScreen( mde_presentation a_pres)
    throws wds_pairs_exception
    , wds_oracle_exception
    , wds_stream_exception
    , wds_xml_session_parm_exception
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
    , wds_xml_exception
    {
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: enter ");
        
        m_scrn.header( m_out);
        
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id())m_out.println(  m_scrn.stats());
        m_page.session().addBreadcrumb( "CRQ" + m_page.getParameterString( "AID")
                                      , m_scrn.description()
                                      , m_page.return_this_page( m_url_args));
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: writingSession ");
        m_page.writeSession();
        mde_actions l_actions = new mde_actions( a_pres, m_page.getParameterInt( "AID"));
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: l_actions size: " + l_actions.num_rows());
        mde_action_item l_action = l_actions.get_action_item( 0);

        mde_actions m_page_actions = m_scrn.get_page_actions();
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: writingSession ");

        if( m_page.isDebug()) m_scrn.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Checkpoint 3: " + m_now.elapsed() + "</h4>");

        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP1 ");
        wds_form l_form = new wds_form ( m_out, f_default_form_name, m_next_page);
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP2 ");
        l_form.setSubmitButtonText( l_action.action_button_text());
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP3 ");

        String l_prefix = "K_0";
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP4 ");
        wds_query temp = m_scrn.get_wds_group_query(); // create validation group query
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP5 ");
        l_form.setGroupQuery(temp);
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP6 ");
        l_form.setPrefix(l_prefix);
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP7 ");
        m_scrn.load_form( m_page.session() // a_session
                        , l_form   // a_form
                        , ""       // a_pks
                        , l_prefix // a_prefix
                        , false    // a_bForceWriteable
                        , false    // a_bForceReadOnly
                        , (m_request.getParameter( "self") != null ? new wds_hash( m_request) : null) // a_request
                        , mde_fields.m_scr_order_seq // a_filterSeq
                        , null     // a_vals
                        , 0        // a_row
                        , null     // a_filter
                        , null      // a_fks
                        , null      // a_fks2
                        );
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP8 ");
        //l_form.add( new wds_transparent( l_form, "R", m_page.pass_return_page()));
        l_form.add( new wds_transparent( l_form, "AID", m_page.getParameterString( "AID")));
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP9 ");
        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Checkpoint 4: " + m_now.elapsed() + "</h4>");

        //m_out.println( "<div class=\"breadcrumb-links\">");
        //m_out.println( "<a href=\"" + wds_utils.decrypt( m_page.pass_return_page()) + "\">Back</a>");
        //m_out.println( "</div>");

        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP10");
        m_page_actions.generate_html( m_out
                                    , m_page
                                    , m_PRES_ID
                                    , ""
                                    );

        m_log.debug( "mde_action_procedure_request_base::beforeRenderingForm: CP11");
        beforeRenderingForm( l_form);
        
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP11");
        l_form.render_all();
        m_log.debug( "mde_action_procedure_request_base::formRequestScreen: CP12");
        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Final: " + m_now.elapsed() + "</h4>");
    }

    protected String  m_next_page = "action_procedure_response.jsp";
}
