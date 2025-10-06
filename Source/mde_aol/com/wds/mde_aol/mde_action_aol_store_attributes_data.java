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
public class mde_action_aol_store_attributes_data
extends mde_action_aol_store_attributes_base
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
    public mde_action_aol_store_attributes_data( HttpSession          a_session
                                             , HttpServletRequest   a_request
                                             , HttpServletResponse  a_response
                                             , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
             
        l_chg_value_cols = new Vector ();
        l_chg_value_cols.add( "type");
        l_chg_value_cols.add( "business_partner_id");
        l_chg_value_cols.add( "category_id");
        l_chg_value_cols.add( "id");
        l_chg_value_cols.add( "old_value");
        l_chg_value_cols.add( "new_value");
        
        //l_chg_value_cols.add( "new_idx");
        //
        //l_chg_effd_cols = new Vector ();
        //l_chg_effd_cols.add( "type");
        //l_chg_effd_cols.add( "business_partner_id");
        //l_chg_effd_cols.add( "category_id");
        //l_chg_effd_cols.add( "id");
        //l_chg_effd_cols.add( "old_value");
        //l_chg_effd_cols.add( "new_value");
    }

    protected void get_attribute_info()
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    , SQLException
    {
        m_cat_values = m_db.db().select( "select a.category_descr "
                                       + ", a.select_multiple_flag "
                                       + ", a.data_type "
                                       + ", a.group_descr "
                                       + "from vw_aol_category a "
                                       + "where a.category_id = " + m_page.getParameterString( "ATTRIBUTE_ID") + " "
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
            if( m_get_bpart_attributes_sp != null)
                m_get_bpart_attributes_sp.closeStmt();
            if( m_scheduled_values_matrix_sp != null)
                m_scheduled_values_matrix_sp.closeStmt();
            if( m_valid_values_lov_sp != null)
                m_valid_values_lov_sp.closeStmt();
            if( m_apply_all_sp != null)
                m_apply_all_sp.closeStmt();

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
        throw new mde_grid_exception ("** UNEXPECTED: You need to derrive mde_action_aol_store_attributes_base::execute_action");
    }

    //=======================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROT
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROT
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROT
    //=======================================================================
    protected void apply_all()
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
        // Call the apply_all stored procedure.
        //=============================================================================
        //=============================================================================
        m_apply_all_sp = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreAttributes.apply_all"
                                  , 15
                                  );

        m_apply_all_sp.setStringDrop( m_page.getParameterString( "PARTNER_ID"), wds_form.f_null_option); // 01
        m_apply_all_sp.setStringDrop( m_ATTRIBUTE_ID,                           wds_form.f_null_option); // 02
        m_apply_all_sp.setStringDrop( m_page.getParameterString( "STATE_ID"),   wds_form.f_null_option); // 03
        m_apply_all_sp.setStringDrop( m_page.getParameterString( "SORT_BY"),    wds_form.f_null_option); // 04
        m_apply_all_sp.setStringDrop( m_page.getParameterString( "STATUS"),     wds_form.f_null_option); // 05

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
                l_operators_vec.add(  wds_utils.replace( wds_utils.replace( l_curr_crit.col( i, 1).getString()
                                                                          , "&gt;"
                                                                          , ">")
                                                       , "&lt;"
                                                       , "<"));
                l_values_vec.add(     l_curr_crit.col( i, 2).getString());
            }
        }
        m_apply_all_sp.setArray( l_attributes_vec); // 06
        m_apply_all_sp.setArray( l_operators_vec);  // 07
        m_apply_all_sp.setArray( l_values_vec);     // 08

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
        m_apply_all_sp.setArray( l_bp_list_vec); // 09

        //=============================================================================
        // Add The "Apply All" parameters
        //=============================================================================
        m_apply_all_sp.setArray(  get_id_vec( "V_BP_CAT_APP_NEW_"));      // 10
        m_apply_all_sp.setArray(  get_id_vec( "V_BP_SCH_EFFD_APP_NEW_")); // 11
        m_apply_all_sp.setArray(  get_id_vec( "V_BP_SCH_CAT_APP_NEW_"));  // 12
        
        m_apply_all_sp.setString( m_page.getParameterString( "apply_all")); // 13
        
        //=============================================================================
        // The output parameters...
        //=============================================================================
        int l_iIdxCode7 = m_apply_all_sp.setOutInt();    // 14
        int l_iIdxMsg7  = m_apply_all_sp.setOutString(); // 15

        if( m_page.isDebug()) m_out.println( "<pre>" + m_apply_all_sp.exec_str() + "</pre>");
        m_apply_all_sp.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode7 = m_apply_all_sp.getOutInt( l_iIdxCode7);
        String l_SQLMsg7   = m_apply_all_sp.getOutString( l_iIdxMsg7);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode7 + ":" + l_SQLMsg7 + ")</h2>");

        if( l_iSQLCode7 != 0)
            throw new wds_matrix_exception ( "** Error calling frmAOLUpdateStoreProfiles.apply_all: " + l_iSQLCode7 + ") " + l_SQLMsg7);
    }

    protected void get_bpart_attributes()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        if( m_page.isDebug()) m_out.println( "<h4>get_bpart_attributes</h4>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 20: " + m_now.elapsed() + "</h4>");
        //=============================================================================
        //=============================================================================
        // Get the number of child attributes for this profile
        //=============================================================================
        //=============================================================================
        m_get_bpart_attributes_sp = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreattributes.get_bpart_attributes"
                                  , 5
                                  );

        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 21: " + m_now.elapsed() + "</h4>");
        m_get_bpart_attributes_sp.setArray( m_bp_page_vec);                             // 01
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 21a: " + m_now.elapsed() + "</h4>");
        m_get_bpart_attributes_sp.setStringDrop( m_ATTRIBUTE_ID, wds_form.f_null_option); // 02
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 22: " + m_now.elapsed() + "</h4>");
                          m_get_bpart_attributes_sp.setOutCursor(); // 03
        int l_iIdxCode2 = m_get_bpart_attributes_sp.setOutInt();    // 04
        int l_iIdxMsg2  = m_get_bpart_attributes_sp.setOutString(); // 05
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 23: " + m_now.elapsed() + "</h4>");

        if( m_page.isDebug()) m_out.println( "<pre>" + m_get_bpart_attributes_sp.exec_str() + "</pre>");
        m_get_bpart_attributes_sp.execute();
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode2 = m_get_bpart_attributes_sp.getOutInt( l_iIdxCode2);
        String l_SQLMsg2   = m_get_bpart_attributes_sp.getOutString( l_iIdxMsg2);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode2 + ":" + l_SQLMsg2 + ")</h2>");

        if( l_iSQLCode2 != 0)
            throw new wds_matrix_exception ( "** Could not get m_all_child_attributes_qry: " + l_iSQLCode2 + ") " + l_SQLMsg2);

        m_bpart_attributes_qry = m_get_bpart_attributes_sp.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>m_bpart_attributes_qry</h1>"); m_bpart_attributes_qry.dump( m_out); }
    }


    protected void scheduled_values_matrix()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        if( m_page.isDebug()) m_out.println( "<h4>scheduled_values_matrix</h4>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 30: " + m_now.elapsed() + "</h4>");
        //=============================================================================
        //=============================================================================
        // Get the number of child attributes for this profile
        //=============================================================================
        //=============================================================================
        m_scheduled_values_matrix_sp = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreattributes.scheduled_values_matrix"
                                  , 5
                                  );

        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 31: " + m_now.elapsed() + "</h4>");
        m_scheduled_values_matrix_sp.setArray( m_bp_page_vec);                             // 01
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 31a: " + m_now.elapsed() + "</h4>");
        m_scheduled_values_matrix_sp.setStringDrop( m_ATTRIBUTE_ID, wds_form.f_null_option); // 02
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 32: " + m_now.elapsed() + "</h4>");
                          m_scheduled_values_matrix_sp.setOutCursor(); // 03
        int l_iIdxCode2 = m_scheduled_values_matrix_sp.setOutInt();    // 04
        int l_iIdxMsg2  = m_scheduled_values_matrix_sp.setOutString(); // 05
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 33: " + m_now.elapsed() + "</h4>");

        if( m_page.isDebug()) m_out.println( "<pre>" + m_scheduled_values_matrix_sp.exec_str() + "</pre>");
        m_scheduled_values_matrix_sp.execute();
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 3: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode2 = m_scheduled_values_matrix_sp.getOutInt( l_iIdxCode2);
        String l_SQLMsg2   = m_scheduled_values_matrix_sp.getOutString( l_iIdxMsg2);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode2 + ":" + l_SQLMsg2 + ")</h2>");

        if( l_iSQLCode2 != 0)
            throw new wds_matrix_exception ( "** Could not get m_all_child_attributes_qry: " + l_iSQLCode2 + ") " + l_SQLMsg2);

        m_scheduled_values_qry = m_scheduled_values_matrix_sp.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>m_scheduled_values_qry</h1>"); m_scheduled_values_qry.dump( m_out); }
        
    }


    protected void valid_values_lov()
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        if( m_page.isDebug()) m_out.println( "<h4>valid_values_lov</h4>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 30: " + m_now.elapsed() + "</h4>");
        //=============================================================================
        //=============================================================================
        // Get the number of child attributes for this profile
        //=============================================================================
        //=============================================================================
        m_valid_values_lov_sp = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreAttributes.valid_values_lov"
                                  , 4
                                  );

        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 31a: " + m_now.elapsed() + "</h4>");
        m_valid_values_lov_sp.setStringDrop( m_ATTRIBUTE_ID, wds_form.f_null_option); // 02
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 32: " + m_now.elapsed() + "</h4>");
                          m_valid_values_lov_sp.setOutCursor(); // 03
        int l_iIdxCode3 = m_valid_values_lov_sp.setOutInt();    // 04
        int l_iIdxMsg3  = m_valid_values_lov_sp.setOutString(); // 05
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 33: " + m_now.elapsed() + "</h4>");

        if( m_page.isDebug()) m_out.println( "<pre>" + m_valid_values_lov_sp.exec_str() + "</pre>");
        m_valid_values_lov_sp.execute();
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 3: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode3 = m_valid_values_lov_sp.getOutInt( l_iIdxCode3);
        String l_SQLMsg3   = m_valid_values_lov_sp.getOutString( l_iIdxMsg3);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode3 + ":" + l_SQLMsg3 + ")</h2>");

        if( l_iSQLCode3 != 0)
            throw new wds_matrix_exception ( "** Could not get m_all_child_attributes_qry: " + l_iSQLCode3 + ") " + l_SQLMsg3);

        m_valid_values_qry = m_valid_values_lov_sp.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>m_valid_values_qry</h1>"); m_valid_values_qry.dump( m_out); }
        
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
        get_bps( "Y"
               , g_cached_criteria
               , g_cached_bps);
        if( m_bps.num_rows() > 0)
        {
            get_bpart_attributes();
            scheduled_values_matrix();
            valid_values_lov();
        }
    }
    
    protected void get_matrix_changes()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::get_matrix_changes</h2>");

        //=============================================================================
        // Figure out how many rows total for the displayed matrix, and other numbers
        // of interest.
        //=============================================================================
        l_iNumRows = m_bps.num_rows();

        if( m_page.isDebug()) m_out.println( "l_iNumRows: " + l_iNumRows + "<br/>");
        
        //throw new wds_matrix_exception( "get_matrix_changes: NOT IMPLEMENTED YET");


        //=============================================================================
        // Figure out how many rows total for the displayed matrix, and other numbers
        // of interest.
        //=============================================================================
        get_chg_value();
        update_chg_value();
        if( l_chg_value_hash == null)
            l_chg_value_hash = l_chg_value.indexByID( 0, 1, 3);

        get_sch_chg_value();
        update_sch_chg_value();
        if( l_sch_chg_value_hash == null)
            l_sch_chg_value_hash = l_sch_chg_value.indexByID( 0, 1, 3);

        get_chg_effdate();
        update_effdate();
        if( l_chg_effd_hash == null)
            l_chg_effd_hash = l_chg_effd.indexByID( 0, 1, 3);
    }
    
    //=========================================================================
    // protected member data
    //=========================================================================
    protected wds_query     m_scheduled_values_qry       = null;
    protected wds_query     m_bpart_attributes_qry       = null;
    protected wds_query     m_valid_values_qry           = null;

    protected wds_xml_query l_chg_value_xml              = null;
    protected wds_query     l_chg_value                  = null;
    protected Hashtable     l_chg_value_hash             = null;
    protected final String  g_chg_value_name             = "chg_value";
    
    protected wds_xml_query l_chg_effd_xml               = null;
    protected wds_query     l_chg_effd                   = null;
    protected Hashtable     l_chg_effd_hash              = null;
    protected final String  g_chg_effd_name              = "chg_effd";
    
    protected wds_xml_query l_sch_chg_value_xml          = null;
    protected wds_query     l_sch_chg_value              = null;
    protected Hashtable     l_sch_chg_value_hash         = null;
    protected final String  g_sch_chg_value_name         = "sch_chg_value";
    
    protected int           l_iNumRows                  = 0;
    protected String        m_ATTRIBUTE_ID              = "";

    protected Vector        l_chg_value_cols            = new Vector ();
  //protected Vector        l_chg_effd_cols             = new Vector ();

    protected wds_query     m_cat_values                = null;
    //=======================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=======================================================================

    private void get_chg_value()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::get_chg_value</h2>");

        //=================================================
        // Get a matrix
        //
        // We need a matrix defined for us later, even if
        // it has 0 rows.  This is superimposed on the
        // current super matrix do determine the final
        // values displayed.
        //=================================================
        if( l_chg_value == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_attr_current_values + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_attr_current_values))
            {
                l_chg_value_xml = m_page.session().getCachedQuery( g_changed_attr_current_values);
                if( m_page.isDebug()) l_chg_value_xml.dump( m_out);
                l_chg_value     = l_chg_value_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_attr_current_values + " Matrix<br/>");
                    l_chg_value.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_attr_current_values);
            }
            else
            {
                l_chg_value     = new wds_query( l_chg_value_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_attr_current_values + " Matrix<br/>");
                    l_chg_value.dump( m_out);
                }
            }
        }
    }

    private void update_chg_value()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::update_chg_value</h2>");

        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_value_cols, 0);
        l_chg_value_hash = null;
        if( m_page.parameterExists( "btn_pressed"))
        {
            //=================================================
            // We know this came from this page instead of the
            // search page.
            //=================================================

            //=================================================
            // Detect changes in the values.
            //=================================================
            String l_look_for               = "V_BP_ID_";
            Enumeration l_enum              = m_request.getParameterNames();

            //=================================================
            // Iterate through all of the form elements.
            //=================================================
            //if( m_page.isDebug())
            //{
            //    m_out.println( "<span class=\"table-dump\">");
            //    m_out.println( "<table cellspacing=\"0\">");
            //    m_out.println( "<tr>");
            //        m_out.println( "<th>l_row_num</th>"     );
            //        m_out.println( "<th>l_bp_id_field</th>" );
            //        m_out.println( "<th>l_bp_id</th>"       );
            //    m_out.println( "</tr>");
            //}
            while( l_enum.hasMoreElements())
            {
                String l_arg_name = (String)l_enum.nextElement();
                String l_old_name = l_look_for;
                if(    (l_arg_name.length() > l_old_name.length())
                    && (l_arg_name.substring( 0, l_old_name.length()).equals( l_old_name)))
                {
                    String l_row_num     = l_arg_name.substring( l_old_name.length(), l_arg_name.length());
                    String l_bp_id_field = l_look_for + l_row_num;
                    String l_bp_id       = m_request.getParameter( l_bp_id_field);

                    //if( m_page.isDebug())
                    //{
                    //    m_out.println( "<tr>");
                    //    m_out.println( "<td>" + l_row_num     + "</td>");
                    //    m_out.println( "<td>" + l_bp_id_field + "</td>");
                    //    m_out.println( "<td>" + l_bp_id       + "</td>");
                    //    m_out.println( "</tr>");
                    //}

                    updateValueChanges( g_changed_attr_current_values, l_ChangedRows, "V_BP_CAT_VAL_", g_current, l_row_num, l_bp_id);
                    if( m_page.isDebug()) m_out.println( "<h3>l_ChangedRows After updateValueChanges:</h3>");
                    if( m_page.isDebug()) l_ChangedRows.dump( m_out);
                }
            }
            //if( m_page.isDebug())
            //{
            //    m_out.println( "</table>");
            //    m_out.println( "</span>");
            //}

            if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::update_chg_value calling update_changed_rows</h2>");
            l_chg_value_xml = update_changed_rows( g_changed_attr_current_values, l_ChangedRows, l_chg_value, 0, 1, 3);
            if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::update_chg_value called update_changed_rows</h2>");
            if( m_page.isDebug()) m_out.println( "<h3>l_ChangedRows After update_changed_rows:</h3>");
            if( m_page.isDebug()) l_ChangedRows.dump( m_out);
        }
    }

    private void get_sch_chg_value()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::get_sch_chg_value</h2>");

        //=================================================
        // Get a matrix
        //
        // We need a matrix defined for us later, even if
        // it has 0 rows.  This is superimposed on the
        // current super matrix do determine the final
        // values displayed.
        //=================================================
        if( l_sch_chg_value == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_attr_future_values + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_attr_future_values))
            {
                l_sch_chg_value_xml = m_page.session().getCachedQuery( g_changed_attr_future_values);
                if( m_page.isDebug()) l_sch_chg_value_xml.dump( m_out);
                l_sch_chg_value     = l_sch_chg_value_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_attr_future_values + " Matrix<br/>");
                    l_sch_chg_value.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_attr_future_values);
            }
            else
            {
                l_sch_chg_value     = new wds_query( l_chg_value_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_attr_future_values + " Matrix<br/>");
                    l_sch_chg_value.dump( m_out);
                }
            }
        }
    }

    private void update_sch_chg_value()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::update_sch_chg_value</h2>");

        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_value_cols, 0);
        l_sch_chg_value_hash = null;
        if( m_page.parameterExists( "btn_pressed"))
        {
            //=================================================
            // We know this came from this page instead of the
            // search page.
            //=================================================

            //=================================================
            // Detect changes in the values.
            //=================================================
            String l_look_for               = "V_BP_ID_";
            Enumeration l_enum              = m_request.getParameterNames();

            //if( m_page.isDebug())
            //{
            //    m_out.println( "<span class=\"table-dump\">");
            //    m_out.println( "<table cellspacing=\"0\">");
            //    m_out.println( "<tr>");
            //        m_out.println( "<th>l_row_num</th>"     );
            //        m_out.println( "<th>l_bp_id_field</th>" );
            //        m_out.println( "<th>l_bp_id</th>"       );
            //    m_out.println( "</tr>");
            //}
            //=================================================
            // Iterate through all of the form elements.
            //=================================================
            while( l_enum.hasMoreElements())
            {
                String l_arg_name = (String)l_enum.nextElement();
                String l_old_name = l_look_for;
                if(    (l_arg_name.length() > l_old_name.length())
                    && (l_arg_name.substring( 0, l_old_name.length()).equals( l_old_name)))
                {
                    String l_row_num     = l_arg_name.substring( l_old_name.length(), l_arg_name.length());
                    String l_bp_id_field = l_look_for + l_row_num;
                    String l_bp_id       = m_request.getParameter( l_bp_id_field);

                    //if( m_page.isDebug())
                    //{
                    //    m_out.println( "<tr>");
                    //    m_out.println( "<td>" + l_row_num     + "</td>");
                    //    m_out.println( "<td>" + l_bp_id_field + "</td>");
                    //    m_out.println( "<td>" + l_bp_id       + "</td>");
                    //    m_out.println( "</tr>");
                    //}

                    updateValueChanges( g_changed_attr_future_values, l_ChangedRows, "V_BP_SCH_CAT_VAL_", g_future, l_row_num, l_bp_id);
                }
            }
            //if( m_page.isDebug())
            //{
            //    m_out.println( "</table>");
            //    m_out.println( "</span>");
            //}

            l_sch_chg_value_xml = update_changed_rows( g_changed_attr_future_values, l_ChangedRows, l_sch_chg_value, 0, 1, 3);
        }
    }

    private void get_chg_effdate()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::get_chg_effdate</h2>");

        //=================================================
        // Get a matrix
        //
        // We need a matrix defined for us later, even if
        // it has 0 rows.  This is superimposed on the
        // current super matrix do determine the final
        // values displayed.
        //=================================================
        if( l_chg_effd == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_attr_eff_date + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_attr_eff_date))
            {
                l_chg_effd_xml = m_page.session().getCachedQuery( g_changed_attr_eff_date);
                if( m_page.isDebug()) l_chg_effd_xml.dump( m_out);
                l_chg_effd     = l_chg_effd_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_attr_eff_date + " Matrix<br/>");
                    l_chg_effd.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_attr_eff_date);
            }
            else
            {
                l_chg_effd     = new wds_query( l_chg_value_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_attr_eff_date + " Matrix<br/>");
                    l_chg_effd.dump( m_out);
                }
            }
        }
    }

    private void update_effdate()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_data::update_effd</h2>");

        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_value_cols, 0);
        l_chg_effd_hash = null;
        if( m_page.parameterExists( "btn_pressed"))
        {
            //=================================================
            // We know this came from this page instead of the
            // search page.
            //=================================================

            //=================================================
            // Detect changes in the values.
            //=================================================
            String l_look_for               = "V_BP_ID_";
            Enumeration l_enum              = m_request.getParameterNames();

            //=================================================
            // Iterate through all of the form elements.
            //=================================================
            if( m_page.isDebug())
            {
                m_out.println( "<span class=\"table-dump\">");
                m_out.println( "<table cellspacing=\"0\">");
                m_out.println( "<tr>");
                    m_out.println( "<th>l_row_num</th>"     );
                    m_out.println( "<th>l_bp_id_field</th>" );
                    m_out.println( "<th>l_bp_id</th>"       );
                m_out.println( "</tr>");
            }
            while( l_enum.hasMoreElements())
            {
                String l_arg_name = (String)l_enum.nextElement();
                String l_old_name = l_look_for;
                if(    (l_arg_name.length() > l_old_name.length())
                    && (l_arg_name.substring( 0, l_old_name.length()).equals( l_old_name)))
                {
                    String l_row_num     = l_arg_name.substring( l_old_name.length(), l_arg_name.length());
                    String l_bp_id_field = l_look_for + l_row_num;
                    String l_bp_id       = m_request.getParameter( l_bp_id_field);

                    if( m_page.isDebug())
                    {
                        m_out.println( "<tr>");
                        m_out.println( "<td>" + l_row_num     + "</td>");
                        m_out.println( "<td>" + l_bp_id_field + "</td>");
                        m_out.println( "<td>" + l_bp_id       + "</td>");
                        m_out.println( "</tr>");
                    }

                    updateValueChangesEffD( l_ChangedRows, l_row_num, l_bp_id);
                }
            }
            if( m_page.isDebug())
            {
                m_out.println( "</table>");
                m_out.println( "</span>");
            }

            l_chg_effd_xml = update_changed_rows( g_changed_attr_eff_date, l_ChangedRows, l_chg_effd, 0, 1, 3);
        }
    }

    private void updateValueChanges( String    a_cache_name
                                   , wds_query l_ChangedRows
                                   , String    a_prepender
                                   , String    a_type
                                   , String    l_row_num
                                   , String    l_bp_id)
    throws wds_stream_exception
    , wds_matrix_exception
    {
        //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: a_prepender: " + a_prepender + "<br/>");
        TreeMap l_new_add_values_map = get_id( a_prepender + "NEW_" + l_row_num + "_");
        //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP1<br/>");
        //if( m_page.isDebug()) wds_utils.dump( m_out, l_new_add_values_map, "l_new_add_values_map");
        //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP2<br/>");
        if( l_new_add_values_map.size() > 0)
        {
            //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP3<br/>");
            TreeMap l_old_add_values_map = get_id( a_prepender + "OLD_" + l_row_num + "_");
            //if( m_page.isDebug()) wds_utils.dump( m_out, l_old_add_values_map, "l_new_old_values_map");
            
            if(    (l_new_add_values_map.size() == 0)
                || (l_old_add_values_map.size() == 0)
                || (l_new_add_values_map.size() != l_old_add_values_map.size()))
                throw new wds_matrix_exception ("** UNEXPECTED: l_new_old_mult_values out of sync");
            //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP4<br/>");
            
            //=====================================================
            // Record the "new" mutiple changes here.
            //=====================================================
            //=====================================================
            // Handle the values here...
            //=====================================================
            //if( m_page.isDebug()) wds_utils.dump( m_out, l_old_add_values_map, "l_old_add_values_map");
            //if( m_page.isDebug()) wds_utils.dump( m_out, l_new_add_values_map, "l_new_add_values_map");
            //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP5<br/>");
            
            Iterator l_i = l_old_add_values_map.keySet().iterator();
            while( l_i.hasNext())
            {
                //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP6<br/>");
                String l_key     = (String)l_i.next();
                String l_old_val = (String)l_old_add_values_map.get( l_key);
                String l_new_val = (String)l_new_add_values_map.get( l_key);
                if( !l_old_val.equals( l_new_val))
                {
                    Vector l_new_row = new Vector();
                    l_new_row.add( new wds_col( a_type));
                    l_new_row.add( new wds_col( l_bp_id));
                    l_new_row.add( new wds_col( m_ATTRIBUTE_ID));
                    l_new_row.add( new wds_col( l_key));
                    l_new_row.add( new wds_col( l_old_val));
                    l_new_row.add( new wds_col( l_new_val));

                    //if( m_page.isDebug()) m_out.println( "maasad::updateValueChanges: CP7<br/>");
                    l_ChangedRows.addRow( l_new_row);
                    if( m_page.isDebug()) m_out.println( "Adding Row to l_ChangedRows: size: " + l_ChangedRows.num_rows() + " x " + l_ChangedRows.num_cols() + "</br>");
                    //if( m_page.isDebug()) l_ChangedRows.dump( m_out);

                    //if( m_page.isDebug())
                    //{
                    //    m_out.println( "Added Row to " + a_cache_name + " Vector<br/>");
                    //    l_ChangedRows.dump( m_out);
                    //}
                }
            }
        }
    }
    
    
    private void updateValueChangesEffD( wds_query l_ChangedRows
                                       , String    l_row_num
                                       , String    l_bp_id)
    throws wds_stream_exception
    , wds_matrix_exception
    {
        String a_prepender  = "V_BP_SCH_EFFD_VAL_";
        String a_cache_name = g_changed_attr_eff_date;
        String a_type       = g_future;
        //if( m_page.isDebug()) m_out.println( "maasad::updateValueChangesEffd: a_prepender: " + a_prepender + "<br/>");

        TreeMap l_new_values_map = get_id( a_prepender + "NEW_" + l_row_num + "_");
        //if( m_page.isDebug()) dump( l_new_values_map, "l_new_values_map");
        if( l_new_values_map.size() > 0)
        {
            TreeMap l_old_values_map = get_id( a_prepender + "OLD_" + l_row_num + "_");
            //if( m_page.isDebug()) dump( l_old_values_map, "l_old_values_map");
            if(    (l_new_values_map.size() == 0)
                || (l_old_values_map.size() == 0)
                || (l_new_values_map.size() != l_old_values_map.size()))
                throw new wds_matrix_exception ("** UNEXPECTED: l_new_old_values out of sync");
            
            //=====================================================
            // Handle the values here...
            //=====================================================
            Iterator l_i = l_old_values_map.keySet().iterator();
            while( l_i.hasNext())
            {
                String l_key     = (String)l_i.next();
                String l_old_val = (String)l_old_values_map.get( l_key);
                String l_new_val = (String)l_new_values_map.get( l_key);
                if( !l_old_val.equals( l_new_val))
                {
                    Vector l_new_row = new Vector();
                    l_new_row.add( new wds_col( a_type));
                    l_new_row.add( new wds_col( l_bp_id));
                    l_new_row.add( new wds_col( m_ATTRIBUTE_ID));
                    l_new_row.add( new wds_col( l_key));
                    l_new_row.add( new wds_col( l_old_val));
                    l_new_row.add( new wds_col( l_new_val));

                    l_ChangedRows.addRow( l_new_row);
                    if( m_page.isDebug()) m_out.println( "(2)Adding Row to l_ChangedRows: size: " + l_ChangedRows.num_rows() + " x " + l_ChangedRows.num_cols() + "</br>");
                    if( m_page.isDebug()) l_ChangedRows.dump( m_out);

                    //if( m_page.isDebug())
                    //{
                    //    m_out.println( "Added Row to " + a_cache_name + " Vector<br/>");
                    //    l_ChangedRows.dump( m_out);
                    //}
                }
            }
        }
    }
    
    
    private Vector get_id_vec( String a_beginning)
    throws wds_stream_exception
    {
        TreeMap l_map = get_id( a_beginning);
        Vector l_vec = new Vector ();
        
        Iterator l_i = l_map.keySet().iterator();
        while( l_i.hasNext())
            l_vec.add( (String)l_map.get( (String)l_i.next()));
            
        return l_vec;
    }
    
    
    private TreeMap get_id( String a_beginning)
    throws wds_stream_exception
    {
        TreeMap l_map = new TreeMap ();
        
        Enumeration l_enum              = m_request.getParameterNames();
        int id = -1;
        //=================================================
        // Iterate through all of the form elements.
        //=================================================
        while( l_enum.hasMoreElements())
        {
            String l_arg_name = (String)l_enum.nextElement();
            //if( m_page.isDebug()) m_out.println( "get_id: looking at: " + l_arg_name + "<br/>");
            if(    (l_arg_name.length() > a_beginning.length())
                && (l_arg_name.indexOf( a_beginning) == 0))
            {
                String l_idx = l_arg_name.substring( a_beginning.length(), l_arg_name.length());
                String l_val = m_request.getParameter( l_arg_name);
                if(    (m_cat_values.col( 0, 1).getString().equals( "Y"))
                    && (l_val.equals( wds_form.f_null_option)))
                    l_val = "";
                l_map.put( l_idx, l_val);
            }
        }
        //if( m_page.isDebug()) m_out.println( "</pre>");
        
        return l_map;
    }

    
    private wds_oracle_sp   m_get_bpart_attributes_sp     = null;
    private wds_oracle_sp   m_scheduled_values_matrix_sp  = null;
    private wds_oracle_sp   m_valid_values_lov_sp         = null;
    private wds_oracle_sp   m_apply_all_sp                = null;
}
