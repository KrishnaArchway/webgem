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
public class wds_oracle_base extends wds_logging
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
     * Thi is a base class that will provde resource for both the SQL based
     * and stored procedure based objects.
     */
    public wds_oracle_base( String l_log_str)
    throws SQLException
    , wds_properties_exception
    {
        super( l_log_str);
        m_log.debug( "wds_oracle_base constructor (1 param)");
        m_conn       = getConnection();
        if( m_conn == null)
            m_log.debug( "** m_conn is NULL");
        m_log.debug( "wds_oracle_base initialized");
    }

    /*
     * Thi is a base class that will provde resource for both the SQL based
     * and stored procedure based objects.
     */
    public wds_oracle_base( Connection a_conn, String l_log_str)
    throws SQLException
    {
        super( l_log_str);
        m_log.debug( "wds_oracle_base constructor (1 param)");
        m_conn       = a_conn;
        if( m_conn == null)
            m_log.debug( "** m_conn is NULL");
        m_log.debug( "wds_oracle_base (2) initialized");
    }
    //==========================================================================
    // methods
    //==========================================================================

    public static Vector nameValueVector( wds_query a_query)
    throws SQLException
    , wds_formating_exception
    {
        m_log.debug( "wds_orcle_sp::nameValueVector: " + a_query.num_rows());
        if( a_query.num_cols() != 2)
            throw new wds_formating_exception( "Any lov_procedures must return exactly two columns in name, value order.");
            
        Vector l_vec = new Vector ();
        for( int i = 0; i < a_query.num_rows(); ++i)
        {
            //debug( "wds_orcle_sp::nameValueVector: " + i);
            l_vec.add( new wds_ro_pair( a_query.col( i, 0).getString(), a_query.col( i, 1).getString()));
        }
        return l_vec;
    }

    public Hashtable nameValueHashtable( wds_query a_query)
    throws SQLException
    , wds_formating_exception
    {
        m_log.debug( "wds_orcle_sp::nameValueHashtable: " + a_query.num_rows());
        if( a_query.num_cols() != 2)
            throw new wds_formating_exception( "Any lov_procedures must return exactly two columns in name, value order.");
            
        Hashtable l_hash = new Hashtable ();
        for( int i = 0; i < a_query.num_rows(); ++i)
        {
            //debug( "wds_orcle_sp::nameValueHashtable: " + i);
            
            if( l_hash.containsKey( a_query.col( i, 0).getString()))
                throw new wds_formating_exception ("wds_oracle_base::nameValueHashtable: ITEM " + a_query.col( i, 0).getString() + " is duplicated");
            l_hash.put( (Object)a_query.col( i, 0).getString(), (Object)a_query.col( i, 1).getString());
        }
        return l_hash;
    }

    /**
     * If the constructor containing the a_autoCommit input parameter is used
     * with a value of false, then this procedure will commit the transaction
     * as it exists thus far in the rollback segment of the database.
     */
    public void commit()
    throws java.sql.SQLException
    {
        m_conn.commit();
        m_bRollbackOrCommit = false;
    }

    /**
     * If the constructor containing the a_autoCommit input parameter is used
     * with a value of false, then this procedure will rollback the transaction
     * as it exists thus far in the rollback segment of the database.
     */
    public void rollback()
    throws java.sql.SQLException
    {
        m_conn.rollback();
        m_bRollbackOrCommit = false;
    }

    /**
     * This will return all allocated resources needed to complete the database
     * interaction.
     */
    public void closeConnection()
    throws java.sql.SQLException
    {
        try
        {
            if( m_conn  != null)
            {
                if( m_bRollbackOrCommit == true)
                    rollback(); // Default id no decision was made is to rollback.  This object does not
                                // leave the transaction undetermined.
                m_conn.close();
                m_conn = null;
            }
        }
        catch(Exception exc)
        {
            critical_error( exc);
        }
    }

    /**
     * Calls the connection objects <b>setAutoCommit</b> method.
     */
    public void setAutoCommit( boolean a_autoCommit)
    throws java.sql.SQLException
    { m_conn.setAutoCommit( a_autoCommit); }

    /*
     * This will dump object properties into an wds_stream object.
     */
    public void dump( wds_stream a_out)
    throws wds_stream_exception
    , wds_properties_exception
    {
        a_out.println( "m_bRollbackOrCommit: " + m_bRollbackOrCommit);
        //properties().dump( a_out);
    }

    public String db_error()
    { return m_error; }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    protected Connection        m_conn = null;
    private   boolean           m_bRollbackOrCommit = false;

    //==========================================================================
    // methods
    //==========================================================================
    private Connection getConnection()
    throws wds_properties_exception
    {
        wds_conn_interface  l_conn_base  = null;
        Connection          l_connection = null;
        if( properties().use_datasource())
        {
            m_log.debug( "datasource: " + properties().datasource_name());
            l_conn_base = new wds_arch_conn (properties().datasource_name());
        }
        else
        {
            m_log.debug( "jdbc connection");
            l_conn_base = new wds_jdbc_conn ();
        }

        l_connection = l_conn_base.getConnection();
        m_error      = l_conn_base.db_error();

        return l_connection;
    }

    private        String                m_error           = "";
}
