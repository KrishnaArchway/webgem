package com.wds.mde_aol;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;
import com.wds.mde.*;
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
import org.apache.log4j.Logger;

/**
 * This action is used to add a record to the database for the table
 * that the screen is maintaining.  The request will generate an HTML
 * form that will collect the data for the insert and call a reponse
 * page to do the actual insert.
 *
 * @see com.wds.mde.mde_presentation
 * @see com.wds.mde.mde_screen
 */
public class mde_action_aol_store_profiles_search
extends mde_action_aol_store_profiles_base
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
    public mde_action_aol_store_profiles_search( HttpSession          a_session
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

    public void execute_action()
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
        Exception l_main_exception = null;
        try
        {
            m_log.debug( "mde_action_aol_store_profiles_search::execute_page (begin).");
            m_out.print( "<script language=\"JavaScript\" src=\"csjs/attr_criteria.js\"></script>");

            insertModuleUsage();
            if( m_page.isDebug()) m_out.println( "<h3>removedCachedQueries( " + (m_page.parameterExists( "WG_PRESENTATION_ID")
                                                                               ? "true"
                                                                               : "false"
                                                                               )
                                                                             + ")</h3>");
            removedCachedQueries( m_page.parameterExists( "WG_PRESENTATION_ID"));
            
            //=============================================================================
            //
            //=============================================================================
            String l_curr_partner_id = "0";
            if( m_page.parameterExists( "PARTNER_ID"))
                l_curr_partner_id = m_page.getParameterString( "PARTNER_ID").equals( wds_form.f_null_option)
                                  ? "0"
                                  : m_page.getParameterString( "PARTNER_ID")
                                  ;
            if( m_page.isDebug()) m_out.print( "<h3>l_curr_partner_id: " + l_curr_partner_id + "</h3>");

            //=============================================================================
            // Screen Title
            //=============================================================================
            m_out.println( "<div class=\"screen-description\">AOL Store Profile Updates - Search</div>");

            //=========================================================================
            // Page Body goes here.
            //=========================================================================
            if( m_page.isDebug()) m_out.print( "<h3>CP0b</h3>");
            Vector l_partner_lov     = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLUpdateStoreProfAttrCmn.partner_lov");
            Vector l_states_lov      = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLUpdateStoreProfAttrCmn.states_lov");
            Vector l_sort_by_lov     = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLUpdateStoreProfiles.sort_by_lov");
            Vector l_pkg_profile_lov = wds_oracle_sp.get_dd_1( m_db.get_base_connection(), "frmAOLUpdateStoreProfiles.pkg_profile_lov", l_curr_partner_id);
            Vector l_attributes_lov  = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLUpdateStoreProfAttrCmn.attributes_lov");

            wds_multi_form l_multi_form = new wds_multi_form (m_out, "main", "action_custom_store_profiles_p.jsp");
            wds_form       l_main_form  = l_multi_form.main_form();
            wds_form       l_form       = l_multi_form.push_form( "f2");

            String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  	  	  					  + "'action_custom_store_profiles.jsp?self=Y'; dalert('x2');"
  	  	  					  + "processmain(document.main, false); dalert('x3');\""
							  ;

            if( m_page.isDebug()) m_out.print( "<h3>CP0c</h3>");
            wds_sel_query l_e = null;
            l_multi_form.add( l_e = new wds_sel_query( l_form, false, "Partner",     "partner_id",   "",      true,  l_partner_lov));
            l_e.setMoreAttrib( l_onChange);
            l_multi_form.add(       new wds_sel_query( l_form, false, "State",       "state_id",     "",      false, l_states_lov));
            l_multi_form.add(       new wds_sel_query( l_form, false, "PKG Profile", "profile_id",   "",      true,  l_pkg_profile_lov));
            l_multi_form.add( l_e = new wds_sel_query( l_form, false, "Sort By",     "sort_by",      "STORE", true,  l_sort_by_lov));
            
            Vector l_status_lov = new Vector ();
            l_status_lov.add( new wds_ro_pair ("A", "Active"));
            l_status_lov.add( new wds_ro_pair ("I", "Inactive"));
            l_multi_form.add( l_e = new wds_sel_query( l_form, false, "Status",      "status",       "A",     false, l_status_lov));
            l_e.set_null( wds_form.f_null_option, "*All");
            
            if( m_page.isDebug()) m_out.print( "<h3>CP0d</h3>");

            if(    (m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set))
                || (m_page.parameterExists( "back")))
                l_form.load_request( m_request);

            l_multi_form.render_all();

            //=========================================================================
            // The Criteria Form Widget
            //=========================================================================
            if( m_page.isDebug()) m_out.print( "<h3>CP22</h3>");
            wds_form_aol_attr_criteria l_criteria = new wds_form_aol_attr_criteria( m_out, "attr_criteria", "", l_attributes_lov
                                                                                  , m_page
                                                                                  , m_db.get_base_connection()
                                                                                  , m_request
                                                                                  , m_out.getWriter()
                                                                                  , l_multi_form
                                                                                  , "action_custom_store_profiles.jsp"
                                                                                  );
            l_criteria.set_cache_prefix( "stprof_");
            l_multi_form.push_form( l_criteria);
            l_criteria.create();
            //if(    (!m_page.parameterExists( "self"))
            //    && (m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set)))
            //    l_criteria.load_request( request);

            //=========================================================================
            // Render the page.
            //=========================================================================
            l_multi_form.render_all();

            //=========================================================================
            // Render the main form.
            //=========================================================================
            l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit"));
            //l_main_form.setSubmitButtonText( "Query Stores");

            l_main_form.addButton( "reset" ,  "Reset",        "", "", "location.href = '?reset=Y';");
            l_main_form.addButton( "exit",	  "Back",         "", "", "location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
            l_main_form.addButton( "submit" , "Query Stores", "", "");

            l_main_form.m_table_class = "form-table-hide";

            if( m_page.isDebug()) m_out.println( "<h4>render_main</h4>");
            l_multi_form.render_main();

            ////=========================================================================
            //// Close the page up
            ////=========================================================================
            ////wds_htmlstream l_hstr = new wds_htmlstream ();
            ////l_hstr.print( m_out.str());
            ////m_out.print( l_hstr.str());
        }
        catch( Exception e)
        { l_main_exception = e; }
        finally
        {
        }
        if( l_main_exception != null)
            throw new wds_form_exception (l_main_exception.getMessage());
    }
}
