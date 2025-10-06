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
 * This is a base class provide for the action_update_request class of
 * actions.  It provides a fomrUpdateScreen function that can be used
 * as a common form generator for all of the action_update_request class
 * of actions.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_update_request_base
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
    public mde_action_update_request_base( HttpSession          a_session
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
        m_out.println( "<h1>mde_action_add_request_base::execute_page: NOT IMPLEMENTED</h1>");
    }

    /*
     * This is used to print a single record at the top of the presentation.
     * We are expecting a passed primery key to the recond that will be shown.
     */
    public void formUpdateScreen( mde_presentation a_pres, wds_hash l_pks)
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
        m_log.debug( "CP: 001");
        m_scrn.header( m_out);
        m_log.debug( "CP: 002");
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());;
        
        m_log.debug( "CP: 003");
        m_page.session().addBreadcrumb( "URQ" + m_page.getParameterString( "AID")
                                      , m_scrn.description()
                                      , m_page.return_this_page( m_url_args));
        m_log.debug( "CP: 004");
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        m_log.debug( "CP: 005");
        m_page.writeSession();

        m_log.debug( "CP: 006");
        mde_actions l_actions = new mde_actions( a_pres, m_page.getParameterInt( "AID"));
        m_log.debug( "CP: 007");
        mde_action_item l_action = l_actions.get_action_item( 0);

        m_log.debug( "CP: 008");
        mde_actions m_page_actions = m_scrn.get_page_actions();

        m_log.debug( "CP: 009");
        wds_query l_load_query = m_scrn.load_values_primary( m_page.session(), l_pks);
        if( m_page.isDebug()) l_load_query.dump( m_out);
        if( l_load_query.num_rows() != 1)
            throw new mde_form_exception ( m_scrn,"** UNEXPECTED: Update load query does not return exactly one row. It is returning " + l_load_query.num_rows() + " rows.  Try checking generated SQL in debug mode.  It will show the SQL getting generated from the META-DATA.  This needs to be altered so only 1 row will be returned.");
        m_log.debug( "CP: 010");

        m_log.debug( "CP: 011");
        if( m_page.isDebug()) m_scrn.dump( m_out);
        //if( m_page.isDebug()) (new wds_xml_query (l_load_query)).htmlXmlOut( m_out);

        //if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration:(2) " + m_now.elapsed() + "</h4>");
        m_log.debug( "CP: 012");
        wds_form l_form = new wds_form ( m_out, f_default_form_name, m_next_page);
        m_log.debug( "CP: 013");
        l_form.setSubmitButtonText( l_action.action_button_text());

        m_log.debug( "CP: 014");
        if( m_page.isDebug()) m_out.println( "<h1>Number of query rows: " + l_load_query.num_rows() + "</h1>");

        int j = 0;
        m_log.debug( "CP: 015");
        wds_hash l_fks = m_scrn.getPKs( l_load_query, j);
        if( m_page.isDebug()) m_out.println( "<h1>FKs</h1>");
        if( m_page.isDebug()) l_fks.dump( m_out);

        String l_prefix = "K_0";
        m_log.debug( "CP: 016");
        wds_query temp = m_scrn.get_wds_group_query(); // create validation group query
        m_log.debug( "CP: 002");
        l_form.setGroupQuery(temp);
        m_log.debug( "CP: 017");
        l_form.setPrefix(l_prefix); 
        m_log.debug( "CP: 018");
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
        l_form.add( new wds_transparent (l_form, "AID", m_page.getParameterString( "AID")));
        //l_form.add( new wds_transparent (l_form, "R", m_page.getParameterString( "R")));

        //m_out.println( "<div class=\"breadcrumb-links\">");
        //m_out.println( "<a href=\"" + wds_utils.decrypt( m_page.pass_return_page()) + "\">Back</a>");
        //m_out.println( "</div>");

        //=====================================================================
        // DAE: 7/21/05: Nick, Anu and I agreed that we don't need to show page
        // actions on the update screens.
        //=====================================================================
        //m_page_actions.generate_html( m_out
        //                            , m_page
        //                            , m_PRES_ID
        //                            , ( m_request.getParameter( "I") != null 
        //                              ? m_request.getParameter( "I")
        //                              : ( m_request.getParameter( "FK") != null
        //                                ? m_request.getParameter( "FK")
        //                                : ""))
        //                            );
        //=====================================================================

        beforeRenderingForm( l_form);
        l_form.render_all();
    }

    /**
     * This will call the super class.
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_update_request_base::beforeRenderingForm: enter");
        a_form.addExtraButtons();
    }
    
    protected String m_next_page = "action_update_response.jsp";
}
