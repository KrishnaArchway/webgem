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
public class mde_action_aol_store_profiles_results
extends mde_action_aol_store_profiles_data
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
    public mde_action_aol_store_profiles_results( HttpSession          a_session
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

    private void get_super_matrix()
    throws wds_stream_exception
    {
        //=========================================================
        // NOW we have the five matrix's we need to present the page:
        //
        // 1) m_bps: The 200 (or less) business partners that we are
        //    going to display on this page.
        //
        // 2) m_all_child_profiles_qry: The list of child profiles
        //    for this profile
        //
        // 3) l_parent_profiles_qry: The profile entries for the list
        //    of 200 business partners.
        //
        // 4) l_curr_child_profiles_qry: The child profile entris for the
        //    list of 200 business partners.  This also has a hash list
        //    indexed by the type and business_partner_id (0 and 1)
        //    columns in l_chg_min_max_hash.
        //
        // 5) l_chg_min_max: The changes made to the data being displayed.
        //
        // At this point, we are going to construct the super matrix
        // we need to display everything.
        //=========================================================
        Vector l_super_cols = new Vector ();
        l_super_cols.add( "business_partner_id");  // 00
        l_super_cols.add( "business_partner");     // 01
        l_super_cols.add( "address_info");         // 02
        l_super_cols.add( "effective_date");       // 03
        l_super_cols.add( "ranking");              // 04
        l_super_cols.add( "parent_min");           // 05
        l_super_cols.add( "parent_max");           // 06
        l_super_cols.add( "child_profile");        // 07
        l_super_cols.add( "opt_profile");          // 08
        l_super_cols.add( "roms_this_display");    // 09 added 6/21/06 BF
        l_super_cols.add( "valid");                // 10
        l_super_cols.add( "child_profile_id");     // 11
        l_super_cols.add( "pbp_profile_id");       // 12
        l_super_cols.add( "cbp_profile_id");       // 13

        l_super_matrix = new wds_query (l_super_cols, l_iNumSuperRows);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 7: " + m_now.elapsed() + "</h4>");

        for( int l_srow = 0; l_srow < l_iNumSuperRows; ++l_srow)
        {
            if( m_page.isDebug()) m_out.println( "l_srow: " + l_srow + "<br/>");
            int l_iBPIdx    = l_srow / l_iRowsPerBP;

            l_super_matrix.col( l_srow, 0).changeValue( m_bps.col( l_iBPIdx, 0).getString());
            l_super_matrix.col( l_srow, 1).changeValue( m_bps.col( l_iBPIdx, 1).getString());
            l_super_matrix.col( l_srow, 2).changeValue( m_bps.col( l_iBPIdx, 2).getString() + ", " + m_bps.col( l_iBPIdx, 3).getString());
            l_super_matrix.col( l_srow, 4).changeValue( m_bps.col( l_iBPIdx, 5).getString());

            int l_iChildIdx = l_srow % l_iRowsPerBP;
            if( m_page.isDebug()) m_out.println( "l_iChildIdx: " + l_iChildIdx + "<br/>");

            String l_bp_id = m_bps.col( l_iBPIdx, 0).getString();
            String l_key = l_bp_id
                         + "|"
                         + m_all_child_profiles_qry.col( l_srow % l_iNumChildRows, 3).getString()
                         ;
            if( l_iChildIdx < l_iNumChildRows)
            {
                //=================================================
                // Current Records
                //=================================================
                if( l_iChildIdx == 0)
                {
                    if( m_page.isDebug()) m_out.println( "l_bp_id: " + l_bp_id + "<br/>");
                    //if( !l_parent_profiles_hash.containsKey( l_bp_id))
                    //    throw new wds_matrix_exception( "** UNEXPECTED: l_parent_profiles_hash has no entry for " + l_bp_id);
                    if( l_parent_profiles_hash.containsKey( l_bp_id))
                    {
                        Vector l_parent_profile_row = (Vector)l_parent_profiles_hash.get( l_bp_id);
                        if( m_page.isDebug()) m_out.println( "l_parent_profile_row is null: " + (l_parent_profile_row == null ? "Yes" : "No") + "<br/>");
                        if( m_page.isDebug()) m_out.println( "l_parent_profile_row.size(): " + l_parent_profile_row.size() + "<br/>");
                        Vector l_chg_min_max_row = (Vector)l_chg_min_max_hash.get( g_current + "|" + l_bp_id);
                        if( l_chg_min_max_row != null)
                        {
                            //=================================
                            // Super imposed data...
                            //=================================
                            l_super_matrix.col( l_srow, 5 ).changeValue( ((wds_col)l_chg_min_max_row.get( 5)).getString());
                            l_super_matrix.col( l_srow, 6 ).changeValue( ((wds_col)l_chg_min_max_row.get( 7)).getString());
                        }
                        else
                        {
                            l_super_matrix.col( l_srow, 5 ).changeValue( ((wds_col)l_parent_profile_row.get( 2)).getString());
                            l_super_matrix.col( l_srow, 6 ).changeValue( ((wds_col)l_parent_profile_row.get( 3)).getString());
                        }
                        l_super_matrix.col( l_srow, 12).changeValue( ((wds_col)l_parent_profile_row.get( 0)).getString());
                    }
                    else
                    {
                        if( m_page.isDebug()) m_out.println( "l_parent_profiles_hash DOES NOT CONTAIN: " + l_bp_id);
                        l_super_matrix.col( l_srow, 5 ).changeValue( "0");
                        l_super_matrix.col( l_srow, 6 ).changeValue( "0");
                        l_super_matrix.col( l_srow, 12).changeValue( "0");
                    }
                }

                if( m_page.isDebug()) m_out.println( "<b>Check l_curr_child_profiles_hash for: " + l_key + "</b><br/>");
                if( l_curr_child_profiles_hash.containsKey( l_key))
                {
                    if( m_page.isDebug()) m_out.println( "<b>Check l_curr_child_profiles_hash found for: " + l_key + "</b><br/>");
                    Vector l_curr_child_profile_row = (Vector)l_curr_child_profiles_hash.get( l_key);
                    l_super_matrix.col( l_srow, 8 ).changeValue( ((wds_col)l_curr_child_profile_row.get( 4)).getString());
                    l_super_matrix.col( l_srow, 9 ).changeValue( ((wds_col)l_curr_child_profile_row.get( 6)).getString());
                    l_super_matrix.col( l_srow, 10 ).changeValue( ((wds_col)l_curr_child_profile_row.get( 3)).getString().equals( "0")
                                                               ? "N"
                                                               : "Y"
                                                               );
                    l_super_matrix.col( l_srow, 13).changeValue( ((wds_col)l_curr_child_profile_row.get( 5)).getString());
                }
                    
                String l_valid_key = g_current 
                                   + "|" 
                                   + l_bp_id 
                                   + "|" 
                                   + m_all_child_profiles_qry.col( l_srow % l_iNumChildRows, 3).getString()
                                   ;
                Vector l_valid_row = (Vector)l_chg_child_valid_hash.get( l_valid_key);
                if( l_valid_row != null)
                {
                    if( m_page.isDebug()) m_out.println( "l_chg_child_valid_hash DOES CONTAIN: " + l_valid_key);
                    l_super_matrix.col( l_srow, 10 ).changeValue( ((wds_col)l_valid_row.get( 6)).getString());
                }
                else
                    if( m_page.isDebug()) m_out.println( "l_chg_child_valid_hash DOES NOT CONTAIN: " + l_valid_key);
            }
            else
            {
                //=================================================
                // Scheduled (Future) Records
                //=================================================
                l_iChildIdx -= l_iNumChildRows; // Adjust the child pointer.
                if( m_page.isDebug()) m_out.println( "adj l_iChildIdx: " + l_iChildIdx + "<br/>");
                if( l_iChildIdx == 0)
                {
                    //=============================================
                    // The scheduled parent profiles are lumped in
                    // with the m_bps list of profiles.  It was an
                    // outer join that we COULD do at the time...
                    //=============================================
                    Vector l_changed_effd_row = (Vector)l_chg_eff_date_hash.get( g_future + "|" + l_bp_id);
                    if( l_changed_effd_row != null)
                    {
                        if( m_page.isDebug()) m_out.println( "Eff Date Found for " + g_future + "|" + l_bp_id + "<br/>");
                        l_super_matrix.col( l_srow, 3 ).changeValue( ((wds_col)l_changed_effd_row.get( 4)).getString());
                    }
                    else
                    {
                        if( m_page.isDebug()) m_out.println( "No Eff Date Found for " + g_future + "|" + l_bp_id + "<br/>");
                        l_super_matrix.col( l_srow, 3 ).changeValue( m_bps.col( l_iBPIdx, 7).getString());
                    }
                    Vector l_chg_min_max_row = (Vector)l_chg_min_max_hash.get( g_future + "|" + l_bp_id);
                    if( l_chg_min_max_row != null)
                    {
                        //=================================
                        // Super imposed data...
                        //=================================
                        l_super_matrix.col( l_srow, 5 ).changeValue( ((wds_col)l_chg_min_max_row.get( 5)).getString());
                        l_super_matrix.col( l_srow, 6 ).changeValue( ((wds_col)l_chg_min_max_row.get( 7)).getString());
                    }
                    else
                    {
                        l_super_matrix.col( l_srow, 5 ).changeValue( m_bps.col( l_iBPIdx, 8).getString());
                        l_super_matrix.col( l_srow, 6 ).changeValue( m_bps.col( l_iBPIdx, 9).getString());
                    }
                    l_super_matrix.col( l_srow, 12).changeValue( m_bps.col( l_iBPIdx, 6).getString());
                }

                if( m_page.isDebug()) m_out.println( "<b>Check l_sched_child_profiles_hash for: " + l_key + "</b><br/>");
                if( l_sched_child_profiles_hash.containsKey( l_key))
                {
                    if( m_page.isDebug()) m_out.println( "<b>Check l_sched_child_profiles_hash found for: " + l_key + "</b><br/>");
                    Vector l_sched_child_profile_row = (Vector)l_sched_child_profiles_hash.get( l_key);
                    l_super_matrix.col( l_srow, 8 ).changeValue( ((wds_col)l_sched_child_profile_row.get( 4)).getString());
                    l_super_matrix.col( l_srow, 9 ).changeValue( ((wds_col)l_sched_child_profile_row.get( 6)).getString());
                    l_super_matrix.col( l_srow, 10 ).changeValue( ((wds_col)l_sched_child_profile_row.get( 3)).getString().equals( "0")
                                                               ? "N"
                                                               : "Y"
                                                               );
                    l_super_matrix.col( l_srow, 13).changeValue( ((wds_col)l_sched_child_profile_row.get( 5)).getString());
                }
                    
                String l_valid_key = g_future
                                   + "|" 
                                   + l_bp_id 
                                   + "|" 
                                   + m_all_child_profiles_qry.col( l_srow % l_iNumChildRows, 3).getString()
                                   ;
                Vector l_valid_row = (Vector)l_chg_child_valid_hash.get( l_valid_key);
                if( l_valid_row != null)
                {
                    if( m_page.isDebug()) m_out.println( "l_chg_child_valid_hash DOES CONTAIN: " + l_valid_key);
                    l_super_matrix.col( l_srow, 10 ).changeValue( ((wds_col)l_valid_row.get( 6)).getString());
                }
                else
                    if( m_page.isDebug()) m_out.println( "l_chg_child_valid_hash DOES NOT CONTAIN: " + l_valid_key);
            }
            l_super_matrix.col( l_srow, 11).changeValue( m_all_child_profiles_qry.col( l_srow % l_iNumChildRows, 3).getString());
            l_super_matrix.col( l_srow, 7).changeValue( m_all_child_profiles_qry.col( l_srow % l_iNumChildRows, 4).getString());
        }
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8: " + m_now.elapsed() + "</h4>");

        if( m_page.isDebug()) { m_out.println( "<h4>SUPER MATRIX</h4>"); l_super_matrix.dump( m_out); }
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
        wds_stream l_doc_str    = new wds_sstream ();
        l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><bp_page_data/>");
        l_composite = new wds_xml_doc( l_doc_str);
        Element l_new_root      = l_composite.getDocumentElement();
        l_new_root.setAttribute( "page_size",          "" + l_iPageSize);
        l_new_root.setAttribute( "num_child_profiles", "" + l_iNumChildRows);
        l_new_root.setAttribute( "rows_per_bp",        "" + l_iRowsPerBP);
        l_new_root.setAttribute( "bps_shown",          "" + m_bps.num_rows());
        //l_new_root.setAttribute( "http_base",          "" + properties().http_base());
        //l_new_root.setAttribute( "image_base",         "" + properties().http_base());
        l_new_root.setAttribute( "debug",              (m_page.isDebug() ? "1" : "0"));

        //=====================================================================
        // Create a copy of the child profiles for input
        //=====================================================================
        Element l_query_node    = l_composite.createElement( "super_matrix");
        wds_xml_query l_super_matrix_qry = new wds_xml_query (l_super_matrix);
        Element l_query1 = (Element)l_composite.importNode( (Node)l_super_matrix_qry.get_wds_xml_doc().getDocumentElement(), true);
        l_query_node.appendChild( l_query1);
        l_new_root.appendChild( l_query_node);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9: " + m_now.elapsed() + "</h4>");

        //=====================================================================
        // Create a copy of the child profiles for input
        //=====================================================================
        Element l_query_node2   = l_composite.createElement( "child_profiles");
        wds_xml_query l_all_child_profiles_xml_qry = new wds_xml_query (m_all_child_profiles_qry);
        Element l_query2 = (Element)l_composite.importNode( (Node)l_all_child_profiles_xml_qry.get_wds_xml_doc().getDocumentElement(), true);
        l_query_node2.appendChild( l_query2);
        l_new_root.appendChild( l_query_node);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 10: " + m_now.elapsed() + "</h4>");

        //=====================================================================
        // Add the data node on the bottom
        //=====================================================================
        Element       l_data      = l_composite.createElement( "data");
        Element       l_prof_name = l_composite.createElement( "profile_name");
        String        l_name      = m_db.db().selectValueString( "select profile from aol_profile where aol_profile_id = " + m_page.getParameterString( "PROFILE_ID"));
        CDATASection  l_cdat      = l_composite.createCDATASection( l_name);
        l_prof_name.appendChild( l_cdat);
        l_data.appendChild( l_prof_name);
        l_new_root.appendChild( l_data);

        //=====================================================================
        // Propagate the following form varaibles...
        //=====================================================================
        l_new_root.setAttribute( "PROFILE_ID", m_page.getParameterString( "PROFILE_ID"));
        l_new_root.setAttribute( "PARTNER_ID", m_page.getParameterString( "PARTNER_ID"));
        l_new_root.setAttribute( "STATE_ID",   m_page.getParameterString( "STATE_ID"));
        l_new_root.setAttribute( "SORT_BY",    m_page.getParameterString( "SORT_BY"));
        l_new_root.setAttribute( "STATUS",     m_page.getParameterString( "STATUS"));
        l_new_root.setAttribute( "MORE",       m_bps.more() ? "Y" : "N");
        l_new_root.setAttribute( "START_ROW",  "" + l_iStartRow);
        l_new_root.setAttribute( "END_BEFORE", "" + l_iEndBefore);
        l_new_root.setAttribute( "TOTAL_NUM_BPS", "" + m_bps.iRecordCount());

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 11: " + m_now.elapsed() + "</h4>");
        if( m_page.isDebug()) l_composite.dump( m_out, "Composit XML Document");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 12: " + m_now.elapsed() + "</h4>");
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
            get_profile_info();
            m_out.println( "<div class=\"screen-description\">AOL Store Profile Updates - Update</div>");
            
            m_out.println( "<h4>" + m_prof_values.col( 0, 0).getString() + "</h4>");

            if( m_page.parameterExists( "changes_applied"))
                m_out.println( "<div class=\"changes-applied-text\">CHANGES APPLIED</div>");

            m_PROFILE_ID = m_page.getParameterString( "PROFILE_ID");
            m_log.debug( "mde_action_aol_store_profiles_results::execute_page (begin).");
            if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0: " + m_now.elapsed() + "</h4>");

            if( m_page.parameterExists( "START_ROW"))
                l_iStartRow = m_page.getParameterInt( "START_ROW");
            if( m_page.parameterExists( "END_BEFORE"))
                l_iEndBefore = m_page.getParameterInt( "END_BEFORE");

            //=============================================================================
            // Get the five input matrix
            //=============================================================================
            if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_profiles_results: CP1</h2>");
            get_matrix_data();
            if(    (m_all_child_profiles_qry.num_rows() == 1)
                && (m_all_child_profiles_qry.col( 0, "AOL_PROFILE_DETAIL_ID").isNull()))
                m_out.println( "<h2>No Child Profiles Found for " +  m_prof_values.col( 0, 0).getString() + "</h2>");
            else if( m_bps.num_rows() > 0)
            {
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_profiles_results: CP2</h2>");
                get_matrix_changes();
            
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_profiles_results: CP3</h2>");
                get_super_matrix();
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_profiles_results: CP4</h2>");
                create_composite_doc();

                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_profiles_results: CP5</h2>");
                l_composite.transform( m_page.properties().http_base() + "/xlt/action_custom_store_profiles.xlt", m_out.getWriter());
                if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint Last: " + m_now.elapsed() + "</h4>");

                if( m_page.isDebug()) m_out.println( "<p>End</p>");
            }
            else
                m_out.println( "<h2>No Data Found</h2>");
        }
        catch( Exception e)
        { l_main_exception = e; }
        if( l_main_exception != null)
            throw new wds_form_exception (l_main_exception.getMessage());
    }

    private wds_query     l_super_matrix              = null;
    private wds_xml_doc   l_composite                 = null;
}
