package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import oracle.jdbc.dbaccess.*;
import java.sql.*;

//=============================================================================
// Main Class
//=============================================================================
public interface wds_conn_interface
{
    public String     db_error();
    
    public Connection getConnection()
    throws wds_properties_exception;
}
