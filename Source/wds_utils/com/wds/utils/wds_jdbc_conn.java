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

//=============================================================================
// Main Class
//=============================================================================
public class wds_jdbc_conn extends wds_logging implements wds_conn_interface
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
     * This is a base class that will provde resource for both the SQL based
     * and stored procedure based objects.
     */
    public wds_jdbc_conn()
    {
        super( "com.wds.utils.wds_jsbc_conn");
        // This does nothing for now...
    }

    public String db_error()
    { return m_error; }

    public Connection getConnection()
    throws wds_properties_exception
    {
        Connection l_connection = null;
        try
        {
            m_log.debug( "wds_oracle_base::getConnection");

            // Load the JDBC driver
            m_log.debug( "driver: " + properties().driver());
            Class.forName( properties().driver());

            // Create a connection to the database
            m_url = properties().uri()
                  + ":@"
                  + properties().server()
                  + ":"
                  + properties().port()
                  + ":"
                  + properties().sid();

            m_log.debug( "url       : " + m_url);
            m_log.debug( "username  : " + properties().username());
            m_log.debug( "properties: " + properties().password());
            l_connection = DriverManager.getConnection( m_url
                                                      , properties().username()
                                                      , properties().password());
        }
        catch (ClassNotFoundException e)
        {
            // Could not find the database driver
            m_error = "Class Not Found Exception";
        }
        catch (SQLException e)
        {
            m_error = e.getMessage();
        }
        m_log.debug( "Reported Error: " + m_error);
        if( m_error.length() > 0)
            throw new wds_properties_exception ("wds_jdbc_conn::getConnection:  ** DATABASE: Driver Connection Failed: " + m_error);

        return l_connection;
    }

    //=======================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    //=======================================================================
    private        String                m_url          = "";
    private        String                m_error        = "";
}
