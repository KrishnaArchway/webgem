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
 * This is a parent child screen that uses a primary key value for a screen
 * this will show a grid of one entry combined with a grid result set of multiple
 * child records.  It will present a wrectangular form that represents the rows
 * and columns of the data returned in the the query of the record set.
 *
 * This query is determined implicitly from the Meta Data setup.  The actual
 * form elements show are the same form elements shown on any update class of
 * actions except that it will be laid out horizontally.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_grid_request_base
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
    public mde_action_grid_request_base( HttpSession          a_session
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

    void render_form( wds_form l_form, wds_query l_load_query, int l_NumPerRow)
    throws wds_form_exception
    , wds_stream_exception
    {
        throw new mde_form_exception ( m_scrn,"mde_action_grid_request_base::render_form must be overridden by deriving class");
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
        m_log.debug( "mde_action_grid_request_base::execute_page: enter");
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = m_page.getParameterInt( "PRES_ID");
        m_url_args += "&PRES_ID=" + m_PRES_ID;

        m_log.debug( "mde_action_grid_request_base::execute_page: m_PRES_ID: " + m_PRES_ID);

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        //if( m_page.isDebug()) m_out.print( m_pres.metaDataXML());
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        m_log.debug( "mde_action_grid_request_base::execute_page: m_pres set");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        m_log.debug( "mde_action_grid_request_base::execute_page: checking screens");
        if( l_screens.size() == 2)
        {
            //=====================================================================
            // The single record at the top
            //=====================================================================
            // Crete SQL for the single grid item
            m_log.debug( "mde_action_grid_request_base::execute_page create new wds_hash l_srch_vars.");
            m_log.debug( "mde_action_grid_request_base::execute_page param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_srch_vars = new wds_hash (m_request.getParameter( "I"));
            m_log.debug( "mde_action_grid_request_base::execute_page: get 0");
            m_scrn = (mde_screen)l_screens.get( 0);
            m_scrn.header( m_out);
            //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
            //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());
            m_page.session().addBreadcrumb( "GRQ" + m_page.getParameterString( "AID")
                                          , m_scrn.description()
                                          , m_page.return_this_page( m_url_args));
            if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
            m_page.writeSession();


            if( m_page.isDebug()) l_srch_vars.dump( m_out);
            m_log.debug( "mde_action_grid_request_base::execute_page: selecting grid");
            String l_sql = m_scrn.grid_select( m_page.session()
                                             , l_srch_vars
                                             , "");
            if( m_page.isDebug()) m_out.println( "<h4>PK Select Sql</h4><pre>" + l_sql + "</pre>");
            wds_xml_query l_select_results = new wds_xml_query( m_pres.db().select( l_sql));
            if( m_page.isDebug()) l_select_results.htmlXmlOut( m_out);

            // Now consolidate date into one last MXL document
            mde_pres_report l_report = new mde_pres_report( m_pres, l_select_results.get_wds_xml_doc());
            if( m_page.isDebug()) l_select_results.htmlXmlOut( m_out);
            wds_xml_doc l_rep_doc = l_report.getGridXML( m_scrn
                                                       , l_srch_vars.encrypt()
                                                       , m_page.getParameterString( "AID")
                                                       ,   m_request.getParameter( "FK") != null
                                                         ? m_request.getParameter( "FK")
                                                         : ""
                                                       );
            if( m_page.isDebug()) l_rep_doc.htmlXmlOut( m_out);

            // Transform into browser XHTML
            l_rep_doc.transform( properties().http_base() 
                               + "/xlt/action_grid_request.xlt"
                               , m_out_writer);

            //=====================================================================
            // The editable grid
            //=====================================================================
            m_log.debug( "mde_action_grid_request_base::execute_page(2) create new wds_hash l_srch_vars.");
            m_log.debug( "mde_action_grid_request_base::execute_page(2) param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_pks = new wds_hash ( m_page.getParameterString( "I"));
            m_pres.set_fks( l_pks);
            if( m_page.isDebug()) l_pks.dump( m_out);

            m_scrn = (mde_screen)l_screens.get( 1);
            m_scrn.header( m_out);
            //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
            //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());

            mde_actions l_page_actions = m_scrn.get_page_actions();
            wds_query l_load_query = m_scrn.load_values_foreign( m_page.session(), l_pks);

            if( m_page.isDebug()) m_scrn.dump( m_out);
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Second Page Load Matrix</h4>");
                l_load_query.dump( m_out);
            }
            //if( m_page.isDebug()) (new wds_xml_query (l_load_query)).htmlXmlOut( m_out);

            if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration:(2) " + m_now.elapsed() + "</h4>");
            wds_form l_form = new wds_form ( m_out, f_default_form_name, "action_grid_response.jsp");
            // do not know if this will work here, non of the subclasses call execute_page,
            // nor do they render the form themselves
//            wds_query temp = m_scrn.get_wds_group_query(); // create validation group query
//            l_form.setGroupQuery(temp);
            l_page_actions.generate_html( m_out
                                        , m_page
                                        , m_PRES_ID
                                        , ""
                                        );

            if( m_page.isDebug()) m_out.println( "<h1>Number of query rows: " + l_load_query.num_rows() + "</h1>");
            int l_NumPerRow = 0;
            for( int j = 0; j < l_load_query.num_rows(); ++j)
            {
                wds_hash l_fks = m_scrn.getPKs( l_load_query, j);
                if( m_page.isDebug()) m_out.println( "<h1>FKs</h1>");
                if( m_page.isDebug()) l_fks.dump( m_out);

                String l_prefix = "R_" + j;
                //l_form.setPrefix(l_prefix); // with prefix being set for each row, the validation output
                                              // will not work for the form created
                m_scrn.load_form( m_page.session()
                                , l_form
                                , l_fks.encrypt()
                                , l_prefix
                                , false
                                , false
                                , (m_request.getParameter( "self") != null ? new wds_hash( m_request) : null)
                                , ""
                                , l_load_query
                                , j);
                //if( m_page.isDebug()) m_out.println( l_form.htmlDump( "Second Form Query"));

                // This needs to be done after the form has been loaded.

                l_form.add( new wds_transparent( l_form, "K_" + j, l_fks.encrypt()));

                int l_list_offset = l_form.list().size();
                if( l_NumPerRow == 0)
                    l_NumPerRow = l_list_offset;
                if( m_page.isDebug()) m_out.println( "<h1>l_NumPerRow: " + l_NumPerRow + "</h1>");

                //if( m_page.isDebug()) (new wds_xml_query (l_load_query)).htmlXmlOut( m_out);
                //if( m_page.isDebug()) m_out.println( "<h2>The load query dump</h2>");
                //if( m_page.isDebug()) l_load_query.dump( m_out);
                //if( m_page.isDebug()) m_out.println( "<h2>Form Dump</h2>");
                //if( m_page.isDebug()) m_out.println( "<pre>");
                //if( m_page.isDebug()) l_form.dump( m_out, "Form Dump --> ");
                //if( m_page.isDebug()) m_out.println( "</pre>");
                //if( m_page.isDebug()) l_form.load_values( l_load_query, j, l_list_offset);
                //l_form.add( new wds_transparent (l_form, "R", request.getParameter( "R")));
            }
            if( m_page.isDebug()) m_out.println( "<h1>End of query loop: " + l_load_query.num_rows() + "</h1>");
            if( l_load_query.num_rows() > 0)
            {
                //if( m_page.isDebug()) m_out.println( "<h1>LOADING FORM</h1>");
                //if( m_page.isDebug()) m_out.println( l_form.htmlDump( "Rendering Form"));
                l_form.add( new wds_transparent (l_form, "size", "" + l_load_query.num_rows()));
                l_form.add( new wds_transparent (l_form, "AID", m_page.getParameterString( "AID")));
                if( m_page.isDebug()) m_out.println( "<h4>Timestamp Iteration:(3) " + m_now.elapsed() + "</h4>");

                mde_actions     l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
                mde_action_item l_action  = l_actions.get_action_item( 0);
                l_form.setSubmitButtonText( l_action.action_button_text());

                //if( m_page.isDebug()) m_out.print( l_form.htmlDump( "MAIN FORM"));
                render_form( l_form, l_load_query, l_NumPerRow);
            }
            else
                m_out.println( "<h4>No Results Found</h4>");
        }
        else
        {
            m_scrn = (mde_screen)l_screens.get( 0);

            if( l_screens.size() != 2)
                throw new mde_form_exception ( m_scrn,"This action or action class action_grid_request is intended to run with a presentation with two screen.");

            m_out.println( "<h4>This was only designed to run for a presentation with a parent and child screen pair</h4>");
        }
    }
}
