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
 * This class provides that overall execution of the main components
 * of searching results.  It was consolidated becuase the action_find
 * class only differs slightly from the action_search class of actions.
 * This will be responsible for assembling the presentation grid and
 * applying a default (and overridable) stylesheet to the results.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_search_base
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
    public mde_action_search_base( HttpSession          a_session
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
        m_out.println( "<H1>mde_action_search_base::execute_page should not be called");
    }
    
    public void UpdateBreadcrumbs()
    throws wds_xml_session_parm_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    , wds_xml_session_exception
    , wds_xml_exception
    {
        m_log.debug( "mde_action_search_base::UpdateBreadcrumbs");
        //=========================================================================
        // Add Our Breadcrumb
        //=========================================================================
        m_page.session().addBreadcrumb( "SRL" + m_page.getParameterString( "AID")
                                      , "Search " + m_scrn.description() + " Results"
                                      , m_page.return_this_page( m_url_args));
        m_page.writeSession();
    }

    /**
     * This gives derrived classes a shot at altering the form
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_search_base::beforeRenderingForm");
        a_form.addExtraResetButton();
        a_form.resetURL( "?t=t" + m_url_args);
        //a_form.addExtraBackButton();
        a_form.addExtraBackURL( m_page.session().get_next_to_last_bc_url());
    }

    /**
     * This is so a derrived class can force the Submit button to be
     * something else.
     */ 
    protected String get_submit_text( String a_value)
    {
        return a_value;
    }
    
    /**
     * This is used to allow a derriving class to print something
     * before the grid is displayed.
     */
    public void beforeGrid( wds_stream a_out)
    throws wds_stream_exception
    , SQLException
    , wds_xml_session_parm_exception
    {
    }
    
    /**
     * This is used to allow a derriving class to alter the final grid
     * XML preparted for the stylesheet.
     */
    public void alterXMLGrid( wds_xml_doc a_doc)
    {
        // Do Nothing
    }
    
    /**
     * This is used to print a single record at the top of the presentation.
     * We are expecting a passed primery key to the recond that will be shown.
     */
    public void printSearchResults( mde_presentation a_pres
                                  , String           l_passed_fks
                                  , boolean          a_bShowSearchForm
                                  )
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
        m_log.debug("mde_action_search_base::printSearchResults enter");
        //=========================================================================
        // Now render a form for the screen:
        //=========================================================================
        m_scrn.header( m_out);
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");
        //if( m_page.properties().show_page_screen_id()) m_out.println(  m_scrn.stats());

        //=========================================================================
        // Get the page actions of the page that navigated to here.
        //=========================================================================
        mde_actions     l_last_page_actions = new mde_actions( a_pres, m_page.getParameterInt( "AID"));
        mde_action_item l_last_page_action  = l_last_page_actions.get_action_item( 0);

        //=========================================================================
        // Get the page actions
        //=========================================================================
        mde_actions l_page_actions = m_scrn.get_page_actions();
        if( m_page.isDebug()) m_scrn.dump( m_out); // Make sure you called get_page_actions from mde_screen.
        if( m_page.isDebug()) l_page_actions.dump( m_out);

        //=========================================================================
        // Establish the search criteria
        //=========================================================================
        wds_hash l_srch_vars = null;
        if( m_request.getParameter( "filter") != null)
        {
            m_log.debug( "mde_action_search_base::printSearchResults: create new wds_hash l_srch_vars.");
            m_log.debug( "mde_action_search_base::printSearchResults: param: " + m_page.getParameterString( "filter") + ".");
            l_srch_vars = new wds_hash (m_page.getParameterString( "filter"));
        }
        else if(    (m_request.getParameter( "PRES_ID") != null)
                 && (m_request.getParameter( "I") != null))
        {
            m_log.debug( "mde_action_search_base::printSearchResults:(2) create new wds_hash l_srch_vars.");
            m_log.debug( "mde_action_search_base::printSearchResults:(2) param: " + m_page.getParameterString( "I") + ".");
            l_srch_vars = new wds_hash( m_page.getParameterString( "I"));
        }
        else if( m_request.getParameter( "PRES_ID") != null)
            l_srch_vars = m_scrn.get_search_hash( m_request);
        else if( m_request.getParameter( "I") != null)
            l_srch_vars = m_scrn.get_search_hash( m_request);

        m_url_args += "&filter=" + l_srch_vars.encrypt();
        UpdateBreadcrumbs();
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);

        if( m_page.isDebug())
        {
            m_out.println( "<h4>Search Parameters</h4>");
            l_srch_vars.dump( m_out);
        }

        if( m_page.isDebug()) m_scrn.dump( m_out);

        //=========================================================================
        // Creating the search FORM
        //=========================================================================
        m_pres.sdebug( "<h4>Search Form</h4>");
        if( a_bShowSearchForm)
        {
            m_log.debug("mde_action_search_base::printSearchResults: search form if:entered: " + m_this_page);
            wds_form l_form = new wds_form ( m_out, f_default_form_name, m_this_page);
            m_log.debug("mde_action_search_base::printSearchResults: search form if:before call m_scrn.get_wds_group_query");
            wds_query temp = m_scrn.get_wds_group_query();
            m_log.debug("mde_action_search_base:: get_wds_group_query");
            if( m_page.isDebug())
            {
                if( temp == null)
                    m_out.println( "<h4>No Group Query</h4>");
                else
                {
                    m_out.println( "<h4>Group Query</h4>");
                    temp.dump( m_out);
                }
            }

            m_log.debug("mde_action_search_base::printSearchResults: setting things");
            l_form.setGroupQuery(temp);
            l_form.setPrefix(""); // because search screens use no prefix, will set it as a null string
            l_form.setSubmitButtonText( get_submit_text( l_last_page_action.action_button_text()));

            m_log.debug("mde_action_search_base::printSearchResults: load_form");
            m_scrn.load_form( m_page.session()                         // a_session        
                                , l_form                               // a_form           
                                , ""                                   // a_pks            
                                , ""                                   // a_prefix         
                                , false                                // a_bForceWriteable
                                , false                                // a_bForceReadOnly 
                                , new wds_hash( m_request)             // a_request        
                                , mde_fields.m_scr_search_screen_seq   // a_filterSeq      
                                , null                                 // a_vals           
                                , 0                                    // a_row            
                                , l_srch_vars                          // a_filter         
                                , null                                 // a_fks            
                                , null                                 // a_fks2           
                                );

            l_form.load_request( m_request);

            m_log.debug("mde_action_search_base::printSearchResults: add extra vars");
            l_form.add( new wds_transparent (l_form, "AID", m_page.getParameterString( "AID")));
            if( m_request.getParameter( "FRMNAME") != null)
                l_form.add( new wds_transparent (l_form, "FRMNAME", m_request.getParameter( "FRMNAME")));
            if( m_request.getParameter( "FLDNAME") != null)
                l_form.add( new wds_transparent (l_form, "FLDNAME", m_request.getParameter( "FLDNAME")));

            if( m_request.getParameter( "FILTERNAMES") != null)
                l_form.add( new wds_transparent (l_form, "FILTERNAMES", m_request.getParameter( "FILTERNAMES")));
            if( m_request.getParameter( "FILTERVALUES") != null)
                l_form.add( new wds_transparent (l_form, "FILTERVALUES", m_request.getParameter( "FILTERVALUES")));

            l_form.add( new wds_transparent (l_form, "AID", m_page.getParameterString( "AID")));

            beforeRenderingForm( l_form);
            m_log.debug("mde_action_search_base::printSearchResults: after beforeRenderingForm");
            
            l_form.render_all();
            m_log.debug("mde_action_search_base::printSearchResults: after render_all ");

            if(    m_page.isDebug()
                && (m_request.getParameter( "filter") != null))
                m_out.println( "<h4>Filter:</h4><pre>" + wds_utils.decrypt( m_request.getParameter( "filter")) + "</pre>");

            m_log.debug("mde_action_search_base::printSearchResults: leave");
        }
        m_pres.sdebug( "<h4>After Search Form</h4>");

        beforeGrid( m_out);

        //=========================================================================
        // Creating the GRID
        //=========================================================================
        m_pres.sdebug( "<h4>Creating Grid</h4>");
        wds_query l_wds_query = null;
        int l_start_row = (m_request.getParameter( "br") == null ? 0 : Integer.parseInt( m_request.getParameter( "br")));
            l_start_row = ( l_start_row < 0 ) ? 0 : l_start_row;
                                 
        String l_grid_header = "";
        m_pres.sdebug( "<h4>Get Data</h4>");
        if( m_scrn.alternate_grid_proc().length() == 0)
        {
            m_pres.sdebug( "<h4>Use Select</h4>");
            m_log.debug("mde_action_search_base::printSearchResults: using grid_select");
            String l_sql = m_scrn.grid_select( m_page.session()
                                             , l_srch_vars
                                             , ( m_request.getParameter( "ob") == null
                                               ? ""
                                               : m_request.getParameter( "ob")));
            //if( m_request.getParameter( "ob") != null)
            //    l_sql += " order by " + m_request.getParameter( "ob");
            if( m_page.isDebug()) m_out.println( "<h4>Select Sql</h4><pre>" + l_sql + "</pre>");

            //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 3a: " + m_now.elapsed() + "</h4>");
            if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 3c: " + m_now.elapsed() + "</h4>"
                                               + "<p><b>Start Row</b>: " + l_start_row
                                               + "<b>Last Row</b>: " + (l_start_row + m_scrn.get_max_grid_size())
                                               + "</p>"
                                               );
            m_log.debug("mde_action_search_base::printSearchResults: selecting grid_select");
            l_wds_query = a_pres.db().select( l_sql, l_start_row, l_start_row + m_scrn.get_max_grid_size());
        }
        else
        {
            m_pres.sdebug( "<h4>Alternate Procedure</h4>");
            String l_sql = m_scrn.grid_select( m_page.session()
                                             , l_srch_vars
                                             , ( m_request.getParameter( "ob") == null
                                               ? ""
                                               : m_request.getParameter( "ob")));
            m_pres.sdebug( "<h4>SQL Found: " + l_sql + "</h4>");
            int l_iFromPosition = l_sql.indexOf( "\nfrom ");
            m_pres.sdebug( "<h4>Expected Cursor Column Order</h4><pre>" + l_sql.substring( 7, l_iFromPosition) + "</pre>");

            m_log.debug("mde_action_search_base::printSearchResults: using alternate_grid_proc");
            wds_oracle_sp l_sp = new wds_oracle_sp ( a_pres.get_base_connection()
                                                   , m_scrn.alternate_grid_proc()
                                                   , m_scrn.alternate_grid_num_parms()
                                                   );
            m_log.debug("mde_action_search_base::printSearchResults: using get_proc_grid_search_filled");
            int l_iOutIdx = m_scrn.get_proc_grid_search_filled( new wds_hash( m_request), l_sp, "", null);

            if( m_page.isDebug()) m_out.println( "<h1>CP 001: " + l_iOutIdx + "</h1>");
            if( m_page.isDebug()) l_sp.dump( m_out);
            m_log.debug("mde_action_search_base::printSearchResults: excute sp");
            l_sp.execute();
            if( m_page.isDebug()) l_sp.dump( m_out);
            if( m_page.isDebug()) m_out.println( "<h1>CP 002</h1>");
            m_log.debug( "mde_action_search_base::printSearchResults: CP006");

            int    l_sqlcode = l_sp.getOutInt(    l_iOutIdx);
            if( m_page.isDebug()) m_out.println( "<h1>CP 003: " + l_sqlcode + "</h1>");
            String l_sqlerrm = l_sp.getOutString( l_iOutIdx + 1);
            if( m_page.isDebug()) m_out.println( "<h1>CP 004: " + l_sqlerrm + "</h1>");
            l_grid_header = l_sqlerrm;

            l_wds_query = l_sp.getQuery( l_start_row, l_start_row + m_scrn.get_max_grid_size());
            l_sp.closeStmt();
        }
        m_log.debug("mde_action_search_base::printSearchResults: got l_wds_query");
        if( m_page.isDebug()) l_wds_query.dump( m_out);
        if( l_wds_query.num_rows() > 0)
        {
            m_log.debug("mde_action_search_base::printSearchResults: l_wds_query.num_rows() > 0");
            if( m_page.isDebug()) m_out.println( "<h4>l_wds_query XML Rowset</h4>");
            if( m_page.isDebug()) (new wds_xml_query( l_wds_query)).htmlXmlOut( m_out);

            //m_log.debug("mde_action_search_base::printSearchResults: CPA2");
            Vector l_ea = wds_xml_pres_query.extra_attributes( m_PRES_ID
                                                             , m_scrn.wg_screen_id()
                                                             , Integer.parseInt( l_last_page_action.wg_screen_action_id())
                                                             );

            //for( int x = 0; x < l_ea.size(); ++x)
            //{
            //    wds_ro_pair l_pair = (wds_ro_pair)l_ea.get( x);
            //    m_out.println( "<h2>val: " + l_pair.first() + " : " + l_pair.second() + "</h2>");
            //}

            //m_log.debug("mde_action_search_base::printSearchResults: CPA3");
            if( m_request.getParameter( "ob") != null)
                l_ea.add( new wds_ro_pair( "ob", m_request.getParameter( "ob")));
            wds_xml_pres_query  l_select_results = new wds_xml_pres_query( l_wds_query, l_ea);

            //=========================================================================
            // Create ab XML Document from the results...
            //=========================================================================
            //DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
            //DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
            //wds_xml_doc     l_temp_doc       = new wds_xml_doc( l_docb.parse( new ByteArrayInputStream (l_select_results.getString().getBytes())));

            //m_log.debug("mde_action_search_base::printSearchResults: CPA4");
            wds_xml_doc l_temp_doc = l_select_results.get_wds_xml_doc();
            if( m_page.isDebug()) m_out.println( "<h4>XML Rowset</h4>");
            if( m_page.isDebug()) l_temp_doc.htmlXmlOut( m_out);

            //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 4: " + m_now.elapsed() + "</h4>");

            //=========================================================================
            // Create a report from the presentation: combines some meta data with
            // result XML structure.
            //=========================================================================
            //m_log.debug("mde_action_search_base::printSearchResults: CPA5");
            mde_pres_report l_report         = new mde_pres_report( a_pres, l_temp_doc);
            //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 5: " + m_now.elapsed() + "</h4>");
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Calling getGridXML</h4>");
                m_out.println( "<table cellspacing=\"0\" border=\"2\">");
                m_out.println( "<tr><td>m_scrn is null</td><td>"              + (m_scrn == null                            ? "Yes" : "No") + "</td></tr>");
                m_out.println( "<tr><td>l_srch_vars null</td><td>"            + (l_srch_vars == null                       ? "Yes" : "No") + "</td></tr>");
                m_out.println( "<tr><td>m_page.getParameterString()</td><td>" + (m_page.getParameterString( "AID") == null ? "Yes" : "No") + "</td></tr>");
                m_out.println( "<tr><td>getSkinDir() is null</td><td>"        + (getSkinDir() == null                      ? "Yes" : "No") + "</td></tr>");
                m_out.println( "<tr><td>getSkinDir()</td><td>"                + getSkinDir()                                               + "</td></tr>");
                m_out.println( "</table>");
            }

            //=========================================================================
            // Get a final XML document out which is the two combined.
            //=========================================================================
            wds_xml_doc     l_rep_doc        = l_report.getGridXML( m_scrn
                                                                  , l_srch_vars.encrypt()
                                                                  , m_page.getParameterString( "AID")
                                                                  , l_passed_fks
                                                                  , m_request.getParameter( "FLDNAME") != null
                                                                    ? m_request.getParameter( "FLDNAME")
                                                                    : ""
                                                                  , m_request.getParameter( "FRMNAME") != null
                                                                    ? m_request.getParameter( "FRMNAME")
                                                                    : ""
                                                                  , m_request.getParameter( "FILTERNAMES") != null
                                                                    ? m_request.getParameter( "FILTERNAMES")
                                                                    : ""
                                                                  , m_request.getParameter( "FILTERVALUES") != null
                                                                    ? m_request.getParameter( "FILTERVALUES")
                                                                    : ""
                                                                  , getSkinDir()
                                                                  );
            if( m_page.isDebug()) m_out.println( "<h4>Calling alterXMLGrid</h4>");
            alterXMLGrid( l_rep_doc);
            
            //m_log.debug("mde_action_search_base::printSearchResults: CPA6");
            if( m_page.isDebug()) m_out.println( "<h4>getGridXML ret</h4>");
            //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 6: " + m_now.elapsed() + "</h4>");
            //if( m_page.isDebug()) m_out.println( "<h1>Select Report</h1>");
            if( m_page.isDebug()) l_rep_doc.htmlXmlOut( m_out);
            String l_filter = "";
            if(    (m_request.getParameter( "PRES_ID") != null)
                && (m_request.getParameter( "I") != null))
            {
                l_filter = m_request.getParameter( "I");
                if( m_page.isDebug())
                    m_out.println( "<h4>Setting filter: " + l_filter + "</h4>");
            }
            //m_log.debug("mde_action_search_base::printSearchResults: CPA7");
            l_page_actions.generate_html( m_out
                                        , m_page
                                        , m_PRES_ID
                                        , l_filter
                                        );
                                        
            //m_log.debug("mde_action_search_base::printSearchResults: CPA8");
            if(    (l_grid_header != null)
                && (!l_grid_header.equals( "0"))
                && (l_grid_header.length() > 0))
                m_out.println( l_grid_header);

            //=========================================================================
            // Now transform it into a report...
            //=========================================================================
            //m_log.debug("mde_action_search_base::printSearchResults: CPA9");
            if( m_page.isDebug()) m_out.println( "<h4>STYLE SHEET USED</h4><pre>: " + get_grid_xml_stylesheet() + "</pre>");
            l_rep_doc.transform( get_grid_xml_stylesheet(), m_out_writer);
            //m_log.debug("mde_action_search_base::printSearchResults: CPA10");
        }
        else
        {
            m_log.debug("mde_action_search_base::printSearchResults: l_wds_query.num_rows() > 0");
            //m_out.println( "<div class=\"breadcrumb-links\">");
            //m_out.println( "<a href=\"" + wds_utils.decrypt( m_page.pass_return_page()) + "\">Back</a>");
            //m_out.println( "</div>");

            //m_log.debug("mde_action_search_base::printSearchResults: CPB1");
            String l_filter = "";
            if(    (m_request.getParameter( "PRES_ID") != null)
                && (m_request.getParameter( "I") != null))
            {
                l_filter = m_request.getParameter( "I");
                if( m_page.isDebug())
                    m_out.println( "<h4>Setting filter: " + l_filter + "</h4>");
            }
            //m_log.debug("mde_action_search_base::printSearchResults: CPB2");
            l_page_actions.generate_html( m_out
                                        , m_page
                                        , m_PRES_ID
                                        , l_filter
                                        );

            //m_log.debug("mde_action_search_base::printSearchResults: CPB3");
            m_out.println( "<div class=\"no-results-found\">No Records Found</div>");
            //m_log.debug("mde_action_search_base::printSearchResults: CPB4");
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
        m_log.debug( "mde_action_search_base::get_grid_xml_stylesheet");
        if(    (m_scrn != null)
            && (m_scrn.alternate_grid_xlt().length() > 0))
            return (properties().http_base() + "/xlt/" + m_scrn.alternate_grid_xlt());
        
        return (properties().http_base() + "/xlt/action_search_results.xlt");
    }

    protected String m_this_page      = "action_search_results.jsp";
}
