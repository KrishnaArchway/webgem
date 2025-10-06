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
public class mde_action_aol_store_attributes_base
extends mde_action_aol_store_base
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
    public mde_action_aol_store_attributes_base( HttpSession          a_session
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
    
    protected void insertModuleUsage()
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        if(    (!m_page.parameterExists( "self"))
            && (!m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set))
            && (!m_page.parameterExists( "back")))
        {
            String l_results = wds_oracle_sp.set_module_visit( m_db.get_base_connection()
                                          , m_page.session().getValue( "USER_ID")
                                          , "frmAOLCategoryMaint");
            if( m_page.isDebug())
                m_out.println( "<h4>insertModuleUsage: " + l_results + "</h4>");
        }
        else if( m_page.isDebug())
            m_out.println( "<h4>insertModuleUsage: cannot execute</h4>");
    }
    
    protected void removedCachedQueries( boolean l_bEvenCriterAndBPs)
    throws wds_xml_exception
    , ParserConfigurationException
    , IOException
    {
        if(    (!m_page.parameterExists( "self"))
            && (!m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set))
            && (!m_page.parameterExists( "back")))
        {
            m_page.session().removeIfCachedQueryExists( g_changed_attr_current_values);
            m_page.session().removeIfCachedQueryExists( g_changed_attr_eff_date);
            m_page.session().removeIfCachedQueryExists( g_changed_attr_future_values);
            if( l_bEvenCriterAndBPs == true)
            {
            m_page.session().removeIfCachedQueryExists( g_cached_criteria);
            m_page.session().removeIfCachedQueryExists( g_cached_bps);
            }
            m_page.writeSession();
        }
    }
    
    protected void get_bps( String a_include_frequency
                          , String a_cached_criteria
                          , String a_cached_bps
                          )
    throws wds_xml_exception
    , wds_matrix_exception
    , SQLException
    , wds_stream_exception
    , wds_oracle_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    {
        if( m_page.isDebug()) m_out.println( "<h4>mde_action_aol_store_base::get_bps</h4>");
        //=============================================================================
        //=============================================================================
        // Get the number of child profiles for this profile
        //=============================================================================
        //=============================================================================
        m_ATTRIBUTE_ID = m_page.getParameterString( "ATTRIBUTE_ID");
        if( m_page.isDebug()) m_out.println( "<h4>m_ATTRIBUTE_ID: " + m_ATTRIBUTE_ID + "</h4>");

        m_sp1 = new wds_oracle_sp (m_db.get_base_connection()
                                  , "frmAOLUpdateStoreAttributes.get_bps_list"
                                  , 13
                                  );

        m_sp1.setStringDrop( m_page.getParameterString( "PARTNER_ID"), wds_form.f_null_option); // 01
        m_sp1.setStringDrop( m_ATTRIBUTE_ID,                           wds_form.f_null_option); // 02
        m_sp1.setStringDrop( m_page.getParameterString( "STATE_ID"),   wds_form.f_null_option); // 03
        m_sp1.setStringDrop( m_page.getParameterString( "SORT_BY"),    wds_form.f_null_option); // 04
        m_sp1.setStringDrop( m_page.getParameterString( "STATUS"),     wds_form.f_null_option); // 05

        //=============================================================================
        // Get the cached criteria query if it exists.
        //=============================================================================
        Vector l_attributes_vec = new Vector ();
        Vector l_operators_vec  = new Vector ();
        Vector l_values_vec     = new Vector ();
        if( m_page.session().cachedQueryExists( a_cached_criteria))
        {
            wds_xml_query l_curr_crit_doc = m_page.session().getCachedQuery( a_cached_criteria);
            wds_query     l_curr_crit     = l_curr_crit_doc.get_wds_query();
            for( int i = 0; i < l_curr_crit.num_rows(); ++i)
            {
                l_attributes_vec.add( l_curr_crit.col( i, 0).getString());

                l_operators_vec.add(  wds_utils.replace( wds_utils.replace( l_curr_crit.col( i, 1).getString()
                                                                          , "&gt;"
                                                                          , ">")
                                                       , "&lt;"
                                                       , "<"));
                //l_operators_vec.add(  l_curr_crit.col( i, 1).getString());

                l_values_vec.add(     l_curr_crit.col( i, 2).getString());
            }
        }
        m_sp1.setArray( l_attributes_vec); // 06
        m_sp1.setArray( l_operators_vec);  // 07
        m_sp1.setArray( l_values_vec);     // 08

        //=============================================================================
        // Get the cached bps query if it exists.
        //=============================================================================
        Vector l_bp_list_vec = new Vector ();
        if( m_page.session().cachedQueryExists( a_cached_bps))
        {
            wds_xml_query l_curr_bps_doc = m_page.session().getCachedQuery( a_cached_bps);
            wds_query     l_curr_bps     = l_curr_bps_doc.get_wds_query();
            for( int i = 0; i < l_curr_bps.num_rows(); ++i)
                l_bp_list_vec.add( l_curr_bps.col( i, 0).getString());
        }
        m_sp1.setArray( l_bp_list_vec); // 09
        m_sp1.setString( a_include_frequency); // 10

                          m_sp1.setOutCursor(); // 11
        int l_iIdxCode1 = m_sp1.setOutInt();    // 12
        int l_iIdxMsg1  = m_sp1.setOutString(); // 13

        if( m_page.isDebug()) m_out.println( "<pre>" + m_sp1.exec_str() + "</pre>");
        m_sp1.execute();
        //if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        int    l_iSQLCode1 = m_sp1.getOutInt( l_iIdxCode1);
        String l_SQLMsg1   = m_sp1.getOutString( l_iIdxMsg1);

        if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode1 + ":" + l_SQLMsg1 + ")</h2>");

        if( l_iSQLCode1 != 0)
            throw new wds_matrix_exception ( "** Could not get l_bps: " + l_iSQLCode1 + ") " + l_SQLMsg1);

        m_bps = m_sp1.getQuery( l_iStartRow, l_iEndBefore);
        if( m_page.isDebug()) { m_out.println( "<h1>m_bps</h1>"); m_bps.dump( m_out); }

        //=============================================================================
        // Get a vector of BP's on this page...
        //=============================================================================
        m_bp_page_vec = new Vector ();
        for( int i = 0; i < m_bps.num_rows(); ++i)
        m_bp_page_vec.add( m_bps.col( i, 0).getString());
    }

    protected final String g_changed_attr_current_values     = "changed_attr_current_values";
    protected final String g_changed_attr_eff_date           = "changed_attr_eff_date";
    protected final String g_changed_attr_future_values      = "changed_attr_future_values";
    protected final String g_attr_appender                   = "stattr_";
    protected final String g_cached_criteria                 = g_attr_appender + g_base_cached_criteria;
    protected final String g_cached_bps                      = g_attr_appender + g_base_cached_bps;
    protected String       m_ATTRIBUTE_ID                    = "";
    protected Vector       m_bp_page_vec                     = null;

    //=========================================================================
    // private member data
    //=========================================================================
    private wds_oracle_sp   m_sp1                    = null;
    protected final int       l_iPageSize                    = 200;
    protected       int       l_iStartRow                    = 0;
    protected       int       l_iEndBefore                   = l_iPageSize;

    protected       wds_query m_bps                          = null;
}
