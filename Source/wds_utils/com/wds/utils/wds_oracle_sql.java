package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import oracle.jdbc.dbaccess.*;
import java.sql.*;
import java.io.IOException;
import java.util.Vector;
import java.util.Hashtable;

//=============================================================================
// Main Class
//=============================================================================
public class wds_oracle_sql extends wds_oracle_base
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    public wds_oracle_sql()
    throws SQLException
    , wds_properties_exception
    {
        super( "com.wds.utils.wds_oracle_sqwl.class");
        m_log.debug( "wds_oracle_sql constructor");
        m_stmt = m_conn.createStatement();
        m_log.debug( "wds_oracle_sql end");
    }

    public wds_oracle_sql( wds_oracle_sp a_sp)
    throws SQLException
    , wds_properties_exception
    {
        super( a_sp.m_conn, "com.wds.utils.wds_oracle_sqwl.class");
        m_log.debug( "wds_oracle_sql constructor");
        m_stmt = m_conn.createStatement();
        m_log.debug( "wds_oracle_sql end");
    }

    /**
     * This will return a wds_query object with the results from a
     * select SQL string passed in.
     *
     * @param  a_sql - The SQL select string to execute.
     */
    public wds_query select( String a_sql, int a_start_row, int a_end_before)
    throws wds_stream_exception
    , SQLException
    {
        m_log.debug( "wds_oracle_sql::select(2): " + a_sql);
        m_sql = a_sql;
        return new wds_query( m_stmt.executeQuery( a_sql), a_start_row, a_end_before);
    }

    /**
     * This will return a wds_query object with the results from a
     * select SQL string passed in.
     *
     * @param  a_sql - The SQL select string to execute.
     */
    public wds_query select( String a_sql)
    throws wds_stream_exception
    , SQLException
    {
        m_log.debug( "wds_oracle_sql::select: " + a_sql);
        m_sql = a_sql;
        m_log.debug( "wds_oracle_sql::select executing");
        ResultSet l_rs = m_stmt.executeQuery( a_sql);
        m_log.debug( "wds_oracle_sql::select executed");
        return new wds_query( l_rs);
    }
    
    /**
     * This returns the SQL that has been used on the last query.
     */
    public String sql()
    {
        return m_sql;
    }

    /**
     * This expects multiple rows with only two columns defined.  The
     * first column will be interpreted as the name, and the second 
     * the value of the returned select.
     */
    public Vector selectNameValueVector( String a_sql)
    throws SQLException
    , wds_stream_exception
    , wds_formating_exception
    {
        m_log.debug( "wds_oracle_sql::selectNameValueVector: " + a_sql);
        wds_query l_rs = select( a_sql);
        return nameValueVector( l_rs);
    }

    /**
     * This expects multiple rows with only two columns defined.  The
     * first column will be interpreted as the name, and the second 
     * the value of the returned select.
     */
    public Hashtable selectNameValueHashtable( String a_sql)
    throws SQLException
    , wds_stream_exception
    , wds_formating_exception
    {
        m_log.debug( "wds_oracle_sql::selectNameValueHashtable: " + a_sql);
        wds_query l_rs = select( a_sql);
        return nameValueHashtable( l_rs);
    }

    /**
     * This is used when a single String values will be returned as the result
     * of a select.
     */
    public String selectValueString( String a_sql)
    throws wds_stream_exception
    , SQLException
    {
        m_log.debug( "wds_oracle_sql::selectValueString: " + a_sql);
        wds_query l_rs = select( a_sql);
        if( l_rs.num_rows() > 0)
        {
            if( l_rs.col( 0, 0).isNull())
                return "";
            return l_rs.col( 0, 0).getString();
        }
        return "";
    }

    /**
     * This is used when a single int values will be returned as the result
     * of a select.
     */
    public int selectValueInt( String a_sql)
    throws wds_stream_exception
    , SQLException
    {
        m_log.debug( "wds_oracle_sql::selectValueInt: " + a_sql);
        wds_query l_rs = select( a_sql);
        if( l_rs.num_rows() > 0)
        {
            if( l_rs.col( 0, 0).isNull())
                return -1;
            return l_rs.col( 0, 0).getInt();
        }
        return -1;
    }

    /**
     * This will execute insert, update or delete SQL statements
     * that do have a wds_query returned as a result of their execution
     * as the select method does.
     *
     * @param  a_sql - The SQL inster, update or delete statement to execute.
     */
    public int execute( String a_sql)
    throws SQLException
    {
        m_log.debug( "wds_oracle_sql::execute: " + a_sql);
        return m_stmt.executeUpdate( a_sql);
    }

    /**
     * This will return all allocated resources needed to complete the database
     * interaction.
     */
    public void closeStmt()
    throws java.sql.SQLException
    {
        if( m_stmt != null)
        {
            m_stmt.close();
            m_stmt = null;
        }
    }

    /**
     * This will return all allocated resources needed to complete the database
     * interaction.
     */
    public void close()
    throws java.sql.SQLException
    {
        closeStmt();
        super.closeConnection();
    }
    
    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private  Statement      m_stmt;
    private  String         m_sql = "";

    //==========================================================================
    // methods
    //==========================================================================
}
