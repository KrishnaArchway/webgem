package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import oracle.jdbc.*;
//import oracle.jdbc.dbaccess.*;
import oracle.sql.*;
import oracle.jdbc.driver.OracleTypes;
import oracle.jdbc.driver.OracleResultSet;
import java.sql.*;
import java.io.IOException;
import java.util.Vector;
import java.util.ArrayList;
import java.util.Date;
//import java.sql.Date;

//=============================================================================
// Main Class
//=============================================================================
public class wds_oracle_sp extends wds_oracle_base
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
     * Initilize this object with specifying the stored procedure name, and the
     * number of parameters that it has.
     *
     * @param  a_proc_name - The name of the stored procedure.  This must be
     *                       qualified with a package name if you are using a
     *                       packaged stored procedure in Oracle.
     *
     * @param  a_num_params - The number of paramaters used as input and output
     *                        to the stored procedure.
     *
     */
     
    private void exec_str( String a_frag)
    {
        try
        {
            m_exec_str.print( a_frag);
        }
        catch( Exception e)
        {
            ; // Do nothing
        }
    }
    public wds_oracle_sp( wds_oracle_sp a_sp, String a_proc_name, int a_num_params, boolean a_bReturnValue)
    throws SQLException
    , wds_properties_exception
    {
        super( a_sp.m_conn, "com.wds.utils.wds_oracle_sp");
        m_bReturnValue = a_bReturnValue;
        m_log.debug( "wds_oracle_sp constructor (4 param)");
        init( a_proc_name, a_num_params);
    }
    
    /**
     * Initilize this object with specifying the stored procedure name, and the
     * number of parameters that it has.
     *
     * @param  a_proc_name - The name of the stored procedure.  This must be
     *                       qualified with a package name if you are using a
     *                       packaged stored procedure in Oracle.
     *
     * @param  a_num_params - The number of paramaters used as input and output
     *                        to the stored procedure.
     *
     */
    public wds_oracle_sp( wds_oracle_sp a_sp, String a_proc_name, int a_num_params)
    throws SQLException
    , wds_properties_exception
    {
        super( a_sp.m_conn, "com.wds.utils.wds_oracle_sp");
        m_log.debug( "wds_oracle_sp constructor (3 param)");
        init( a_proc_name, a_num_params);
    }
    
    /**
     * Initilize this object with specifying the stored procedure name.  It is
     * assumed that it has 0 for the number of parameters.
     *
     * @param  a_proc_name - The name of the stored procedure.  This must be
     *                       qualified with a package name if you are using a
     *                       packaged stored procedure in Oracle.
     */
    public wds_oracle_sp( wds_oracle_sp a_sp, String a_proc_name)
    throws SQLException
    , wds_properties_exception
    {
        super( a_sp.m_conn, "com.wds.utils.wds_oracle_sp");
        m_log.debug( "wds_oracle_sp constructor");
        init( a_proc_name, 0);
    }

    /**
     * Initilize this object with specifying the stored procedure name, and the
     * number of parameters that it has.
     *
     * @param  a_proc_name - The name of the stored procedure.  This must be
     *                       qualified with a package name if you are using a
     *                       packaged stored procedure in Oracle.
     *
     * @param  a_num_params - The number of paramaters used as input and output
     *                        to the stored procedure.
     *
     */
    public wds_oracle_sp( String a_proc_name, int a_num_params)
    throws SQLException
    , wds_properties_exception
    {
        super( "com.wds.utils.wds_oracle_sp");
        m_log.debug( "wds_oracle_sp constructor (3 param)");
        init( a_proc_name, a_num_params);
    }

    /**
     * Initilize this object with specifying the stored procedure name.  It is
     * assumed that it has 0 for the number of parameters.
     *
     * @param  a_proc_name - The name of the stored procedure.  This must be
     *                       qualified with a package name if you are using a
     *                       packaged stored procedure in Oracle.
     */
    public wds_oracle_sp( String a_proc_name)
    throws SQLException
    , wds_properties_exception
    {
        super( "com.wds.utils.wds_oracle_sp");
        m_log.debug( "wds_oracle_sp constructor");
        init( a_proc_name, 0);
    }
    
    public wds_oracle_sp( wds_oracle_sp a_sp) throws SQLException , wds_properties_exception
    {
        super( a_sp.m_conn, "com.wds.utils.wds_oracle_sp");
    }
    
    public Connection getConnection() throws java.sql.SQLException
    {
    	return m_conn;
    }
    

    /**
     * This will initilize the store procedure JDBC structure, and creat
     * the SQL testing and JDBC calling text used.
     */
    private void init( String a_proc_name, int a_num_params)
    throws SQLException
    {
        m_log.debug( "wds_oracle_sp::init: " + a_proc_name + ", " + a_num_params);
        m_proc_name  = a_proc_name;
        m_num_params = a_num_params;

        m_log.debug( "wds_oracle_sp::init 1");
        exec_str( "exec " + m_proc_name);

        if( m_bReturnValue == true)
        {
            m_log.debug( "wds_oracle_sp::init 2");
            m_sql = "{? = call " + m_proc_name + "(";
            for( int i = 0; i < m_num_params; i++)
            {
                if( i != 0)
                    m_sql += ",";
                m_sql += "?";
            }
            m_sql += ")}";
        }
        else
        {
            m_log.debug( "wds_oracle_sp::init 3");
            m_sql = "begin " + m_proc_name + "(";
            for( int i = 0; i < m_num_params; i++)
            {
                if( i != 0)
                    m_sql += ",";
                m_sql += "?";
            }
            m_sql += "); end;";
        }

        m_log.debug( "wds_oracle_sp::init 4: " + m_sql);
        m_cstmt      = m_conn.prepareCall( m_sql);
        m_log.debug( "wds_oracle_sp::init 5: " + m_exec_str.str() + ");");
    }

    //==========================================================================
    // methods
    //==========================================================================

    /**
     * Passes a byte array as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The String value
     *
     * @return          The parameter number
     */
    public int setBytes( byte[] a_bytes)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "'[CLOB]'");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setBytes( " + m_idx + ", '[CLOB]')");
        m_cstmt.setBytes( m_idx, a_bytes);        
        return m_idx;
    }

    /**
     * Passes a String as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The String value
     *
     * @return          The parameter number
     */
    public int setString( String a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "'" + a_val + "'");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setString( " + m_idx + ", '" + a_val + "')");
        m_cstmt.setString( m_idx, a_val);
        return m_idx;
    }
    
    
    

    
    
    
    
    
    /**
     * Passes a String as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The String value
     * @param  a_null   The String that means NULL for the drop down
     *
     * @return          The parameter number
     */
    public int setStringDrop( String a_val, String a_null)
    throws java.sql.SQLException
    {
        if( a_val.equals( a_null))
            return setStringNull();
        return setString( a_val);
    }

    /**
     * Passes a int as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The String value
     * @param  a_null   The String that means NULL for the drop down
     *
     * @return          The parameter number
     */
    public int setIntDrop( String a_val, String a_null)
    throws java.sql.SQLException
    {
        if( a_val.equals( a_null))
            return setIntNull();
        return setInt( Integer.parseInt( a_val));
    }

    /**
     * Passes a String as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The String value
     * @param  a_null   The String that means NULL for the drop down
     *
     * @return          The parameter number
     */
    public int setStringBlank( String a_val)
    throws java.sql.SQLException
    {
        if(    (a_val == null)
            || (a_val.equals( "")))
            return setStringNull();
        return setString( a_val);
    }

    public int setDateBlank( String a_val)
    throws java.sql.SQLException
    {
        if(    (a_val == null)
            || (a_val.equals( "")))
            return setDateNull();
        return setDate( new wds_dateobj( a_val));
    }

    /**
     * Passes a String as a value for a stored procedure input argument
     * that needs to be filtered for wds_form.f_null_option.
     *
     * @param   a_val    The String value
     *
     * @return           The parameter number
     */
    //public int setDrop( String a_val)
    //throws java.sql.SQLException
    //{
    //    exec_str( (m_idx == 0 ? "( " : ", ") + "'" + a_val + "'");
    //    m_idx++;
    //    m_log.warn( "wds_oracle_sp::setDrop( " + m_idx + ", '" + a_val + "')");
    //    if( a_val = wds_
    //    m_cstmt.setNull( m_idx, java.sql.Types.VARCHAR);
    //    m_cstmt.setString( m_idx, a_val);
    //    return m_idx;
    //}

    /**
     * Passes a String as a password for a stored procedure input argument.
     * It is functionally equivalent to <b>setString</b> in terms of database
     * access, but does not allow the value to be written to the log.
     * <p>
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.  It will not contain the actual password used.
     *
     * @param  a_val    The String value
     *
     * @return          The parameter number
     */
    public int setStringPassword( String a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "'********'");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setStringPassword( " + m_idx + ", '********')");
        m_cstmt.setString( m_idx, a_val);
        return m_idx;
    }

    /**
     * Passes a null String as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @return          The parameter number
     */
    public int setStringNull()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "null");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setStringNull( " + m_idx + ")");
        m_cstmt.setNull( m_idx, java.sql.Types.VARCHAR);
        return m_idx;
    }

    /**
     * Passes a int as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The int value
     *
     * @return          The parameter number
     */
    public int setInt( int a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + a_val);
        m_idx++;
        m_log.warn( "wds_oracle_sp::setInt( " + m_idx + ", " + a_val + ")");
        m_cstmt.setInt( m_idx, a_val);
        return m_idx;
    }

    /**
     * Passes a null int as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @return          The parameter number
     */
    public int setIntNull()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "null");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setIntNull( " + m_idx + ")");
        m_cstmt.setNull( m_idx, java.sql.Types.INTEGER);
        return m_idx;
    }

    /**
     * Passes a int as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The int value
     *
     * @return          The parameter number
     */
    public int setDate( wds_dateobj l_do)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "'" + l_do.dateStr() + "'");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setDate( " + m_idx + ", '" + l_do.dateStr() + "')");
        java.sql.Date l_tdate = new java.sql.Date (l_do.getDate().getTime());
        m_cstmt.setDate( m_idx, l_tdate);
        return m_idx;
    }

    /**
     * Passes a null int as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @return          The parameter number
     */
    public int setDateNull()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "null");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setDateNull( " + m_idx + ")");
        m_cstmt.setNull( m_idx, java.sql.Types.DATE);
        return m_idx;
    }

    /**
     * Passes a long as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The long value
     *
     * @return          The parameter number
     */
    public int setLong( long a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + a_val);
        m_idx++;
        m_log.warn( "wds_oracle_sp::setLong( " + m_idx + ", " + a_val + ")");
        m_cstmt.setLong( m_idx, a_val);
        return m_idx;
    }

    /**
     * Passes a null long as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @return          The parameter number
     */
    public int setLongNull()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "null");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setLongNull( " + m_idx + ")");
        m_cstmt.setNull( m_idx, java.sql.Types.NUMERIC);
        return m_idx;
    }

    /**
     * Passes a float as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The float value
     *
     * @return          The parameter number
     */
    public int setFloat( float a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + a_val);
        m_idx++;
        m_log.warn( "wds_oracle_sp::setInt( " + m_idx + ", " + a_val + ")");
        m_cstmt.setFloat( m_idx, a_val);
        return m_idx;
    }

    /**
     * Passes a null float as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @return          The parameter number
     */
    public int setFloatNull()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "null");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setIntNull( " + m_idx + ")");
        m_cstmt.setNull( m_idx, java.sql.Types.FLOAT);
        return m_idx;
    }

    /**
     * Passes a double as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The double value
     *
     * @return          The parameter number
     */
    public int setDouble( double a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + a_val);
        m_idx++;
        m_log.warn( "wds_oracle_sp::setInt( " + m_idx + ", " + a_val + ")");
        m_cstmt.setDouble( m_idx, a_val);
        return m_idx;
    }

    /**
     * Passes a null double as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @return          The parameter number
     */
    public int setDoubleNull()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "null");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setIntNull( " + m_idx + ")");
        m_cstmt.setNull( m_idx, java.sql.Types.DOUBLE);
        return m_idx;
    }

    /**
     * This is to pass an array into a stored procedure.  Right now we cant do
     * that.  So I am using the method of delimiting the entries with a bar.
     *
     * @list            A vector that represents an array to be pased to a stored
     *                  procedure.
     *
     * @return          The parameter number
     */
    public int setArray( Vector a_list)
    throws java.sql.SQLException
    , wds_stream_exception
    {
        m_log.warn( "wds_oracle_sp::setArray:");
        // Print out the array
        exec_str( (m_idx == 0 ? "( " : ", "));
        for( int j = 0; j < a_list.size(); ++j)
            exec_str( (j == 0 ? "split('" : "|") + ((String)a_list.get( j)));
        exec_str( "')");

        ArrayDescriptor l_descriptor    = ArrayDescriptor.createDescriptor( "EGEM_PROD.VCHAR_ARRAY", m_conn);
        String l_data[] = new String[ a_list.size()];
        for( int i = 0; i < a_list.size(); ++i)
            l_data[ i] = (String)a_list.get( i);
        ARRAY l_array_to_pass = new ARRAY( l_descriptor, m_conn, l_data );
        
        m_idx++;
        m_cstmt.setArray( m_idx, l_array_to_pass);
        return m_idx;        
    }
        
    /**
     * This is to pass an array into a stored procedure.  Right now we cant do
     * that.  So I am using the method of delimiting the entries with a bar.
     *
     * @list            A vector that represents an array to be pased to a stored
     *                  procedure.
     *
     * @return          The parameter number
     */
    public int setMatrix( wds_query a_query)
    throws java.sql.SQLException
    , wds_stream_exception
    {
        m_log.warn( "wds_oracle_sp::setMatrix: " + a_query.num_cols() + " vectors");
        exec_str( ", ");
        for( int l_col_idx = 0; l_col_idx < a_query.num_cols(); ++l_col_idx)
        {
        // Print out the array
            ArrayDescriptor l_descriptor    = ArrayDescriptor.createDescriptor( "EGEM_PROD.VCHAR_ARRAY", m_conn);
            String l_data[] = new String[ a_query.num_rows()];
            exec_str( "split( '");
            for( int l_row_idx = 0; l_row_idx < a_query.num_rows(); ++l_row_idx)
            {
                exec_str( l_row_idx == 0 ? "" : "|");
                l_data[ l_row_idx] = a_query.col( l_row_idx, l_col_idx).getString();
                exec_str( l_data[ l_row_idx]);
            }
            exec_str( "') ");
            ARRAY l_array_to_pass = new ARRAY( l_descriptor, m_conn, l_data );
        
            m_idx++;
            m_cstmt.setArray( m_idx, l_array_to_pass);
        }
        return m_idx;        
    }
        
    //public int setArrayNull()
    //throws java.sql.SQLException
    //{
    //    exec_str( (m_idx == 0 ? "( " : ", ") + "null");
    //    m_idx++;
    //    m_log.warn( "wds_oracle_sp::setArrayNull( " + m_idx + ")");
    //    m_cstmt.setNull( m_idx, java.sql.Types.NULL, "EGEM_PROD.VCHAR_ARRAY");
    //    return m_idx;
    //}

    public int setStringArray( Vector a_list)
    throws java.sql.SQLException
    , wds_stream_exception
    {
        m_log.warn( "wds_oracle_sp::setStringArray:");
        wds_sstream l_oss = new wds_sstream ();
        for( int i = 0; i < a_list.size(); ++i)
        {
            if( i != 0)
                l_oss.print( "|");
            l_oss.print( (String)a_list.get( i));
        }
        
        return setString( l_oss.str());
    }

    /**
     * This will set an output type of OracleType.CURSOR.  The
     * REF CURSOR that is returned from the procedure will be
     * a recordset JDBC object.
     *
     * @return          The parameter number
     */
    public int setOutCursor()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_cur");
        m_idx++;
        m_rs_idx = m_idx;
        m_log.warn( "wds_oracle_sp::setOutCursor( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, OracleTypes.CURSOR);
        return m_idx;
    }

    /**
     * This will set an output type of OracleType.CURSOR.  The
     * ARRAY that is returned from the procedure will be
     * a recordset JDBC object.
     *
     * @return          The parameter number
     */
    public int setOutArray()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_cur");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutArray( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, OracleTypes.ARRAY, "EGEM_PROD.VCHAR_ARRAY");
        return m_idx;
    }

    /**
     * Sets the next parameter number as an output <b>NUMBER(N)</b> oracle
     * intrinsic type.  This translates into a <b>RecordSet</b> object in Java.
     *
     * @return          The parameter number
     */
    public int setOutInt()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_int" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutInt( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, java.sql.Types.INTEGER);
        return m_idx;
    }

    /**
     * Sets the next parameter number as an output <b>NUMBER(N)</b> oracle
     * intrinsic type.  This translates into a <b>RecordSet</b> object in Java.
     *
     * @return          The parameter number
     */
    public int setOutDate()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_int" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutInt( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, java.sql.Types.DATE);
        return m_idx;
    }

    /**
     * Sets the next parameter number as an output <b>NUMBER(M,N)</b> oracle
     * intrinsic type.  This translates into a <b>RecordSet</b> object in Java.
     *
     * @return          The parameter number
     */
    public int setOutFloat()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_int" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutInt( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, java.sql.Types.FLOAT);
        return m_idx;
    }

    /**
     * Sets the next parameter number as an output <b>NUMBER(M,N)</b> oracle
     * intrinsic type.  This is if there is more accuracy in the number of significant
     * digits then are supported in the intrinsic Java float type.
     *
     * @return          The parameter number
     */
    public int setOutDouble()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_int" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutDouble( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, java.sql.Types.DOUBLE);
        return m_idx;
    }

    /**
     * Passes a Object as a value for a stored procedure input argument
     * This method will make a <b>warn</b> entry into the log whenever it is executed
     * from the application.
     *
     * @param  a_val    The String value
     *
     * @return          The parameter number
     */
    public int setObject( Object a_val)
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + "'" + a_val + "'");
        m_idx++;
        m_log.warn( "wds_oracle_sp::setObject( " + m_idx + ", '" + a_val + "')");
        m_cstmt.setObject(m_idx, a_val);
        return m_idx;
    }
    
    /**
     * Sets the next parameter number as an output <b>CLOB</b> oracle
     * intrinsic type.  This translates into a <b>RecordSet</b> object in Java.
     *
     * @return          The parameter number
     */
    public int setOutObjectAsCLOB()  throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_clob" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutObjectAsCLOB( " + m_idx + ")");
        m_cstmt.registerOutParameter(m_idx, OracleTypes.CLOB);
        return m_idx;
    }
    
    /**
     * Gets the output <b>VARCHAR2</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutString</b> method.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutString</b> used to setup this output parameter.
     *
     * @return          The String value.
     */
    public Object getOutObject( int a_idx)
    throws java.sql.SQLException
    {
    	Object s = m_cstmt.getObject(a_idx);
        String l_str = "wds_oracle_sp::getOutObject( " + a_idx + "): " + s;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return s;
    }
    
    
    
    /**
     * Sets the next parameter number as an output <b>VARCHAR2</b> oracle
     * intrinsic type.  This translates into a <b>RecordSet</b> object in Java.
     *
     * @return          The parameter number
     */
    public int setOutString()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_varchar" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutString( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, java.sql.Types.VARCHAR);
        return m_idx;
    }

    /**
     * Sets the next parameter number as an output <b>CHAR</b> oracle
     * intrinsic type.  This translates into a <b>RecordSet</b> object in Java.
     *
     * @return          The parameter number
     */
    public int setOutChar()
    throws java.sql.SQLException
    {
        exec_str( (m_idx == 0 ? "( " : ", ") + ":o_out_varchar" + (m_idx + 1));
        m_idx++;
        m_log.warn( "wds_oracle_sp::setOutChar( " + m_idx + ")");
        m_cstmt.registerOutParameter( m_idx, java.sql.Types.CHAR);
        return m_idx;
    }

    //=========================================================================
    // Accessors to get output column from stored procedures.
    //=========================================================================
    /**
     * Gets the output <b>NUMBER(N)</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutInt</b> method.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutInt</b> used to setup this output parameter.
     *
     * @return          The int value.
     */
    public int getOutInt( int a_idx)
    throws java.sql.SQLException
    {
        int i = m_cstmt.getInt( a_idx);
        String l_str = "wds_oracle_sp::getOutInt( " + a_idx + "): " + i;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return i;
    }

    /**
     * Gets the output <b>VARCHAR2</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutString</b> method.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutString</b> used to setup this output parameter.
     *
     * @return          The String value.
     */
    public String getOutString( int a_idx)
    throws java.sql.SQLException
    {
        String s = m_cstmt.getString( a_idx);
        String l_str = "wds_oracle_sp::getOutString( " + a_idx + "): " + s;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return s;
    }

    /**
     * Gets the output <b>NUMERIC(M,N)</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutFloat</b> method.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutFloat</b> used to setup this output parameter.
     *
     * @return          The float value.
     */
    public float getOutFloat( int a_idx)
    throws java.sql.SQLException
    {
        float f = m_cstmt.getFloat( a_idx);
        String l_str = "wds_oracle_sp::getOutFloat( " + a_idx + "): " + f;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return f;
    }

    /**
     * Gets the output <b>NUMERIC(M,N)</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutDouble</b> method.  This is if there is more
     * accuracy in the number of significant digits then are supported in the intrinsic
     * Java float type.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutDouble</b> used to setup this output parameter.
     *
     * @return          The double value.
     */
    public double getOutDouble( int a_idx)
    throws java.sql.SQLException
    {
        double d = m_cstmt.getDouble( a_idx);
        String l_str = "wds_oracle_sp::getOutDouble( " + a_idx + "): " + d;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return d;
    }

    /**
     * Gets the output <b>NUMERIC(M,N)</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutDouble</b> method.  This is if there is more
     * accuracy in the number of significant digits then are supported in the intrinsic
     * Java float type.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutDouble</b> used to setup this output parameter.
     *
     * @return          The double value.
     */
    public wds_dateobj getOutDate( int a_idx)
    throws java.sql.SQLException
    {
        Date d = m_cstmt.getDate( a_idx);
        wds_dateobj l_date = new wds_dateobj (d);
        String l_str = "wds_oracle_sp::getOutDate( " + a_idx + "): " + l_date.dateStr();
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return l_date;
    }

    /**
     * Gets the output <b>CHAR(M)</b> oracle  intrinsic type.  This method must
     * be used in tandem with the <b>setOutChar</b> method.
     *
     * @param  a_idx    This parameter index passed back from the call to
     *                  <b>setOutChar</b> used to setup this output parameter.
     *
     * @return          The char value.
     */
    public String getOutChar( int a_idx)
    throws java.sql.SQLException
    {
        String s = m_cstmt.getString( a_idx);
        String l_str = "wds_oracle_sp::getOutChar( " + a_idx + "): " + s;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        return s;
    }
    
    public Vector getOutArray( int a_idx)
    throws java.sql.SQLException
    {
        m_log.debug( "wds_oracle_sp::getOutArray");
        ARRAY array = ((OracleCallableStatement)m_cstmt).getARRAY( a_idx);
        m_log.debug( "wds_oracle_sp::getOutArray: 1");
        String [] l_values = (String[])array.getArray();
        m_log.debug( "wds_oracle_sp::getOutArray: 2");
        String l_oss = "";
        m_log.debug( "wds_oracle_sp::getOutArray: 3");
        Vector l_vec = new Vector ();
        for( int i = 0; i < l_values.length; ++i)
        {
            if( i == 0)
                l_oss += "{ ";
            else
                l_oss += ", ";
            l_oss += ( "'" + l_values[ i] + "'");
            l_vec.add( l_values[ i]);
        }
        l_oss += " }";
        String l_str = "wds_oracle_sp::getOutArray( " + a_idx + "): " + l_oss;
        m_log.debug( "wds_oracle_sp::getOutArray: 4");
        m_retrievedVars.addElement( l_str);
        m_log.debug( "wds_oracle_sp::getOutArray: 5");
        m_log.warn( l_str);
        m_log.debug( "wds_oracle_sp::getOutArray: 6");
        return l_vec;
    }

    /**
     * Gets the output <b>REF_CURSOR</b> oracle intrinsic type.  This method must
     * be used in tandem with the <b>setOutCursor</b> method.
     *
     * @return          The wds_query object that represents the output cursor value.
     *
     * @see             wds_query
     */
    public Vector getQueryVector()
    throws java.sql.SQLException
    , wds_stream_exception
    , SQLException
    , wds_formating_exception
    {
        m_log.debug( "wds_orcle_sp::getQueryVector");
        wds_query l_rs = getQuery();
        m_log.debug( "wds_orcle_sp::getQueryVector: " + l_rs.num_rows());
        return nameValueVector( l_rs);
    }

    /**
     * Gets the output <b>REF_CURSOR</b> oracle intrinsic type.  This method must
     * be used in tandem with the <b>setOutCursor</b> method.
     *
     * @return          The wds_query object that represents the output cursor value.
     *
     * @see             wds_query
     */
    public wds_query getQuery()
    throws java.sql.SQLException
    , wds_stream_exception
    , SQLException
    {
        return getQuery( 0, 0, m_rs_idx);
    }

    /**
     * Gets the output <b>REF_CURSOR</b> oracle intrinsic type.  This method must
     * be used in tandem with the <b>setOutCursor</b> method.
     *
     * @return          The wds_query object that represents the output cursor value.
     *
     * @see             wds_query
     */
    public wds_query getQuery( int a_start_row, int a_end_before)
    throws java.sql.SQLException
    , wds_stream_exception
    , SQLException
    {
        return getQuery( a_start_row, a_end_before, m_rs_idx);
    }

    /**
     * Gets the output <b>REF_CURSOR</b> oracle intrinsic type.  This method must
     * be used in tandem with the <b>setOutCursor</b> method.
     *
     * @return          The wds_query object that represents the output cursor value.
     *
     * @see             wds_query
     */
    public wds_query getQuery( int a_start_row, int a_end_before, int a_rs_idx)
    throws java.sql.SQLException
    , wds_stream_exception
    , SQLException
    {
        String l_str = "wds_oracle_sp::getQuery(): " + a_rs_idx;
        m_retrievedVars.addElement( l_str);
        m_log.warn( l_str);
        ResultSet l_rs = (ResultSet)m_cstmt.getObject( a_rs_idx);
        wds_query l_query = new wds_query( l_rs, a_start_row, a_end_before);
        l_rs.close();
        return l_query;
    }

    /**
     * Call this to execute the stored procedure.
     */
    public void execute()
    throws java.sql.SQLException
    , wds_oracle_exception
    {
        m_log.warn( "wds_oracle_sp::execute: m_exec_str: " + m_exec_str.str());
        m_log.warn( "wds_oracle_sp::execute: m_sql: " + m_sql);
        int l_expected_num_parms = m_num_params + (m_bReturnValue ? 1 : 0);
        if( l_expected_num_parms != m_idx)
            throw new wds_oracle_exception ( "wds_oracle_sp parameters given (" 
                                           + m_idx 
                                           + ") do not match the counstructor specified number of paramaters (" 
                                           + l_expected_num_parms 
                                           + ").");
        m_cstmt.execute();
        m_log.debug( "wds_oracle_sp::execute complete");
    }

    /*
     * This will dump object properties into an wds_stream object.
     */
    public void dump( wds_stream a_out)
    throws wds_stream_exception
    , wds_properties_exception
    {
        dump( a_out, "");
    }
    /*
     * This will dump object properties into an wds_stream object.
     */
    public void dump( wds_stream a_out, String s)
    throws wds_stream_exception
    , wds_properties_exception
    {
        if( s.length() > 0)
            a_out.println( "<h4>" + s + "</h4>");

        super.dump( a_out);

        a_out.println( "<table border=\"1\">");
        a_out.println( "<tr><th>Exec String</th></tr>");
        a_out.println( "<tr><th>" + m_exec_str.str() + "</th></tr>");
        a_out.println( "<tr><th>SQL String</th></tr>");
        a_out.println( "<tr><th>" + m_sql + "</th></tr>");
        a_out.println( "</table>");
    }

    /**
     * This will return all allocated resources needed to complete the database
     * interaction.
     */
    public void closeStmt()
    throws java.sql.SQLException
    {
        if( m_cstmt != null)
        {
            m_cstmt.close();
            m_cstmt = null;
        }
    }

    /**
     * This will return all allocated resources needed to complete the database
     * interaction.
     */
    public void closeConnection()
    throws java.sql.SQLException
    {
        closeStmt();
        super.closeConnection();
    }

    /**
     * The exec string so it can be used to run the call on the command line.
     */
    public String exec_str()
    { return m_exec_str.str() + ");"; }

    /**
     * The number of parameters recorded so far.  This number gets
     * incremented every time a setXXX( ... ) function is called.
     */
    public int num_params()
    { return m_num_params; }

    /**
     * A boolean interface for the procedure return_code / return_value style
     * of stored procedure.
     *
     * This functional interface assumes the following format:
     *
     * procedure is_my_boolean_func_name
     * ( p_arg           in  varchar2
     * , p_return_code   out number
     * , p_return_value  out varchar2
     * );
     *
     * If the return code of the procedure is not null, then a wds_oracle_exception
     * is thrown.  
     *
     * @return                       A boolean value that indicates weather a "Y" is returned
     *                               from the return_value of the procedure.
     *
     * @see                          wds_oracle_exception
     * @see                          wds_oracle_sp
     */
    public static String get_1val_1( wds_oracle_sp  a_base_connection
                                   , String         a_func_name
                                   , String         a_arg1)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_1val_1");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 4
                                               );

        m_log.debug( "wds_oracle_sp::get_1val_1: 1");
                         l_sp1.setString( a_arg1);
        m_log.debug( "wds_oracle_sp::get_1val_1: 2");
        int l_iIdxVal  = l_sp1.setOutString();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();
        m_log.debug( "wds_oracle_sp::get_1val_1: 3");

        l_sp1.execute();
        m_log.debug( "wds_oracle_sp::get_1val_1: 4");

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
        {
            m_log.debug( "wds_oracle_sp::get_1val_1: 5");
            int    l_SQLCode = l_sp1.getOutInt(    l_iIdxCode);
            String l_SQLMsg  = l_sp1.getOutString( l_iIdxErrm);
            l_sp1.closeStmt();
            throw new wds_matrix_exception( "wds_oracle_sp::get_1val_1 : " + l_SQLCode
                                                                       + " : "
                                                                       + l_SQLMsg
                                                                       );
        }
        m_log.debug( "wds_oracle_sp::get_1val_1: 6");

        String l_return_value = l_sp1.getOutString( l_iIdxVal);
        m_log.debug( "wds_oracle_sp::get_1val_1: 7");
        l_sp1.closeStmt();
        m_log.debug( "wds_oracle_sp::get_1val_1: 8");
        m_log.debug( "is_proc_1: " + l_sp1.exec_str());
        m_log.debug( "wds_oracle_sp::get_1val_1: 9");
        return l_return_value;
    }
    
    /**
     * A boolean interface for the procedure return_code / return_value style
     * of stored procedure.
     *
     * This functional interface assumes the following format:
     *
     * procedure is_my_boolean_func_name
     * ( p_arg           in  varchar2
     * , p_return_code   out number
     * , p_return_value  out varchar2
     * );
     *
     * If the return code of the procedure is not null, then a wds_oracle_exception
     * is thrown.  
     *
     * @return                       A boolean value that indicates weather a "Y" is returned
     *                               from the return_value of the procedure.
     *
     * @see                          wds_oracle_exception
     * @see                          wds_oracle_sp
     */
    public static boolean is_proc_1( wds_oracle_sp  a_base_connection
                                   , String         a_func_name
                                   , String         a_arg1)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::is_proc_1");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 3
                                               );

                         l_sp1.setString( a_arg1);
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::is_proc_1 : " + l_sp1.getOutString( l_iIdxErrm));

        String l_return_value = l_sp1.getOutString( l_iIdxErrm);
        l_sp1.closeStmt();
        m_log.debug( "is_proc_1: " + l_sp1.exec_str());
        return l_return_value.equals( "Y");
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * This functional interface assumes the following format:
     *
     * procedure my_name_lov
     * ( p_lov           out lov_ref_cursor
     * , p_return_code   out number
     * , p_return_value  out varchar2
     * );
     * where type lov_ref_cursor is ref cursor; is declared in the spec.
     *
     * If the return code of the procedure is not null, then a wds_oracle_exception
     * is thrown.  
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     *
     * @return                       A Vector filled with wds_ro_pair objects that is the results 
     *                               of the 2 column cursor passed back from the procedure.
     *
     * @see                          wds_oracle_exception
     * @see                          wds_oracle_sp
     */
    public static Vector get_dd_0( wds_oracle_sp  a_base_connection
                                 , String         a_func_name)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_dd_0");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 3
                                               );

        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::get_dd_0 : " + l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        m_log.debug( "get_dd_0 executes: " + l_sp1.exec_str());
        return l_sp1.nameValueVector( l_sp1_query);
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * This functional interface assumes the following format:
     *
     * procedure my_name_lov
     * ( p_arg1          in  varchar2
     * , p_lov           out lov_ref_cursor
     * , p_return_code   out number
     * , p_return_value  out varchar2
     * );
     * where type lov_ref_cursor is ref cursor; is declared in the spec.
     *
     * If the return code of the procedure is not null, then a wds_oracle_exception
     * is thrown.  
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     * @param  a_arg1                A single String argument ot the stored procedure
     *
     * @return                       A Vector filled with wds_ro_pair objects that is the results 
     *                               of the 2 column cursor passed back from the procedure.
     *
     * @see                          wds_oracle_exception
     * @see                          wds_oracle_sp
     */
    public static Vector get_dd_1( wds_oracle_sp  a_base_connection
                               , String         a_proc_name
                               , String         a_arg1)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_dd_1");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_proc_name
                                               , 4
                                               );

        l_sp1.setString( a_arg1);        
        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::get_dd : " + l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        m_log.debug( "get_dd executes: " + l_sp1.exec_str());
        return l_sp1.nameValueVector( l_sp1_query);
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * This functional interface assumes the following format:
     *
     * procedure my_name_lov
     * ( p_arg1          in  varchar2
     * , p_arg2          in  varchar2
     * , p_lov           out lov_ref_cursor
     * , p_return_code   out number
     * , p_return_value  out varchar2
     * );
     * where type lov_ref_cursor is ref cursor; is declared in the spec.
     *
     * If the return code of the procedure is not null, then a wds_oracle_exception
     * is thrown.  
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     * @param  a_arg1                A first String argument ot the stored procedure
     * @param  a_arg2                A second String argument ot the stored procedure
     *
     * @return                       A Vector filled with wds_ro_pair objects that is the results 
     *                               of the 2 column cursor passed back from the procedure.
     *
     * @see                          wds_oracle_exception
     * @see                          wds_oracle_sp
     */
    public static Vector get_dd_2( wds_oracle_sp  a_base_connection
                                 , String         a_func_name
                                 , String         a_arg1
                                 , String         a_arg2
                                 )
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_dd_2");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 5
                                               );

        l_sp1.setString( a_arg1);        
        l_sp1.setString( a_arg2);        
        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::get_dd_2 : " + l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        m_log.debug( "get_dd_2 executes: " + l_sp1.exec_str());
        return l_sp1.nameValueVector( l_sp1_query);
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * This functional interface assumes the following format:
     *
     * procedure my_name_lov
     * ( p_arg1          in  varchar2
     * , p_arg2          in  varchar2
     * , p_lov           out lov_ref_cursor
     * , p_return_code   out number
     * , p_return_value  out varchar2
     * );
     * where type lov_ref_cursor is ref cursor; is declared in the spec.
     *
     * If the return code of the procedure is not null, then a wds_oracle_exception
     * is thrown.  
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     * @param  a_arg1                A first String argument ot the stored procedure
     * @param  a_arg2                A second String argument ot the stored procedure
     *
     * @return                       A Vector filled with wds_ro_pair objects that is the results 
     *                               of the 2 column cursor passed back from the procedure.
     *
     * @see                          wds_oracle_exception
     * @see                          wds_oracle_sp
     */
    public static String set_module_visit( wds_oracle_sp  a_base_connection
                                         , String         a_user_id
                                         , String         a_module_name)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::set_module_visit");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , "frmAOLUpdateStoreProfAttrCmn.update_module_visit"
                                               , 4
                                               );

        l_sp1.setString( a_user_id);        
        l_sp1.setString( a_module_name);        
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::set_module_visit : " + l_sp1.getOutString( l_iIdxErrm));

        String l_errStr = l_sp1.getOutString( l_iIdxErrm);
        l_sp1.closeStmt();
        m_log.debug( "set_module_visit executes: " + l_sp1.exec_str());

        return l_errStr;
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     * @param  a_arg                 A first String argument ot the stored procedure
     *
     * @return                       A wds_query object that is the results of the cursor passed
     *                               back from the procedure
     */
    public static wds_query get_cursor_0( wds_oracle_sp  a_base_connection
                                        , String         a_func_name)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_cursor_0");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 3
                                               );

        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::get_cursor_1 : " + l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        return l_sp1_query;
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     * @param  a_arg                 A first String argument ot the stored procedure
     *
     * @return                       A wds_query object that is the results of the cursor passed
     *                               back from the procedure
     */
    public static wds_query get_cursor_1( wds_oracle_sp  a_base_connection
                                        , String         a_func_name
                                        , String         a_arg)
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_cursor_1");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 4
                                               );

        l_sp1.setString( a_arg);        
        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::get_cursor_1 : " + l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        return l_sp1_query;
    }
    
    //==========================================================================
    // Some extenstions to make life easier in GM stored procedure interation
    //==========================================================================
    public static wds_query get_cursor_2( wds_oracle_sp  a_base_connection
                                        , String         a_func_name
                                        , String         a_sku
                                        , String         a_arg1
                                        )
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_cursor_2");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 5
                                               );

        l_sp1.setString( a_sku);        
        l_sp1.setString( a_arg1);        
        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        return l_sp1_query;
    }
    
    /**
     * This is used allow us to call a stored procedure with one line
     * of code.  Also, you can used the wds_oracle_sp object supplying
     * the base class.
     *
     * @param  a_base_connection     The connection we should use for the stored procedure call.
     * @param  a_func_name           The name of the procedure we are going to call.
     * @param  a_arg                 A first String argument ot the stored procedure
     *
     * @return                       A wds_query object that is the results of the cursor passed
     *                               back from the procedure
     */
    public static wds_query get_cursor_4( wds_oracle_sp  a_base_connection
                                        , String         a_func_name
                                        , String         a_arg1
                                        , String         a_arg2
                                        , String         a_arg3
                                        , String         a_arg4
                                        )
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        m_log.debug( "wds_oracle_sp::get_cursor_4");
        wds_oracle_sp l_sp1 = new wds_oracle_sp( a_base_connection
                                               , a_func_name
                                               , 7
                                               );

        l_sp1.setString( a_arg1);        
        l_sp1.setString( a_arg2);        
        l_sp1.setString( a_arg3);        
        l_sp1.setString( a_arg4);        
        int l_iIdxCur  = l_sp1.setOutCursor();
        int l_iIdxCode = l_sp1.setOutInt();
        int l_iIdxErrm = l_sp1.setOutString();

        l_sp1.execute();

        if( l_sp1.getOutInt( l_iIdxCode) != 0)
            throw new wds_matrix_exception( "wds_oracle_sp::get_cursor_1 : " + l_sp1.getOutString( l_iIdxErrm));

        wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
        return l_sp1_query;
    }

// Added by Shrinivas for NEW ITEM SETUP
	public int setArray( ArrayList a_list,String strDiscriptorParam[])
    throws java.sql.SQLException
    , wds_stream_exception
    {
        m_log.warn( "wds_oracle_sp::setArray:");
       
		StructDescriptor beanDesc 			= 	StructDescriptor.createDescriptor ( strDiscriptorParam[0] , m_conn );
        ArrayDescriptor anArrayDescriptor 	= 	new oracle.sql.ArrayDescriptor ( strDiscriptorParam[1] , m_conn );

        Object[] lobjarrObjs = new Object[a_list.size()];        
        for(int j=0;j<a_list.size();j++)
        {
        	Vector v_list	=	(Vector)a_list.get(j);
        	String l_data[] = new String[ v_list.size()];
            for( int i = 0; i < v_list.size(); ++i)
            {            
            	l_data[i] = (String)v_list.get(i);
            	//System.out.println("Value "+i+" == >> "+(String)v_list.get( i));            
            }                   
        	STRUCT beanStruct = new STRUCT ( beanDesc , m_conn , l_data );  
    		lobjarrObjs[j] = beanStruct;
        	
        }

        ARRAY l_array_to_pass = new ARRAY( anArrayDescriptor, m_conn, lobjarrObjs );
        
        m_idx++;
        m_cstmt.setArray( m_idx, l_array_to_pass);
        return m_idx;        
    }
// Ended by Shrinivas for NEW ITEM SETUP    

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private CallableStatement        m_cstmt         = null;
    //private OraclePreparedStatement  m_cstmt         = null;

    private String             m_proc_name     = "";
    private int                m_num_params    = 0;
    private wds_sstream        m_exec_str      = new wds_sstream ();
    private String             m_sql           = "";
    private int                m_idx           = 0;
    private int                m_rs_idx        = 0;
    private boolean            m_bReturnValue  = false;
    private Vector             m_retrievedVars = new Vector ();    

    //==========================================================================
    // methods
    //==========================================================================
}
