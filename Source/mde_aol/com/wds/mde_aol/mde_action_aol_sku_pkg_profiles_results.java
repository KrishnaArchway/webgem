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
import org.w3c.dom.*;

/**
 * This action is used to add a record to the database for the table
 * that the screen is maintaining.  The request will generate an HTML
 * form that will collect the data for the insert and call a reponse
 * page to do the actual insert.
 *
 * @see com.wds.mde.mde_presentation
 * @see com.wds.mde.mde_screen
 */
public class mde_action_aol_sku_pkg_profiles_results
extends mde_action_aol_sku_pkg_profiles_data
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
    public mde_action_aol_sku_pkg_profiles_results( HttpSession          a_session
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

    private void create_composite_doc()
    throws wds_stream_exception
    , ParserConfigurationException
    , wds_xml_exception
    , wds_xml_session_parm_exception
    , SAXException
    , SQLException
    , IOException
    , wds_properties_exception
    {
        //=====================================================================
        // New Root for document
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 101: " + m_now.elapsed() + "</h4>");
        wds_stream l_doc_str    = new wds_sstream ();
        l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><bp_page_data/>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 102: " + m_now.elapsed() + "</h4>");
        l_composite = new wds_xml_doc( l_doc_str);
        Element l_new_root      = l_composite.getDocumentElement();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 103: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "debug",      (m_page.isDebug() ? "1" : "0"));
        l_new_root.setAttribute( "page_size",  "" + l_iPageSize);
        l_new_root.setAttribute( "num_rows",   "" + l_iNumRows);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 104: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "skus_shown",  "" + m_skus.num_rows());
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 105: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the SKUs displayed on this page.
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8a: " + m_now.elapsed() + "</h4>");
        wds_xml_query l_skus_xml_qry = new wds_xml_query (m_skus);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8b: " + m_now.elapsed() + "</h4>");
        add_xml_query( l_new_root, "skus", l_skus_xml_qry, l_composite, 0, 3);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8c: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the child attributes for input
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9a: " + m_now.elapsed() + "</h4>");
        wds_xml_query l_profiles_xml_qry = new wds_xml_query (m_profiles_qry);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9b: " + m_now.elapsed() + "</h4>");
        if( m_page.isDebug()) m_profiles_qry.dump( m_out);
        add_xml_query( l_new_root, "profiles", l_profiles_xml_qry, l_composite, 0);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9c: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the changed values
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9j: " + m_now.elapsed() + "</h4>");
        if( m_page.isDebug()) l_chg_profiles.dump( m_out);
        if( l_chg_profiles.num_rows() > 0)
            add_xml_query( l_new_root, g_chg_value_name, l_chg_profiles_xml, l_composite, 0, 3);
        else
            l_new_root.setAttribute( "no_value_chages", "Y");
            
        //=====================================================================
        // Add the data node on the bottom
        //=====================================================================
        //Element       l_data       = l_composite.createElement( "data");
        //Element       l_prof_name  = l_composite.createElement( "category_name");
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 120: " + m_now.elapsed() + "</h4>");
        //CDATASection  l_cdat      = l_composite.createCDATASection( m_prof_values.col( 0, 0).getString());
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 121: " + m_now.elapsed() + "</h4>");
        //l_prof_name.appendChild( l_cdat);
        //l_data.appendChild( l_prof_name);
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 122: " + m_now.elapsed() + "</h4>");
        //l_new_root.appendChild( l_data);

        //=====================================================================
        // Propagate the following form varaibles...
        //=====================================================================
        l_new_root.setAttribute( "PROFILE_ID", ( m_page.getParameterString( "PROFILE_ID").equals( wds_form.f_null_option)
                                                 ? ""
                                                 : m_page.getParameterString( "PROFILE_ID"))
                                               );
        l_new_root.setAttribute( "PARTNER_ID", ( m_page.getParameterString( "PARTNER_ID").equals( wds_form.f_null_option)
                                                 ? ""
                                                 : m_page.getParameterString( "PARTNER_ID"))
                                               );
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 123: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "SORT_BY",    m_page.getParameterString( "SORT_BY"));
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 124: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "MORE",       m_skus.more() ? "Y" : "N");
        l_new_root.setAttribute( "START_ROW",  "" + l_iStartRow);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 125: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "END_BEFORE", "" + l_iEndBefore);
        l_new_root.setAttribute( "TOTAL_NUM_SKUS", "" + m_skus.iRecordCount());
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 122: " + m_now.elapsed() + "</h4>");
        
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 126: " + m_now.elapsed() + "</h4>");
        if( m_page.isDebug()) l_composite.dump( m_out, "Composit XML Document");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 127: " + m_now.elapsed() + "</h4>");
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
            //get_profile_info();
            m_out.println( "<div class=\"screen-description\">AOL SKU Package Profile Maintenance - Update</div>");
            
            if( m_page.parameterExists( "changes_applied"))
                m_out.println( "<div class=\"changes-applied-text\">CHANGES APPLIED</div>");

            m_PROFILE_ID = m_page.getParameterString( "PROFILE_ID");
            m_log.debug( "mde_action_aol_sku_pkg_profiles_results::execute_page (begin).");
            if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0: " + m_now.elapsed() + "</h4>");

            if( m_page.parameterExists( "START_ROW"))
                l_iStartRow = m_page.getParameterInt( "START_ROW");
            if( m_page.parameterExists( "END_BEFORE"))
                l_iEndBefore = m_page.getParameterInt( "END_BEFORE");

            //=============================================================================
            // Get the five input matrix
            //=============================================================================
            if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_sku_pkg_profiles_results: CP1</h2>");
            get_matrix_data();
            
            if( m_skus.num_rows() > 0)
            {
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_sku_pkg_profiles_results: CP2</h2>");
                get_matrix_changes();
                
                //=========================================================================
                // Here we can make the changes visible for our persistant values.
                //=========================================================================
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_sku_pkg_profiles_results: CP3</h2>");
                Hashtable l_profile_hash = m_profiles_qry.indexByID( 0);
                for( int l_idx = 0; l_idx < m_skus.num_rows(); ++l_idx)
                {
                    String l_nomenclature_id = m_skus.col( l_idx, 0).getString();
                    if( m_page.isDebug()) m_out.println( "Looking for a change in " + l_nomenclature_id + "<br/>");
                    if( l_chg_profiles_hash.containsKey( l_nomenclature_id))
                    {
                        Vector l_changed_row = (Vector)l_chg_profiles_hash.get( l_nomenclature_id);
                        if( m_page.isDebug()) m_out.println( "l_changed_row: " + ( l_changed_row == null 
                                                                                 ? "is null"
                                                                                 : "is not null")
                                                                               + "<br/>");

                        String l_new_aol_profile_id = ((wds_col)l_changed_row.get( 1)).getString();
                        if( m_page.isDebug()) m_out.println( "l_new_aol_profile_id: " + l_new_aol_profile_id + "<br/>");
                     
                        Vector l_profile_row = (Vector)l_profile_hash.get( l_new_aol_profile_id);
                        String l_new_profile_name = ((wds_col)l_profile_row.get( 1)).getString();
                        if( m_page.isDebug()) m_out.println( "l_new_profile_name: " + l_new_profile_name + "<br/>");
                        
                        m_skus.col( l_idx, 4).changeValue( l_new_aol_profile_id);
                        m_skus.col( l_idx, 5).changeValue( l_new_profile_name);
                    }
                }
                            
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_sku_pkg_profiles_results: CP4</h2>");
                create_composite_doc();

                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_sku_pkg_profiles_results: CP5</h2>");
                l_composite.transform( m_page.properties().http_base() + "/xlt/action_custom_sku_pkg_profiles.xlt", m_out.getWriter());
                if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint Last: " + m_now.elapsed() + "</h4>");

                if( m_page.isDebug()) m_out.println( "<p>End</p>");
            }
            else
            {
                Vector l_bp_list_vec = new Vector ();
                if( m_page.session().cachedQueryExists( g_page_appender + wds_form_aol_skus_criteria.g_cached_skus))
                {
                    wds_xml_query l_curr_skus_doc = m_page.session().getCachedQuery( g_page_appender + wds_form_aol_skus_criteria.g_cached_skus);
                    wds_query     l_curr_skus     = l_curr_skus_doc.get_wds_query();
                    for( int i = 0; i < l_curr_skus.num_rows(); ++i)
                    {
                        l_bp_list_vec.add( l_curr_skus.col( i, 0).getString());
                    }
                }
           		m_out.println( "<h2>Following SKU(s) are not found</h2>");
           		for( int j = 0; j < l_bp_list_vec.size(); j++)
                {
           			m_out.println("<h2>"+l_bp_list_vec.get(j).toString()+"</h2>");
                }
            }
        }
        catch( Exception e)
        { l_main_exception = e; }
        if( l_main_exception != null)
            throw new wds_form_exception (l_main_exception.getMessage());
    }

    private wds_query     l_super_matrix              = null;
    private wds_xml_doc   l_composite                 = null;
    protected int         l_iNumRows                  = 0;
}
