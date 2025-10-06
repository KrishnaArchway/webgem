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
public class mde_action_aol_store_profiles_data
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
    public mde_action_aol_store_profiles_data( HttpSession          a_session
                                             , HttpServletRequest   a_request
                                             , HttpServletResponse  a_response
                                             , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        
        //=============================
        // This is the definition of
        // this cached matrix.
        //=============================
        l_chg_minmax_cols.add( "type");
        l_chg_minmax_cols.add( "business_partner_id");
        l_chg_minmax_cols.add( "aol_profile_id");
        l_chg_minmax_cols.add( "id");
        l_chg_minmax_cols.add( "min_old_value");
        l_chg_minmax_cols.add( "min_new_value");
        l_chg_minmax_cols.add( "max_old_value");
        l_chg_minmax_cols.add( "max_new_value");
        l_chg_minmax_cols.add( "effective_date");

        l_chg_effd_cols.add( "type");
        l_chg_effd_cols.add( "business_partner_id");
        l_chg_effd_cols.add( "aol_profile_id");
        l_chg_effd_cols.add( "eff_date_old_value");
        l_chg_effd_cols.add( "eff_date_new_value");
        l_chg_effd_cols.add( "pbp_profile_id");
        l_chg_effd_cols.add( "cbp_profile_id");

        l_chg_chvld_cols.add( "type");
        l_chg_chvld_cols.add( "business_partner_id");
        l_chg_chvld_cols.add( "child_profile_id");
        l_chg_chvld_cols.add( "parent_profile_id");
        l_chg_chvld_cols.add( "id");
        l_chg_chvld_cols.add( "valid_old_value");
        l_chg_chvld_cols.add( "valid_new_value");
    }

    protected void get_profile_info()
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    , SQLException
    {
        m_prof_values = m_db.db().select( "select profile "
                                        + "from aol_profile "
                                        + "where aol_profile_id = " + m_page.getParameterString( "PROFILE_ID") + " "
                                        );
    }

    public void execute()
    throws wds_xml_session_exception
    , wds_xml_exception
    , wds_xml_properties_exception
    , wds_properties_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    , ParserConfigurationException
    , SAXException
    , IOException
    , ClassNotFoundException
    , mde_select_exception
    {
        Exception l_main_exception = null;
        try
        {
            super.execute(); // This will allow derriving class to enchance
        }
        catch( Exception e)
        { l_main_exception = e; }
        finally
        {
            if( m_sp5 != null)
                m_sp5.closeStmt();
            if( m_sp4 != null)
                m_sp4.closeStmt();
            if( m_sp3 != null)
                m_sp3.closeStmt();
            if( m_sp2 != null)
                m_sp2.closeStmt();
            if( m_sp7 != null)
                m_sp7.closeStmt();
            if( l_main_exception != null)
                throw new wds_form_exception( l_main_exception.getMessage());
        }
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
        throw new mde_grid_exception ("** UNEXPECTED: You need to derrive mde_action_aol_store_profiles_base::execute_action");
    }

    protected void apply_all()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        get_all_child_profiles_qry();
        
        //=============================================================================
        //=============================================================================
        // Call the apply_all stored procedure.
        //=============================================================================
        //=============================================================================
        m_sp7 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreProfiles.apply_all"
                                  , 20
                                  );

        m_sp7.setStringDrop( m_page.getParameterString( "PARTNER_ID"), wds_form.f_null_option); // 01
        m_sp7.setStringDrop( m_PROFILE_ID,                             wds_form.f_null_option); // 02
        m_sp7.setStringDrop( m_page.getParameterString( "STATE_ID"),   wds_form.f_null_option); // 03
        m_sp7.setStringDrop( m_page.getParameterString( "SORT_BY"),    wds_form.f_null_option); // 04
        m_sp7.setStringDrop( m_page.getParameterString( "STATUS"),     wds_form.f_null_option); // 05

        //=============================================================================
        // Get the cached criteria query if it exists.
        //=============================================================================
        Vector l_attributes_vec = new Vector ();
        Vector l_operators_vec  = new Vector ();
        Vector l_values_vec     = new Vector ();
        if( m_page.session().cachedQueryExists( g_cached_criteria))
        {
            wds_xml_query l_curr_crit_doc = m_page.session().getCachedQuery( g_cached_criteria);
            wds_query     l_curr_crit     = l_curr_crit_doc.get_wds_query();
            for( int i = 0; i < l_curr_crit.num_rows(); ++i)
            {
                l_attributes_vec.add( l_curr_crit.col( i, 0).getString());
                l_operators_vec.add(  l_curr_crit.col( i, 1).getString());
                l_values_vec.add(     l_curr_crit.col( i, 2).getString());
            }
        }
        m_sp7.setArray( l_attributes_vec); // 06
        m_sp7.setArray( l_operators_vec);  // 07
        m_sp7.setArray( l_values_vec);     // 08

        //=============================================================================
        // Get the cached bps query if it exists.
        //=============================================================================
        Vector l_bp_list_vec = new Vector ();
        if( m_page.session().cachedQueryExists( g_cached_bps))
        {
            wds_xml_query l_curr_bps_doc = m_page.session().getCachedQuery( g_cached_bps);
            wds_query     l_curr_bps     = l_curr_bps_doc.get_wds_query();
            for( int i = 0; i < l_curr_bps.num_rows(); ++i)
                l_bp_list_vec.add( l_curr_bps.col( i, 0).getString());
        }
        m_sp7.setArray( l_bp_list_vec); // 09

        //=============================================================================
        // Add The "Apply All" parameters
        //=============================================================================
        int l_iNumChildren = m_all_child_profiles_qry.num_rows();
        
        String l_apply_all_effd = m_page.getParameterString( "V_EFFD_NEW" + (l_iNumChildren + 1));
        String l_pmin_curr      = m_page.getParameterString( "V_PMIN_NEW1");
        String l_pmax_curr      = m_page.getParameterString( "V_PMAX_NEW1");
        String l_pmin_fut       = m_page.getParameterString( "V_PMIN_NEW" + (l_iNumChildren + 1));
        String l_pmax_fut       = m_page.getParameterString( "V_PMAX_NEW" + (l_iNumChildren + 1));
        
        Vector l_valid_curr_vec = new Vector ();
        Vector l_valid_fut_vec  = new Vector ();
        for( int l_chd = 1; l_chd <= l_iNumChildren; ++l_chd)
        {
            l_valid_curr_vec.add( m_page.getParameterString( "V_VALID_NEW" + (l_chd)));
            l_valid_fut_vec.add(  m_page.getParameterString( "V_VALID_NEW" + (l_iNumChildren + l_chd)));
        }
        
        m_sp7.setString( l_apply_all_effd ); // 10
        m_sp7.setString( l_pmin_curr      ); // 11
        m_sp7.setString( l_pmax_curr      ); // 12
        m_sp7.setString( l_pmin_fut       ); // 13
        m_sp7.setString( l_pmax_fut       ); // 14
        m_sp7.setArray( l_valid_curr_vec);   // 15
        m_sp7.setArray( l_valid_fut_vec);    // 16
        
        Vector l_child_profile_ids_vec = new Vector ();
        for( int l_i = 0; l_i < m_all_child_profiles_qry.num_rows(); ++l_i)
            l_child_profile_ids_vec.add( m_all_child_profiles_qry.col( l_i, 3).getString());
        m_sp7.setArray( l_child_profile_ids_vec); // 17
        
        m_sp7.setString( m_page.getParameterString( "apply_all")); // 16
        
        //=============================================================================
        // The output parameters...
        //=============================================================================
        int l_iIdxCode7 = m_sp7.setOutInt();    // 18
        int l_iIdxMsg7  = m_sp7.setOutString(); // 19

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp7.exec_str() + "</pre>");
        m_sp7.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode7 = m_sp7.getOutInt( l_iIdxCode7);
        String l_SQLMsg7   = m_sp7.getOutString( l_iIdxMsg7);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode7 + ":" + l_SQLMsg7 + ")</h2>");

        if( l_iSQLCode7 != 0)
            throw new wds_matrix_exception ( "** Error calling frmAOLUpdateStoreProfiles.apply_all: " + l_iSQLCode7 + ") " + l_SQLMsg7);
    }

    protected void get_all_child_profiles_qry()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        //=============================================================================
        //=============================================================================
        // Get the number of child profiles for this profile
        //=============================================================================
        //=============================================================================
        m_sp2 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreProfiles.all_child_profiles_matrix"
                                  , 4
                                  );

        m_sp2.setStringDrop( m_PROFILE_ID, wds_form.f_null_option); // 01
                          m_sp2.setOutCursor(); // 02
        int l_iIdxCode2 = m_sp2.setOutInt();    // 03
        int l_iIdxMsg2  = m_sp2.setOutString(); // 04

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp2.exec_str() + "</pre>");
        m_sp2.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode2 = m_sp2.getOutInt( l_iIdxCode2);
        String l_SQLMsg2   = m_sp2.getOutString( l_iIdxMsg2);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode2 + ":" + l_SQLMsg2 + ")</h2>");

        if( l_iSQLCode2 != 0)
            throw new wds_matrix_exception ( "** Could not get m_all_child_profiles_qry: " + l_iSQLCode2 + ") " + l_SQLMsg2);

        m_all_child_profiles_qry = m_sp2.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>m_all_child_profiles_qry</h1>"); m_all_child_profiles_qry.dump( m_out); }
    }

    protected void get_matrix_data()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    , SQLException
    , wds_oracle_exception
    , wds_xml_session_parm_exception
    , wds_properties_exception
    {
        if( m_page.isDebug()) m_out.println( "<h4>mde_action_aol_store_attributes_data::get_matrix_data</h4>");
        get_bps( "N"
               , g_cached_criteria
               , g_cached_bps);
        if( m_bps.num_rows() > 0)
        {
            get_all_child_profiles_qry();
            get_parent_profiles_qry();
            get_curr_child_profiles_qry();
            get_sched_child_profiles_qry();
        }
    }
    
    protected void get_matrix_changes()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        //=============================================================================
        // Figure out how many rows total for the displayed matrix, and other numbers
        // of interest.
        //=============================================================================
        l_iNumChildRows = ( m_all_child_profiles_qry.num_rows() == 0
                          ? 1
                          : m_all_child_profiles_qry.num_rows()
                          );
        l_iRowsPerBP    = l_iNumChildRows * 2;
        l_iNumSuperRows = l_iRowsPerBP
                        * m_bps.num_rows();

        if( m_page.isDebug()) m_out.println( "l_iNumChildRows: " + l_iNumChildRows + "<br/>");
        if( m_page.isDebug()) m_out.println( "l_iRowsPerBP: " + l_iRowsPerBP + "<br/>");
        if( m_page.isDebug()) m_out.println( "l_iNumSuperRows: " + l_iNumSuperRows + "<br/>");

        get_chg_min_max();
        update_chg_min_max();
        if( l_chg_min_max_hash == null)
            l_chg_min_max_hash = l_chg_min_max.indexByID( 0, 1);

        get_chg_eff_date();
        update_chg_eff_date();
        if( l_chg_eff_date_hash == null)
            l_chg_eff_date_hash = l_chg_eff_date.indexByID( 0, 1);

        get_chg_child_valid();
        update_chg_child_valid();
        if( l_chg_child_valid_hash == null)
            l_chg_child_valid_hash = l_chg_child_valid.indexByID( 0, 1, 2);
    }
    
    //=========================================================================
    // protected member data
    //=========================================================================
    protected wds_query     m_prof_values               = null;
    protected wds_query     m_all_child_profiles_qry    = null;
    
    protected wds_query     l_parent_profiles_qry       = null;
    protected Hashtable     l_parent_profiles_hash      = null;
    
    protected Vector        l_bp_page_vec               = null;
    
    protected wds_query     l_curr_child_profiles_qry   = null;
    protected Hashtable     l_curr_child_profiles_hash  = null;
    
    protected wds_query     l_sched_child_profiles_qry  = null;
    protected Hashtable     l_sched_child_profiles_hash = null;
    
    protected wds_xml_query l_chg_min_max_xml           = null;
    protected wds_query     l_chg_min_max               = null;
    protected Hashtable     l_chg_min_max_hash          = null;
    
    protected int           l_iNumChildRows             = 0;
    protected int           l_iRowsPerBP                = 0;
    protected int           l_iNumSuperRows             = 0;
    protected wds_xml_query l_chg_eff_date_xml          = null;
    protected wds_query     l_chg_eff_date              = null;
    protected Hashtable     l_chg_eff_date_hash         = null;
    
    protected wds_xml_query l_chg_child_valid_xml       = null;
    protected wds_query     l_chg_child_valid           = null;
    protected Hashtable     l_chg_child_valid_hash      = null;

    protected Vector        l_chg_minmax_cols           = new Vector ();
    protected Vector        l_chg_effd_cols             = new Vector ();
    protected Vector        l_chg_chvld_cols            = new Vector ();

    //=======================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=======================================================================
    //private wds_query     l_super_matrix              = null;
    //private wds_xml_doc   l_composite                 = null;
    
    private void get_parent_profiles_qry()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        //=============================================================================
        //=============================================================================
        // Get the number of child profiles for this profile
        //=============================================================================
        //=============================================================================
        m_sp3 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreProfiles.curr_parent_profiles_matrix"
                                  , 5
                                  );

        //=============================================================================
        // Get a vector of BP's on this page...
        //=============================================================================
        l_bp_page_vec = new Vector ();
        for( int i = 0; i < m_bps.num_rows(); ++i)
        l_bp_page_vec.add( m_bps.col( i, 0).getString());

        m_sp3.setArray( l_bp_page_vec);                                                         // 01
        m_sp3.setStringDrop( m_PROFILE_ID, wds_form.f_null_option); // 02
                          m_sp3.setOutCursor(); // 03
        int l_iIdxCode3 = m_sp3.setOutInt();    // 04
        int l_iIdxMsg3  = m_sp3.setOutString(); // 05

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp3.exec_str() + "</pre>");
        m_sp3.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 5: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode3 = m_sp3.getOutInt( l_iIdxCode3);
        String l_SQLMsg3   = m_sp3.getOutString( l_iIdxMsg3);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode3 + ":" + l_SQLMsg3 + ")</h2>");

        if( l_iSQLCode3 != 0)
            throw new wds_matrix_exception ( "** Could not get l_parent_profiles_qry: " + l_iSQLCode3 + ") " + l_SQLMsg3);

        l_parent_profiles_qry = m_sp3.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>l_parent_profiles_qry</h1>"); l_parent_profiles_qry.dump( m_out); }
        l_parent_profiles_hash = l_parent_profiles_qry.indexByID( 1);
        if( m_page.isDebug()) m_out.println( "l_parent_profiles_hash.size(): " + l_parent_profiles_hash.size() + "<br/>");
    }

    private void get_curr_child_profiles_qry()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        //=============================================================================
        //=============================================================================
        // Get the number of child profiles for this profile
        //=============================================================================
        //=============================================================================
        m_sp4 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreProfiles.curr_child_profiles_matrix"
                                  , 5
                                  );

        //=============================================================================
        // Get a vector of BP's on this page...
        //=============================================================================
        m_sp4.setArray( l_bp_page_vec);                                                         // 01
        m_sp4.setStringDrop( m_PROFILE_ID, wds_form.f_null_option); // 02
                          m_sp4.setOutCursor(); // 03
        int l_iIdxCode4 = m_sp4.setOutInt();    // 04
        int l_iIdxMsg4  = m_sp4.setOutString(); // 05

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp4.exec_str() + "</pre>");
        m_sp4.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 6: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode4 = m_sp4.getOutInt( l_iIdxCode4);
        String l_SQLMsg4   = m_sp4.getOutString( l_iIdxMsg4);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode4 + ":" + l_SQLMsg4 + ")</h2>");

        if( l_iSQLCode4 != 0)
            throw new wds_matrix_exception ( "** Could not get l_curr_child_profiles_qry: " + l_iSQLCode4 + ") " + l_SQLMsg4);

        l_curr_child_profiles_qry = m_sp4.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>l_curr_child_profiles_qry</h1>"); l_curr_child_profiles_qry.dump( m_out); }
        l_curr_child_profiles_hash = l_curr_child_profiles_qry.indexByID( 0, 1);
        if( m_page.isDebug()) m_out.println( "l_curr_child_profiles_hash.size(): " + l_curr_child_profiles_hash.size() + "<br/>");
    }

    private void get_sched_child_profiles_qry()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        //=============================================================================
        //=============================================================================
        // Get the number of child profiles for this profile
        //=============================================================================
        //=============================================================================
        m_sp5 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreProfiles.sched_child_profiles_matrix"
                                  , 5
                                  );

        //=============================================================================
        // Get a vector of BP's on this page...
        //=============================================================================
        m_sp5.setArray( l_bp_page_vec);                                                         // 01
        m_sp5.setStringDrop( m_PROFILE_ID, wds_form.f_null_option); // 02
                          m_sp5.setOutCursor(); // 03
        int l_iIdxCode5 = m_sp5.setOutInt();    // 04
        int l_iIdxMsg5  = m_sp5.setOutString(); // 05

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp5.exec_str() + "</pre>");
        m_sp5.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 6: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode5 = m_sp5.getOutInt( l_iIdxCode5);
        String l_SQLMsg5   = m_sp5.getOutString( l_iIdxMsg5);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode5 + ":" + l_SQLMsg5 + ")</h2>");

        if( l_iSQLCode5 != 0)
            throw new wds_matrix_exception ( l_SQLMsg5);
            //throw new wds_matrix_exception ( "** Could not get l_sched_child_profiles_qry: " + l_iSQLCode5 + ") " + l_SQLMsg5);

        l_sched_child_profiles_qry = m_sp5.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>l_sched_child_profiles_qry</h1>"); l_sched_child_profiles_qry.dump( m_out); }
        l_sched_child_profiles_hash = l_sched_child_profiles_qry.indexByID( 0, 1);
        if( m_page.isDebug()) m_out.println( "l_sched_child_profiles_hash.size(): " + l_sched_child_profiles_hash.size() + "<br/>");
    }

    private void get_chg_min_max()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        //=================================================
        // Get a matrix
        //
        // We need a matrix defined for us later, even if
        // it has 0 rows.  This is superimposed on the
        // current super matrix do determine the final
        // values displayed.
        //=================================================
        if( l_chg_min_max == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_min_max + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_min_max))
            {
                l_chg_min_max_xml = m_page.session().getCachedQuery( g_changed_min_max);
                if( m_page.isDebug()) l_chg_min_max_xml.dump( m_out);
                l_chg_min_max     = l_chg_min_max_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_min_max + " Matrix<br/>");
                    l_chg_min_max.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_min_max);
            }
            else
            {
                l_chg_min_max     = new wds_query( l_chg_minmax_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_min_max + " Matrix<br/>");
                    l_chg_min_max.dump( m_out);
                }
            }
        }
    }

    private void update_chg_min_max()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_minmax_cols, 0);
        l_chg_min_max_hash = null;
        if( m_page.parameterExists( "btn_pressed"))
        {
            //=================================================
            // We know this came from this page instead of the
            // search page.
            //=================================================

            //=================================================
            // Detect which Min / Max values.  Both current
            // and future values.
            //=================================================
            String l_look_for               = "V_PMIN_";
            String l_max_field              = "V_PMAX_";
            Enumeration l_enum              = m_request.getParameterNames();

            //=================================================
            // Iterate through all of the form elements.
            //=================================================
            while( l_enum.hasMoreElements())
            {
                String l_arg_name = (String)l_enum.nextElement();
                String l_old_name = l_look_for + "OLD_";
                if(    (l_arg_name.length() > l_old_name.length())
                    && (l_arg_name.substring( 0, l_old_name.length()).equals( l_old_name)))
                {
                    String l_row_num   = l_arg_name.substring( l_old_name.length(), l_arg_name.length());
                    String l_old_field = l_old_name + l_row_num;
                    String l_new_field = l_look_for + "NEW_" + l_row_num;
                    String l_old_min_value = m_request.getParameter( l_old_field);
                    String l_new_min_value = m_request.getParameter( l_new_field);
                    String l_old_max_value = m_request.getParameter( l_max_field + "OLD_" + l_row_num);
                    String l_new_max_value = m_request.getParameter( l_max_field + "NEW_" + l_row_num);

                    //if( m_page.isDebug())
                    //{
                    //    m_out.println( "l_row_num: " + l_row_num + "<br/>");
                    //    m_out.println( "l_old_field: " + l_old_field + "<br/>");
                    //    m_out.println( "l_new_field: " + l_new_field + "<br/>");
                    //    m_out.println( "l_old_min_value: " + l_old_min_value + "<br/>");
                    //    m_out.println( "l_new_min_value: " + l_new_min_value + "<br/>");
                    //    m_out.println( "<br/>");
                    //}

                    if(    (!l_old_min_value.equals( l_new_min_value))
                        || (!l_old_max_value.equals( l_new_max_value)))
                    {
                        if( m_page.isDebug()) m_out.println( "<h4>Value Change for "
                                                           + l_look_for
                                                           + " min changes: "
                                                           + l_old_min_value
                                                           + " -> "
                                                           + l_new_min_value
                                                           + " and max changes: "
                                                           + l_old_max_value
                                                           + " -> "
                                                           + l_new_max_value
                                                           + "</h4>");
                        int l_iCurrentOffset = (Integer.parseInt( l_row_num) - 1) % l_iRowsPerBP;
                        boolean l_bCurrentValue = true;
                        if( l_iCurrentOffset >= l_iNumChildRows)
                            l_bCurrentValue = false;
                        String l_bp_id              = m_request.getParameter( "V_BP_ID_" + l_row_num);
                        String l_pbp_prof_id        = m_request.getParameter( "V_PBP_PROF_ID_" + l_row_num);
                        String l_new_effective_date = m_request.getParameter( "V_EFFD_NEW_" + l_row_num);
                        if( m_page.isDebug())
                        {
                            m_out.println( "l_iCurrentOffset: "     +  l_iCurrentOffset                + "<br/>");
                            m_out.println( "l_iCurrentValue: "      + (l_bCurrentValue ? "Yes" : "No") + "<br/>");
                        }

                        //=====================================
                        // Add the new row.
                        //=====================================
                        Vector l_new_row = new Vector();

                        if( m_page.isDebug())
                        {
                            m_out.println( "l_iCurrentOffset: "     + (l_bCurrentValue ? g_current : g_future) + "<br/>");
                            m_out.println( "l_bp_id         : "     + l_bp_id                                  + "<br/>");
                            m_out.println( "m_PROFILE_ID    : "     + m_PROFILE_ID                             + "<br/>");
                            m_out.println( "l_pbp_prof_id   : "     + l_pbp_prof_id                            + "<br/>");
                            m_out.println( "l_old_min_value : "     + l_old_min_value                          + "<br/>");
                            m_out.println( "l_new_min_value : "     + l_new_min_value                          + "<br/>");
                            m_out.println( "l_old_max_value : "     + l_old_max_value                          + "<br/>");
                            m_out.println( "l_new_max_value : "     + l_new_max_value                          + "<br/>");
                            m_out.println( "l_new_effective_date: " + l_new_effective_date                     + "<br/>");
                        }
                        l_new_row.add( new wds_col( (l_bCurrentValue ? g_current : g_future)));
                        l_new_row.add( new wds_col( l_bp_id));
                        l_new_row.add( new wds_col( m_PROFILE_ID));
                        l_new_row.add( new wds_col( l_pbp_prof_id));
                        l_new_row.add( new wds_col( l_old_min_value));
                        l_new_row.add( new wds_col( l_new_min_value));
                        l_new_row.add( new wds_col( l_old_max_value));
                        l_new_row.add( new wds_col( l_new_max_value));
                        l_new_row.add( new wds_col( l_new_effective_date));

                        l_ChangedRows.addRow( l_new_row);

                        if( m_page.isDebug())
                        {
                            m_out.println( "Added Row to " + g_changed_min_max + " Vector<br/>");
                            l_ChangedRows.dump( m_out);
                        }
                    }
                }
            }

            l_chg_min_max_xml = update_changed_rows( g_changed_min_max, l_ChangedRows, l_chg_min_max, 0, 1, -1);
        }
    }

    private void get_chg_eff_date()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        //=================================================
        // Get a matrix
        //
        // We need a matrix defined for us later, even if
        // it has 0 rows.  This is superimposed on the
        // current super matrix do determine the final
        // values displayed.
        //=================================================
        if( l_chg_eff_date == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_eff_date + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_eff_date))
            {
                l_chg_eff_date_xml = m_page.session().getCachedQuery( g_changed_eff_date);
                if( m_page.isDebug()) l_chg_eff_date_xml.dump( m_out);
                l_chg_eff_date     = l_chg_eff_date_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_eff_date + " Matrix<br/>");
                    l_chg_eff_date.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_eff_date);
            }
            else
            {
                //=============================
                // This is the definition of
                // this cached matrix.
                //=============================
                l_chg_eff_date     = new wds_query( l_chg_effd_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_eff_date + " Matrix<br/>");
                    l_chg_eff_date.dump( m_out);
                }
            }
        }
    }

    private void update_chg_eff_date()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_effd_cols, 0);
        l_chg_eff_date_hash = null;
        if( m_page.parameterExists( "btn_pressed"))
        {
            //=================================================
            // We know this came from this page instead of the
            // search page.
            //=================================================

            //=================================================
            // Detect which Min / Max values.  Both current
            // and future values.
            //=================================================
            String      l_field = "V_EFFD_";
            Enumeration l_enum  = m_request.getParameterNames();

            //=================================================
            // Iterate through all of the form elements.
            //=================================================
            while( l_enum.hasMoreElements())
            {
                String l_arg_name = (String)l_enum.nextElement();
                String l_old_name = l_field + "OLD_";
                if(    (l_arg_name.length() > l_old_name.length())
                    && (l_arg_name.substring( 0, l_old_name.length()).equals( l_old_name)))
                {
                    String l_row_num   = l_arg_name.substring( l_old_name.length(), l_arg_name.length());
                    String l_old_field = l_old_name + l_row_num;
                    String l_new_field = l_field + "NEW_" + l_row_num;
                    String l_old_effd_value = m_request.getParameter( l_old_field);
                    String l_new_effd_value = m_request.getParameter( l_new_field);

                    //if( m_page.isDebug())
                    //{
                    //    m_out.println( "l_row_num: " + l_row_num + "<br/>");
                    //    m_out.println( "l_old_field: " + l_old_field + "<br/>");
                    //    m_out.println( "l_new_field: " + l_new_field + "<br/>");
                    //    m_out.println( "<br/>");
                    //}

                    if( !l_old_effd_value.equals( l_new_effd_value))
                    {
                        if( m_page.isDebug()) m_out.println( "<h4>Value Change for "
                                                           + l_field
                                                           + " effd changes: "
                                                           + l_old_effd_value
                                                           + " -> "
                                                           + l_new_effd_value
                                                           + "</h4>");
                        String l_bp_id       = m_request.getParameter( "V_BP_ID_" + l_row_num);
                        String l_pbp_prof_id = m_request.getParameter( "V_PBP_PROF_ID_" + l_row_num);
                        String l_cbp_prof_id = m_request.getParameter( "V_CBP_PROF_ID_" + l_row_num);
                        if( m_page.isDebug())
                        {
                            m_out.println( "l_bp_id: "          + l_bp_id                          + "<br/>");
                            m_out.println( "l_pbp_prof_id: "    + l_pbp_prof_id                    + "<br/>");
                            m_out.println( "l_cbp_prof_id: "    + l_cbp_prof_id                    + "<br/>");
                        }

                        //=====================================
                        // Add the new row.
                        //=====================================
                        Vector l_new_row = new Vector();

                        if( m_page.isDebug())
                        {
                            m_out.println( "l_bp_id         : " + l_bp_id                                  + "<br/>");
                            m_out.println( "m_PROFILE_ID    : " + m_PROFILE_ID                             + "<br/>");
                            m_out.println( "l_pbp_prof_id   : " + l_pbp_prof_id                            + "<br/>");
                            m_out.println( "l_cbp_prof_id   : " + l_cbp_prof_id                            + "<br/>");
                            m_out.println( "l_old_effd_value : " + l_old_effd_value                          + "<br/>");
                            m_out.println( "l_new_effd_value : " + l_new_effd_value                          + "<br/>");
                        }
                        l_new_row.add( new wds_col( g_future));
                        l_new_row.add( new wds_col( l_bp_id));
                        l_new_row.add( new wds_col( m_PROFILE_ID));
                        l_new_row.add( new wds_col( l_old_effd_value));
                        l_new_row.add( new wds_col( l_new_effd_value));
                        l_new_row.add( new wds_col( l_pbp_prof_id));
                        l_new_row.add( new wds_col( l_cbp_prof_id));

                        l_ChangedRows.addRow( l_new_row);

                        if( m_page.isDebug())
                        {
                            m_out.println( "Added Row to " + g_changed_eff_date + " Vector<br/>");
                            l_ChangedRows.dump( m_out);
                        }
                    }
                }
            }

            l_chg_eff_date_xml = update_changed_rows( g_changed_eff_date, l_ChangedRows, l_chg_eff_date, 0, 1, -1);
        }
    }

    private void get_chg_child_valid()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        //=================================================
        // Get a matrix
        //
        // We need a matrix defined for us later, even if
        // it has 0 rows.  This is superimposed on the
        // current super matrix do determine the final
        // values displayed.
        //=================================================
        if( l_chg_child_valid == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_child_valid + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_child_valid))
            {
                l_chg_child_valid_xml = m_page.session().getCachedQuery( g_changed_child_valid);
                if( m_page.isDebug()) l_chg_child_valid_xml.dump( m_out);
                l_chg_child_valid     = l_chg_child_valid_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_child_valid + " Matrix<br/>");
                    l_chg_child_valid.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_child_valid);
            }
            else
            {
                //=============================
                // This is the definition of
                // this cached matrix.
                //=============================

                l_chg_child_valid = new wds_query( l_chg_chvld_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_child_valid + " Matrix<br/>");
                    l_chg_child_valid.dump( m_out);
                }
            }
        }
    }

    private void update_chg_child_valid()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_chvld_cols, 0);
        l_chg_child_valid_hash = null;
        if( m_page.parameterExists( "btn_pressed"))
        {
            //=================================================
            // We know this came from this page instead of the
            // search page.
            //=================================================

            //=================================================
            // Detect which Min / Max values.  Both current
            // and future values.
            //=================================================
            String      l_field = "V_VALID_";
            Enumeration l_enum  = m_request.getParameterNames();

            //=================================================
            // Iterate through all of the form elements.
            //=================================================
            while( l_enum.hasMoreElements())
            {
                String l_arg_name = (String)l_enum.nextElement();
                String l_old_name = l_field + "OLD_";
                if(    (l_arg_name.length() > l_old_name.length())
                    && (l_arg_name.substring( 0, l_old_name.length()).equals( l_old_name)))
                {
                    String l_row_num                = l_arg_name.substring( l_old_name.length(), l_arg_name.length());
                    String l_old_field              = l_old_name + l_row_num;
                    String l_new_field              = l_field + "NEW_" + l_row_num;
                    
                    String l_old_valid_value        = m_request.getParameter( l_old_field);
                    String l_new_valid_value        = m_request.getParameter( l_new_field);

                    if( m_page.isDebug())
                    {
                        m_out.println( "l_row_num: " + l_row_num + "<br/>");
                        m_out.println( "l_old_field: " + l_old_field + "<br/>");
                        m_out.println( "l_new_field: " + l_new_field + "<br/>");
                        m_out.println( "<br/>");
                    }

                    if( !l_old_valid_value.equals( l_new_valid_value))
                    {
                        if( m_page.isDebug()) m_out.println( "<h4>Value Change for "
                                                           + l_field
                                                           + " valid changes: "
                                                           + l_old_valid_value
                                                           + " -> "
                                                           + l_new_valid_value
                                                           + " for child_profile_id "
                                                           + "</h4>");
                        int l_iCurrentOffset = (Integer.parseInt( l_row_num) - 1) % l_iRowsPerBP;
                        boolean l_bCurrentValue = true;
                        if( l_iCurrentOffset >= l_iNumChildRows)
                            l_bCurrentValue = false;
                        String l_bp_id               = m_request.getParameter( "V_BP_ID_"         + l_row_num);
                        String l_cbp_prof_id         = m_request.getParameter( "V_CBP_PROF_ID_"   + l_row_num);
                        String l_child_profile_id    = m_request.getParameter( "V_CHILD_PROF_ID_" + l_row_num);

                        //=====================================
                        // Add the new row.
                        //=====================================
                        Vector l_new_row = new Vector();

                        if( m_page.isDebug())
                        {
                            m_out.println( "l_iCurrentOffset: " + (l_bCurrentValue ? g_current : g_future) + "<br/>");
                            m_out.println( "l_bp_id         : " + l_bp_id                                  + "<br/>");
                            m_out.println( "m_PROFILE_ID    : " + m_PROFILE_ID                             + "<br/>");
                            m_out.println( "l_cbp_prof_id   : " + l_cbp_prof_id                            + "<br/>");
                            m_out.println( "l_child_profile_id: " + l_child_profile_id                     + "<br/>");
                            m_out.println( "l_old_valid_value : " + l_old_valid_value                      + "<br/>");
                            m_out.println( "l_new_valid_value : " + l_new_valid_value                      + "<br/>");
                        }
                        l_new_row.add( new wds_col( (l_bCurrentValue ? g_current : g_future)));
                        l_new_row.add( new wds_col( l_bp_id));
                        l_new_row.add( new wds_col( l_child_profile_id));
                        l_new_row.add( new wds_col( m_PROFILE_ID));
                        l_new_row.add( new wds_col( l_cbp_prof_id));
                        l_new_row.add( new wds_col( l_old_valid_value));
                        l_new_row.add( new wds_col( l_new_valid_value));

                        l_ChangedRows.addRow( l_new_row);

                        if( m_page.isDebug())
                        {
                            m_out.println( "Added Row to " + g_changed_child_valid + " Vector<br/>");
                            l_ChangedRows.dump( m_out);
                        }
                    }
                }
            }

            l_chg_child_valid_xml = update_changed_rows( g_changed_child_valid, l_ChangedRows, l_chg_child_valid, 0, 1, 2);
        }
    }

    //=========================================================================
    // private member data
    //=========================================================================
    private wds_oracle_sp   m_sp2                    = null;
    private wds_oracle_sp   m_sp3                    = null;
    private wds_oracle_sp   m_sp4                    = null;
    private wds_oracle_sp   m_sp5                    = null;
    private wds_oracle_sp   m_sp7                    = null;
}
