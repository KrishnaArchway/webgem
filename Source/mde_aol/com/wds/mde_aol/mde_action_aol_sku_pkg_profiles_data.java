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
public class mde_action_aol_sku_pkg_profiles_data
extends mde_action_aol_sku_pkg_profiles_base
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
    public mde_action_aol_sku_pkg_profiles_data( HttpSession          a_session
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
        l_chg_profile_cols.add( "V_NOMN_ID");
        l_chg_profile_cols.add( "V_PROF_ID_NEW");
        l_chg_profile_cols.add( "V_PROF_ID_OLD");
        l_chg_profile_cols.add( "V_ID");
    }

    //protected void get_profile_info()
    //throws wds_stream_exception
    //, wds_xml_session_parm_exception
    //, SQLException
    //{
    //    m_prof_values = m_db.db().select( "select profile "
    //                                    + "from aol_profile "
    //                                    + "where aol_profile_id = " + m_page.getParameterString( "PROFILE_ID") + " "
    //                                    );
    //}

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
            if( m_sp1 != null)
                m_sp1.closeStmt();
            if( m_sp2 != null)
                m_sp2.closeStmt();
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
        throw new mde_grid_exception ("** UNEXPECTED: You need to derrive mde_action_aol_sku_pkg_profiles_base::execute_action");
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
        //=============================================================================
        //=============================================================================
        // Call the apply_all stored procedure.
        //=============================================================================
        //=============================================================================
        m_sp2 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateSkuPkgProfiles.apply_all"
                                  , 6
                                  );

        m_sp2.setStringDrop( m_page.getParameterString( "PARTNER_ID"), wds_form.f_null_option); // 01
        m_sp2.setStringDrop( m_PROFILE_ID,                             wds_form.f_null_option); // 02

        //=============================================================================
        // Get the cached skus query if it exists.
        //=============================================================================
        Vector l_sku_list_vec = new Vector ();
        if( m_page.session().cachedQueryExists( g_page_appender + wds_form_aol_skus_criteria.g_cached_skus))
        {
            wds_xml_query l_curr_skus_doc = m_page.session().getCachedQuery( g_page_appender + wds_form_aol_skus_criteria.g_cached_skus);
            wds_query     l_curr_skus     = l_curr_skus_doc.get_wds_query();
            for( int i = 0; i < l_curr_skus.num_rows(); ++i)
                l_sku_list_vec.add( l_curr_skus.col( i, 0).getString());
        }
        m_sp2.setArray( l_sku_list_vec); // 03

        //=============================================================================
        // Add The "Apply All" parameters
        //=============================================================================
        String l_new_value = m_page.getParameterString( "APPLY_ALL_PROFILE");
        m_sp2.setString( l_new_value ); // 04
        
        //=============================================================================
        // The output parameters...
        //=============================================================================
        int l_iIdxCode7 = m_sp2.setOutInt();    // 05
        int l_iIdxMsg7  = m_sp2.setOutString(); // 06

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp2.exec_str() + "</pre>");
        m_sp2.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode7 = m_sp2.getOutInt( l_iIdxCode7);
        String l_SQLMsg7   = m_sp2.getOutString( l_iIdxMsg7);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode7 + ":" + l_SQLMsg7 + ")</h2>");

        if( l_iSQLCode7 != 0)
            throw new wds_matrix_exception ( "** Error calling frmAOLUpdateSkuPkgProfiles.apply_all: " + l_iSQLCode7 + ") " + l_SQLMsg7);
    }

    protected void get_profiles()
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
        m_sp1 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateSkuPkgProfiles.pkg_profile_lov"
                                  , 4
                                  );

        m_sp1.setStringDrop( m_page.getParameterString( "PARTNER_ID"), wds_form.f_null_option); // 01
                          m_sp1.setOutCursor(); // 02
        int l_iIdxCode2 = m_sp1.setOutInt();    // 03
        int l_iIdxMsg2  = m_sp1.setOutString(); // 04

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp1.exec_str() + "</pre>");
        m_sp1.execute();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode2 = m_sp1.getOutInt( l_iIdxCode2);
        String l_SQLMsg2   = m_sp1.getOutString( l_iIdxMsg2);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode2 + ":" + l_SQLMsg2 + ")</h2>");

        if( l_iSQLCode2 != 0)
            throw new wds_matrix_exception ( "** Could not get m_profiles_qry: " + l_iSQLCode2 + ") " + l_SQLMsg2);

        m_profiles_qry = m_sp1.getQuery();
        if( m_page.isDebug()) { m_out.println( "<h1>m_profiles_qry</h1>"); m_profiles_qry.dump( m_out); }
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
        if( m_page.isDebug()) m_out.println( "<h4>mde_action_aol_sku_pkg_attributes_data::get_matrix_data</h4>");
        get_skus();
        if( m_skus.num_rows() > 0)
            get_profiles();
    }
    
    protected void get_matrix_changes()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        l_iNumRows = m_skus.num_rows();
        
        //=============================================================================
        // Figure out how many rows total for the displayed matrix, and other numbers
        // of interest.
        //=============================================================================
        get_chg_profiles();
        update_chg_profiles();
        if( l_chg_profiles_hash == null)
            l_chg_profiles_hash = l_chg_profiles.indexByID( 0);
    }
    
    //=========================================================================
    // protected member data
    //=========================================================================
    private void get_chg_profiles()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    {
        if( l_chg_profiles == null)
        {
            if( m_page.isDebug()) m_out.println( "Getting " + g_changed_values + " Matrix<br/>");
            if( m_page.session().cachedQueryExists( g_changed_values))
            {
                l_chg_profiles_xml = m_page.session().getCachedQuery( g_changed_values);
                if( m_page.isDebug()) l_chg_profiles_xml.dump( m_out);
                l_chg_profiles     = l_chg_profiles_xml.get_wds_query();
                if( m_page.isDebug())
                {
                    m_out.println( "Cached " + g_changed_values + " Matrix<br/>");
                    l_chg_profiles.dump( m_out);
                }
                m_page.session().removeCachedQuery( g_changed_values);
            }
            else
            {
                l_chg_profiles     = new wds_query( l_chg_profile_cols, 0);
                if( m_page.isDebug())
                {
                    m_out.println( "New " + g_changed_values + " Matrix<br/>");
                    l_chg_profiles.dump( m_out);
                }
            }
        }
    }

    private void update_chg_profiles()
    throws wds_xml_exception
    , wds_stream_exception
    , wds_matrix_exception
    , ParserConfigurationException
    , IOException
    {
        //=============================================================================
        // DETECT CHANGES MADE TO RECORDS
        //=============================================================================
        wds_query l_ChangedRows     = new wds_query( l_chg_profile_cols, 0);
        l_chg_profiles_hash = null;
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
            String l_look_for               = "V_PROF_ID_";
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
                    String l_old_field_name = l_old_name + l_row_num;
                    String l_new_field_name = l_look_for + "NEW_" + l_row_num;
                    String l_old_field_value = m_request.getParameter( l_old_field_name);
                    String l_new_field_value = m_request.getParameter( l_new_field_name);
                    if( l_new_field_value.equals( wds_form.f_null_option))
                        l_new_field_value = "";
                        
                    if( m_page.isDebug())
                    {
                        m_out.println( "l_row_num: "         + l_row_num + "<br/>");
                        m_out.println( "l_old_field_name: "  + l_old_field_name  + "<br/>");
                        m_out.println( "l_old_field_value: " + l_old_field_value + "<br/>");
                        m_out.println( "l_new_field_name: "  + l_new_field_name  + "<br/>");
                        m_out.println( "l_new_field_value: " + l_new_field_value + "<br/>");
                        m_out.println( "<br/>");
                    }

                    if( !l_old_field_value.equals( l_new_field_value))
                    {
                        if( m_page.isDebug()) m_out.println( "<h4>Value Change for "
                                                           + l_look_for
                                                           + " old profile: "
                                                           + l_old_field_value
                                                           + " -> "
                                                           + l_new_field_value
                                                           + "</h4>");

                        String l_nomn_id        = m_request.getParameter( "V_NOMN_ID_"     + l_row_num);
                        //String l_new_prof_id    = m_request.getParameter( "V_PROF_ID_NEW_" + l_row_num);
                        //String l_old_prof_id    = m_request.getParameter( "V_PROF_ID_OLD_" + l_row_num);
                        String l_nomn_prof_id   = m_request.getParameter( "V_ID_"          + l_row_num);

                        //=====================================
                        // Add the new row.
                        //=====================================
                        if( m_page.isDebug())
                        {
                            m_out.println( "l_nomn_id         : " + l_nomn_id         + "<br/>");
                            m_out.println( "l_new_field_value : " + l_new_field_value + "<br/>");
                            m_out.println( "l_old_field_value : " + l_old_field_value + "<br/>");
                            m_out.println( "l_nomn_prof_id    : " + l_nomn_prof_id    + "<br/>");
                        }
                        //if( l_chg_profile_hash.containsKey( l_nomn_id))
                        //{
                        //    Vector l_change_profile_row = (Vector)l_chg_profile_hash.get( l_nomn_id);
                        //    ((wds_col)l_change_profile_row.get( 1)).changeValue( l_new_prof_id);
                        //    ((wds_col)l_change_profile_row.get( 2)).changeValue( l_old_prof_id);
                        //}
                        //else
                        //{
                            Vector l_new_row = new Vector();
                            l_new_row.add( new wds_col( l_nomn_id         ));
                            l_new_row.add( new wds_col( l_new_field_value ));
                            l_new_row.add( new wds_col( l_old_field_value ));
                            l_new_row.add( new wds_col( l_nomn_prof_id    ));

                            l_ChangedRows.addRow( l_new_row);

                            if( m_page.isDebug())
                            {
                                m_out.println( "Added Row to " + g_changed_values + " Matrix<br/>");
                                l_ChangedRows.dump( m_out);
                            }
                        //}
                    }
                }
            }

            l_chg_profiles_xml = update_changed_rows( g_changed_values, l_ChangedRows, l_chg_profiles, 0, -1, -1);
        }
    }

    //=========================================================================
    // private member data
    //=========================================================================
    private wds_oracle_sp   m_sp1                    = null;
    private wds_oracle_sp   m_sp2                    = null;

    protected Vector        l_chg_profile_cols       = new Vector ();
    protected wds_query     m_profiles_qry           = null;
    protected int           l_iNumRows               = 0;

    protected wds_xml_query l_chg_profiles_xml       = null;
    protected wds_query     l_chg_profiles           = null;
    protected Hashtable     l_chg_profiles_hash      = null;

    protected final String  g_chg_value_name         = "chg_prof_value";
    //protected wds_query     m_prof_values            = null;
}
