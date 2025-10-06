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
import javax.servlet.jsp.JspWriter;
import javax.servlet.http.HttpServletRequest;
import java.sql.SQLException;
import java.util.*;


//=============================================================================
// Main Class
//=============================================================================
public class mde_custom_page extends wds_logging
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /*
     * This initialized a StringWriter and PrintWriter object which is belived
     * to be the most effecient way to make a string stream.
     */
    public mde_custom_page ( wds_xml_page a_page, wds_stream a_out)
    throws wds_stream_exception
    , wds_oracle_exception
    , SQLException
    , wds_properties_exception
    {
        super( "com.wds.mde.mde_custom_page");
        m_out  = a_out;
        m_page = a_page;

        m_base_connection = new wds_oracle_sp ("wg_api_pkg.set_context", 1);
        m_base_connection.setString( m_page.session().getValue( "USER_ID"));
        m_base_connection.execute();

        m_db = new wds_oracle_sql( m_base_connection);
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
    
    public wds_oracle_sql db()
    { return m_db; }

    public  wds_oracle_sp get_base_connection()
    { return m_base_connection; }


    /**
     * This will make a blank wds_query that will be loaded via an input
     * matrix from the HTTP Request object.
     */
    public void load_wds_query ( wds_query a_query, Vector a_columns, HttpServletRequest a_request)
    {
        //=====================================================================
        // Reload the Matrix form initialization values.
        //=====================================================================
        m_log.debug( "Reacalled Values<br/>");
        // Here we need to load the request values back into the matrix
        for( int l_row = 0; l_row < a_query.num_rows(); ++l_row)
        {
            m_log.debug( "<b>l_row</b>: " + l_row + "<br/>");
            for( int l_col = 0; l_col < a_columns.size(); ++l_col)
            {
                m_log.debug( "l_col: " + l_col + "<br/>");
                String l_col_name = ((String)a_columns.get( l_col)) + l_row;
                m_log.debug( "l_col_name " + l_col_name + "<br/>");
                String l_value    = a_request.getParameter( l_col_name.toUpperCase());
                m_log.debug( "l_value " + l_value + "<br/>");
                wds_col l_wds_col = a_query.col( l_row, l_col);                
                if( !l_value.equals( wds_form.f_null_option))
                l_wds_col.changeValue( l_value);
                m_log.debug( "-------------------------------------<br/>");
            }
        }
    }
    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private wds_stream          m_out             = null;
    private wds_xml_page        m_page            = null;
    private wds_oracle_sp       m_base_connection = null;
    private wds_oracle_sql      m_db              = null;
}
