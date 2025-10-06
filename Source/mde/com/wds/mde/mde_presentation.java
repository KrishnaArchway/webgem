package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;
import java.util.Vector;
import java.util.Hashtable;
import javax.xml.parsers.ParserConfigurationException;

import java.sql.SQLException;

import java.io.IOException;
import java.sql.SQLException;

import org.apache.log4j.Logger;

/**
 * This class is used to encapsulate the will manage a screen presentations SQL query.
 * It also will create SQL for Insert, Update and Delete statements.
 * It will also manage all of the data associated with a screen and
 * the presentation which it belongs to.
 */
public class mde_presentation extends wds_logging
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    public mde_presentation( wds_xml_page a_page
                           , int          a_wg_presentation_id
                           , int          a_wg_screen_id
                           , String       a_ob
                           , boolean      a_bSearchScreen)
    throws java.sql.SQLException
    , wds_stream_exception
    , wds_properties_exception
    , wds_oracle_exception
    {
        super( "com.wds.mde.mde_presentation");
        m_page = a_page;
        init( a_wg_presentation_id, a_wg_screen_id, a_ob, a_bSearchScreen);
    }

    public mde_presentation( wds_xml_page a_page
                           , int a_wg_presentation_id
                           , int a_wg_screen_id
                           , String a_ob)
    throws java.sql.SQLException
    , wds_stream_exception
    , wds_properties_exception
    , wds_oracle_exception
    {
        super( "com.wds.mde.mde_presentation");
        m_page = a_page;
        init( a_wg_presentation_id, a_wg_screen_id, a_ob, false);
    }

    /**
     * This initializes the logger.
     */
    public mde_presentation( wds_xml_page a_page
                           , int a_wg_presentation_id
                           , int a_wg_screen_id)
    throws java.sql.SQLException
    , wds_stream_exception
    , wds_properties_exception
    , wds_oracle_exception
    {
        super( "com.wds.mde.mde_presentation");
        m_page = a_page;
        init( a_wg_presentation_id, a_wg_screen_id, mde_fields.f_default_order_seq, false);
    }
    
    public void close()
    throws SQLException
    {
        if( m_db != null)
        {
            m_db.closeStmt();
            m_db = null;
        }
        if( m_base_connection != null)
        {
            m_base_connection.closeConnection();
            m_base_connection = null;
        }
    }

    public void init( int     a_wg_presentation_id
                    , int     a_wg_screen_id
                    , String  a_ob
                    , boolean a_bSearchScreen)
    throws java.sql.SQLException
    , wds_stream_exception
    , wds_properties_exception
    , wds_oracle_exception
    { // SUB OPTIMAL
        m_base_connection = new wds_oracle_sp ("wg_api_pkg.set_context", 1);
        m_base_connection.setString( m_page.session().getValue( "USER_ID"));
        m_base_connection.execute();

        m_db = new wds_oracle_sql( m_base_connection);
        m_ob = a_ob;

        m_log.debug( "mde_presentation::init: (" + a_wg_presentation_id + ", " + a_wg_screen_id + ", \"" + a_ob + "\")");
        if( a_wg_presentation_id == 0)
        {
            m_log.debug( "mde_presentation::init (2)");
            wds_query l_pid = m_db.select("select distinct wg_presentation_id from wg_screen_order where wg_screen_id = " + a_wg_screen_id);
            if( l_pid.num_rows() == 1)
                a_wg_presentation_id = l_pid.col( 0, 0).getInt();
            m_log.debug( "mde_presentation::init: a_wg_presentation_id: " + a_wg_presentation_id);
        }

        m_log.debug( "mde_presentation::init (3)");
        m_mde_fields = new mde_fields (a_wg_presentation_id, a_wg_screen_id);
        m_mde_fields.setSearchScreen( a_bSearchScreen);
        
        m_log.debug( "mde_presentation::init: error: " + m_db.db_error());
        m_data = m_db.select( m_obj_sql + a_wg_presentation_id);
        m_log.debug( "mde_presentation::init (5)");
    }

    String getSessionString( String a_name)
    throws wds_stream_exception
    {
        m_log.debug( "mde_presentation::getSessionString: a_name: " + a_name);
        return m_page.session().getValue( a_name.toUpperCase());
    }
    
    int getSessionInt( String a_name)
    throws wds_stream_exception
    {
        m_log.debug( "mde_presentation::getSessionInt: a_name: " + a_name);
        return Integer.parseInt( m_page.session().getValue( a_name.toUpperCase()));
    }
    
    public void set_fks( wds_hash a_fks)
    { m_fks = a_fks; }

    public wds_hash get_fks()
    { return m_fks; }

    public int wg_presentation_id()
    { return m_mde_fields.wg_presentation_id(); }

    public String metaDataXML()
    throws ParserConfigurationException
    , IOException
    , SQLException
    , wds_stream_exception
    {
        wds_xml_query l_xmlq = new wds_xml_query (get_wds_query());
        return l_xmlq.getString();
    }

    public wds_oracle_sql db()
    { return m_db; }

    public String client()
    { return m_data.col( 0, m_col_wg_prs_client).getString(); }

    public String description()
    { return m_data.col( 0, m_col_wg_prs_description).getString(); }

    public String cmnt_text()
    { return m_data.col( 0, m_col_wg_prs_cmnt_text).getString(); }

    public String presentation_type()
    { return m_data.col( 0, m_col_wg_prs_presentation_type).getString(); }

    public String maint_report_type()
    { return m_data.col( 0, m_col_wg_prs_maint_report_type).getString(); }

    public String active_flag()
    { return m_data.col( 0, m_col_wg_prs_active_flag).getString(); }

    public String created_by()
    { return m_data.col( 0, m_col_wg_prs_created_by).getString(); }

    public String creation_date()
    { return m_data.col( 0, m_col_wg_prs_creation_date).getString(); }

    public String last_updated_by()
    { return m_data.col( 0, m_col_wg_prs_last_updated_by).getString(); }

    public String last_updated_date()
    { return m_data.col( 0, m_col_wg_prs_last_updated_date).getString(); }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    , SQLException
    {
        a_out.println( "<h1>Dump of presentation data</h1>");
        get_wds_query();
        a_out.println( "<h3>Presentation Data: Query Information</h3>");
        m_wds_query.dump( a_out);
        a_out.println( "<h3>Presentation Data: Dump of item data</h3>");
        m_data.dump( a_out);
        if( m_fks != null)
        {
            a_out.println( "<h3>Presentation Data: Foreign Keys</h3>");
            m_fks.dump( a_out);
        }
        a_out.println( "<hr/>");
    }
    //=========================================================================
    // COLUMN CONSTANTS
    //=========================================================================

    private static String m_col_wg_prs_client              = "A_CLIENT";
    private static String m_col_wg_prs_description         = "A_DESCRIPTION";
    private static String m_col_wg_prs_cmnt_text           = "A_CMNT_TEXT";
    private static String m_col_wg_prs_presentation_type   = "A_PRESENTATION_TYPE";
    private static String m_col_wg_prs_maint_report_type   = "A_MAINT_REPORT_TYPE";
    private static String m_col_wg_prs_active_flag         = "A_ACTIVE_FLAG";
    private static String m_col_wg_prs_created_by          = "A_CREATED_BY";
    private static String m_col_wg_prs_creation_date       = "A_CREATION_DATE";
    private static String m_col_wg_prs_last_updated_by     = "A_LAST_UPDATED_BY";
    private static String m_col_wg_prs_last_updated_date   = "A_LAST_UPDATED_DATE";

    private static String m_col_wg_screen_id       = "A_WG_SCREEN_ID";
    private static String m_col_wg_screen_field_id = "A_WG_SCREEN_FIELD_ID";

    public Vector prepare_screens()
    throws java.sql.SQLException
    , wds_stream_exception
    {
        m_log.debug( "mde_presentation::prepare_screens");
        get_wds_query();

        Vector l_screens = new Vector ();

        int l_num_cols = m_wds_query.num_cols();
        int l_num_rows = m_wds_query.num_rows();
        m_log.debug( "mde_presentation::prepare_screens: rows: " + l_num_rows + " cols: " + l_num_cols);

        int l_wg_screen_id       = 0;
        int l_begin_idx          = 0;

        //debug( "mde_presentation::prepare_screens: starting increments");
        for( int i = 0; i < l_num_rows; ++i)
        {
            //debug( "mde_presentation::prepare_screens: (1)");
            wds_col l_wds_col_wg_screen_id       = m_wds_query.col( i, m_col_wg_screen_id);
            //debug( "mde_presentation::prepare_screens: (2)");
            int l_idx_wg_screen_id       = l_wds_col_wg_screen_id.getInt();
            //debug( "mde_presentation::prepare_screens: (3)");

            //debug( "mde_presentation::prepare_screens: l_wg_screen_id: "           + l_wg_screen_id
            //                                       + " l_idx_wg_screen_id: "       + l_idx_wg_screen_id);

            if( l_idx_wg_screen_id != l_wg_screen_id)
            {
                //debug( "mde_presentation::prepare_screens: transition");
                if( l_wg_screen_id == 0)
                {
                    ;
                    //debug( "mde_presentation::prepare_screens: first element found: " + i);
                }
                else
                {
                    //debug( "mde_presentation::prepare_screens: transitional new screen at: " + l_begin_idx + "," + i + ", " + l_wg_screen_id);
                    l_screens.add( new mde_screen( this, l_begin_idx, i, l_wg_screen_id));
                }
                l_begin_idx = i;
            }
            l_wg_screen_id = l_idx_wg_screen_id;
        }
        m_log.debug( "mde_presentation::prepare_screens: final screen at: " + l_begin_idx + "," + l_num_rows + ", " + l_wg_screen_id);
        l_screens.add( new mde_screen( this, l_begin_idx, l_num_rows, l_wg_screen_id));

        return l_screens;
    }

    public wds_query get_wds_query()
    throws java.sql.SQLException
    , wds_stream_exception
    {
        if( m_wds_query == null)
            m_wds_query = m_mde_fields.getQuery( m_db, m_ob);
        return m_wds_query;

        //if( m_wds_query == null)
        //    m_wds_query = new wds_query (m_mde_fields.getQuery( m_db, m_ob));
        //return m_wds_query;
    }

    public wds_query   m_wds_query = null;

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private static String m_obj_sql = "select a.wg_presentation_id as a_wg_presentation_id"
                                    + ", a.client as a_client"
                                    + ", a.description as a_description"
                                    + ", a.cmnt_text as a_cmnt_text"
                                    + ", a.presentation_type as a_presentation_type"
                                    + ", a.maint_report_type as a_maint_report_type"
                                    + ", a.active_flag as a_active_flag"
                                    + ", a.created_by as a_created_by"
                                    + ", a.creation_date as a_creation_date"
                                    + ", a.last_updated_by as a_last_updated_by"
                                    + ", a.last_updated_date  as a_last_updated_date "
                                    + "from wg_presentations a "
                                    + "where a.wg_presentation_id="
                                    ;

    private mde_fields      m_mde_fields = null;
    private wds_query       m_data       = null;
    private wds_oracle_sql  m_db         = null;
    private String          m_ob         = "";
    private wds_stream      m_debug      = null;
    private wds_xml_page    m_page       = null;
    private wds_hash        m_fks        = null;

    private wds_oracle_sp   m_base_connection = null;
    public  wds_oracle_sp   get_base_connection()
    { return m_base_connection; }

    public String getPageParameter( String a_name)
    {
        return m_page.getParameter( a_name);
    }

    public String get_pk_value( String a_key_name)
    throws wds_stream_exception
    {
        if( m_fks != null)
        {
            String l_value = m_fks.get( a_key_name);
            if( l_value == null)
            {
                wds_stream l_oss = new wds_sstream ();
                m_fks.dump( l_oss);
                m_log.debug( "mde_presentation::get_pk_value: ** COULD NOT FIND PK VALUE:\n" + l_oss.str());
            }
            return l_value;
        }
        else
            m_log.debug( "mde_presentation::get_pk_value: No FKS passed in");
        return "";
    }
    public void setDebug( wds_stream a_wds_stream)
    { m_debug = a_wds_stream; }

    public void sdebug( String s)
    throws wds_stream_exception
    { if( m_debug != null) m_debug.println( s); }
}
