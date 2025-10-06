package com.wds.utils;

//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import java.sql.Connection;
import java.sql.SQLException;
//import java.util.Hashtable;

import javax.naming.InitialContext;
import javax.sql.DataSource;

/**
 * This class will give out JDBC connections
 *
 * @author David Alexander English
 */
public class wds_arch_conn 
extends wds_logging 
implements wds_conn_interface
{
    private wds_sync_table m_map = new wds_sync_table ();
        
    public wds_arch_conn( String a_datasource_name)
    {
        super( "com.wds.utils.wds_arch_conn");
        m_datasource_name = a_datasource_name;
    }

    private DataSource getDataSource( String l_DataSourceName) throws SQLException
    {
        DataSource l_ds = m_map.get( l_DataSourceName);
        if (l_ds == null)
        {
        	try
        	{
      	        InitialContext initCtx = new InitialContext();
                l_ds = (DataSource) initCtx.lookup( l_DataSourceName);
                m_map.put( l_DataSourceName, l_ds);
        	}
    	    catch (javax.naming.NamingException e)
        	{
        		m_db_error = "Unable to find a DataSource for " + l_DataSourceName + " due to " + e.getExplanation();
        		throw new SQLException( m_db_error);
    	    }
        }
        return l_ds;
    }

    public Connection getConnection()
    throws wds_properties_exception
    {
        DataSource l_DataSource = null;
        Connection l_conn       = null;
        try
        {
            l_DataSource = m_map.get( m_datasource_name);
            if( l_DataSource == null)
                l_DataSource = getDataSource( m_datasource_name);
            
            if( l_DataSource != null)
                l_conn = l_DataSource.getConnection();
        }
        //catch (ClassNotFoundException e)
        //{ m_db_error = "Class Not Found Exception"; }
        catch (SQLException e)
        { m_db_error = e.getMessage(); }
        
        if( l_DataSource != null)
        {
            m_db_error = "The data source " + m_datasource_name + " has not been acquired.";
            throw new wds_properties_exception (m_db_error);
        }
        if( l_conn != null)
        {
            m_db_error = "The data source " + m_datasource_name + " could not acquire a connection";
            throw new wds_properties_exception (m_db_error);
        }
        
        return l_conn;
    }
    
    public String db_error()
    { return m_db_error; }
    

    //=======================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    //=======================================================================
    private  String  m_datasource_name = "";
    private  String  m_db_error        = "";
}
