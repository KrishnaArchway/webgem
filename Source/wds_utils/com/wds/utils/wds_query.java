package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import java.lang.Integer;
import java.util.Iterator;
import java.util.Vector;
import java.util.Hashtable;
import java.util.Enumeration;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;

//=============================================================================
// Main Class
//=============================================================================
/**
 * This class us used to give a data structure to a arbitrary java.sql.ResultSet
 * JDBC query return, and to give it a persistent random access data structure.
 */
 public class wds_query extends wds_logging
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
     * This will convert a result set into a wds_query object.  This object is
     * used in place of a "libhtweight" CachedResultSet.  It's purpose is to convert
     * the query into a data structure.
     */
    public wds_query ( ResultSet a_rs)
    throws wds_stream_exception
    , SQLException
    {
        super( "com.wds.utils.wds_query");
        init( a_rs, 0, 0);
    }
    
    /**
     * This will make a blank wds_query object.  It is used when we want to
     * make a matrix of blank values for loading purposes.
     */
    public wds_query ( Vector a_columns, int a_num_rows)
    {
        super( "com.wds.utils.wds_query( Vector, int)");
        for( int i = 0; i < a_columns.size(); ++i)
        {
            m_col_index.put( new Integer (i), (String)a_columns.get( i));
            m_col_names.put( (String)a_columns.get( i), new Integer (i));
        }
        for( int j = 0; j < a_num_rows; ++j)
        {
            Vector l_vec = new Vector ();
            for( int i = 0; i < a_columns.size(); i++)
                l_vec.add( new wds_col ());
            m_data.add( l_vec);
        }
        m_end_before = a_num_rows;
    }
    
    //public void expand_to( wds_query a_that_qry)
    //throws wds_matrix_exception
    //{
    //    if( a_that_qry.num_cols() != num_cols())
    //        throw new wds_matrix_exception ("wds_query::expand_to: COLUMNS SIZE MUST MATCH");
    //    if( a_that_qry.num_rows() <= num_rows())
    //        throw new wds_matrix_exception ("wds_query::expand_to: PASSED IN MATRIX MUST BE LARGER");
    //        
    //    for( int i = 0; i < a_that_qry.num_rows() - num_rows(); ++i)
    //    {
    //        Vector l_newRow = new Vector ();
    //        for( int j = 0; j < num_cols(); ++j)
    //            l_newRow.add( new wds_col ());
    //                m_data.add( l_newRow);
    //    }
    //}
    
    public boolean compare( wds_query a_that_qry)
    throws wds_matrix_exception
    {
        return compare( a_that_qry, null);
    }
    
    public boolean compare( wds_query a_that_qry, Vector l_ignore_cols)
    throws wds_matrix_exception
    {
        if( a_that_qry.num_rows() != num_rows())
            return false;

        if( a_that_qry.num_cols() != num_cols())
            return false;
            
        if(    (l_ignore_cols != null)
            && (l_ignore_cols.size() != a_that_qry.num_cols()))
            throw new wds_matrix_exception ("** wds_query::compare: for a non-null l_ignore_cols must be the same size: " 
                                           + l_ignore_cols.size() 
                                           + " as a_that_qry.num_cols(): "
                                           + a_that_qry.num_cols()
                                           );

        for( int i = 0; i < a_that_qry.num_rows(); ++i)
        {
            for( int j = 0; j < a_that_qry.num_cols(); ++j)
            {
                if (    (    (l_ignore_cols == null)
                          || (    (l_ignore_cols != null)
                               && (((String)l_ignore_cols.get( j)).equals( "N")) // Don't ignore this column...
                             )
                        )
                     && (!a_that_qry.col( i, j).getNullableString().equals( col( i, j).getNullableString()))) // Compare 2 values: "" returned for null 
                    return false;
            }
        }
        
        return true;
    }
    
    /**
     * This will make a 1 column wds_query object.  It has one row
     * for each item in the String array.
     */
    public wds_query ( String[] l_ary)
    {
        super( "com.wds.utils.wds_query( Vector, int)");
        for( int i = 0; i < 1; ++i)
        {
            m_col_index.put( new Integer (i), "ID");
            m_col_names.put( "ID", new Integer (i));
        }
        for( int j = 0; j < l_ary.length; ++j)
        {
            Vector l_vec = new Vector ();
            l_vec.add( new wds_col (l_ary[ j]));
            m_data.add( l_vec);
        }
        m_end_before = l_ary.length;
    }
    
    /**
     * This will convert a result set into a wds_query object.  This object is
     * used in place of a "libhtweight" CachedResultSet.  It's purpose is to convert
     * the query into a data structure.
     */
    public wds_query ( ResultSet a_rs, int a_start_row, int a_end_before)
    throws wds_stream_exception
    , SQLException
    {
        super( "com.wds.utils.wds_query( ResultSet, int, int)");
        init( a_rs, a_start_row, a_end_before);
    }
    
    /**
     * This is the copy constuctor
     */
    public wds_query( wds_query a_query)
    {
        super( "com.wds.utils.wds_query( wds_query)");
        int i = 0;
        for( i = 0; i < a_query.num_cols(); ++i)
        {
            m_col_index.put( new Integer (i), a_query.colName( i));
            m_col_names.put( a_query.colName( i), new Integer (i));
        }
        for( int j = 0; j < a_query.num_rows(); ++j)
        {
            Vector l_vec = new Vector ();
            for( i = 0; i < a_query.num_cols(); i++)
                l_vec.add( new wds_col (a_query.col( j, i).getString()));
            m_data.add( l_vec);
        }
        m_start_row     = a_query.start_row();
        m_end_before    = a_query.end_before();
        m_more          = a_query.more();
        m_iRecordCount  = a_query.iRecordCount();
        m_bCountRecords = a_query.bCountRecords();
    }
   
    /**
     * This is the copy constuctor
     */
    public wds_query( int a_divide_by, int a_offset, wds_query a_query)
    throws wds_matrix_exception
    {
        super( "com.wds.utils.wds_query( int, int, wds_query)");
        
        //=====================================================================
        // Make sure that the paramters are legitamate.
        //=====================================================================
        if( (a_query.num_cols() % a_divide_by) != 0)
            throw new wds_matrix_exception ("** UNEXPECTED: com.wds.utils.wds_query( int, int, wds_query) passed in query with number of columns not divisible by " + a_divide_by);
        
        //if(    (a_query.num_cols() == 0)
        //    || (a_query.num_rows() == 0))
        //    throw new wds_matrix_exception ("** UNEXPECTED: com.wds.utils.wds_query( int, int, wds_query) needs a matrix with non zero rows and columns.");

        if( a_query.num_cols() == 0)
            throw new wds_matrix_exception ("** UNEXPECTED: com.wds.utils.wds_query( int, int, wds_query) needs a matrix with non zero columns.");

        if(    (a_divide_by < 0)
            || (a_offset    < 0))
            throw new wds_matrix_exception ("** UNEXPECTED: com.wds.utils.wds_query( int, int, wds_query) a_divide_by and a_offset must be positive integers.");

        if( a_divide_by == 0)
            throw new wds_matrix_exception ("** UNEXPECTED: com.wds.utils.wds_query( int, int, wds_query) since a_divide_by is zero, use com.wds.utils.wds_query( wds_query) instead.");
 
        if( a_divide_by < a_offset)
            throw new wds_matrix_exception ("** UNEXPECTED: com.wds.utils.wds_query( int, int, wds_query) a_divide_by must be greater the a_offset.");

        //=====================================================================
        //=====================================================================
        int i = a_offset;
        for( i = a_offset; i < a_query.num_cols(); i += a_divide_by)
        {
            int l_idx = (i - a_offset) / a_divide_by;
            m_col_index.put( new Integer (l_idx), a_query.colName( i));
            m_col_names.put( a_query.colName( i), new Integer (l_idx));
        }
        for( int j = 0; j < a_query.num_rows(); ++j)
        {
            Vector l_vec = new Vector ();
            for( i = a_offset; i < a_query.num_cols(); i += a_divide_by)
                l_vec.add( new wds_col (a_query.col( j, i).getString()));
            m_data.add( l_vec);
        }
        m_start_row     = a_query.start_row();
        m_end_before    = a_query.end_before();
        m_more          = a_query.more();
        m_iRecordCount  = a_query.iRecordCount();
        m_bCountRecords = a_query.bCountRecords();
    }
   
   /**
    * Use this Constructor to create a query from a row range of another query (Bob L)
    *
    */
    public wds_query( wds_query a_query, int a_start_row, int a_end_before)
    throws wds_matrix_exception
    {
        super( "com.wds.utils.wds_query( wds_query,int,int)");

        if( a_start_row >= a_query.num_rows()) throw new wds_matrix_exception ("wds_query::get_sub_query: ** UNEXPECTED: Start Row is greater than query size.");
        if( a_start_row >= a_end_before)       throw new wds_matrix_exception ("wds_query::get_sub_query: ** UNEXPECTED: Start Row must be less than End Before.");
        if( a_end_before > a_query.num_rows()) throw new wds_matrix_exception ("wds_query::get_sub_query: ** UNEXPECTED: end Before is greater than the query size.");
        
        int count = a_end_before - a_start_row;
        int i = 0;
        for( i = 0; i < a_query.num_cols(); ++i)
        {
            m_col_index.put( new Integer ( i), a_query.colName( i));
            m_col_names.put( a_query.colName( i), new Integer ( i));
        }
        for( int j = 0; j < count; ++j)
        {
            Vector l_vec = new Vector ();
            for( i = 0; i < a_query.num_cols(); i++)
                l_vec.add( new wds_col (a_query.col( j + a_start_row, i).getString()));
            m_data.add( l_vec);
        }
        m_start_row     = 0;
        m_end_before    = count;
        m_more          = false;
        m_iRecordCount  = count;
        m_bCountRecords = true;
    }
    
    /**
     * This will convert a Vector of Vectors with uniform rows into a matrix.
     * IT DOES NOT VERIFY THAT EACH SUB VECTOR HAS EQUAL COLUMNS.
     */
    //public wds_query( Vector a_vec)
    //throws wds_matrix_exception
    //{
    //    super( "com.wds.utils.wds_query");
    //    if( a_vec.size() == 0)
    //        throw new wds_matrix_exception ("** UNEXPECTED: wds_query::wds_query: a_vec cannot be empty.");
    //    Vector l_row_vec = (Vector)a_vec.get( 0);
    //    for( int i = 0; i < l_row_vec.size(); ++i)
    //    {
    //        String l_columnNmae = "c" + (i+1);
    //        m_col_index.put( new Integer (i), l_columnNmae);
    //        m_col_names.put( l_columnNmae, new Integer (i));
    //    }
    //
    //    // Check to make sure the columns are the same
    //    for( int i = 1; i < a_vec.size(); ++i)
    //        if( ((Vector)a_vec.get( 0)).size() != ((Vector)a_vec.get( i)).size())
    //            throw new wds_matrix_exception ("** UNEXPECTED: wds_query::wds_query: a_vec sub vectors not uniform length.");
    //
    //    if( l_row_vec.size() == 0)
    //        throw new wds_matrix_exception( "wds_query( Vector a_vec) need all vectors in a_vec to be of non-zero size");
    //
    //    if( !(l_row_vec.get( 0) instanceof wds_ro_pair))
    //        throw new wds_matrix_exception( "wds_query( Vector a_vec) need all vectors in a_vec to have type wds_ro_pair as vector elements.");
    //
    //    m_iRecordCount = a_vec.size();
    //    m_more = false;
    //    m_data = new Vector (a_vec);
    //    m_start_row  = 0;
    //    m_end_before = m_iRecordCount;
    //}
    
    /**
     * This will convert a Vector of Vectors with uniform rows into a matrix.
     * IT DOES NOT VERIFY THAT EACH SUB VECTOR HAS EQUAL COLUMNS.
     */
    public wds_query( Vector a_vec)
    throws wds_matrix_exception
    {
        super( "com.wds.utils.wds_query");
        if( a_vec.size() == 0)
            throw new wds_matrix_exception ("** UNEXPECTED: wds_query::wds_query: a_vec cannot be empty.");
        Vector l_row_vec = (Vector)a_vec.get( 0);
        for( int i = 0; i < a_vec.size(); ++i)
        {
            String l_columnNmae = "c" + (i+1);
            m_col_index.put( new Integer (i), l_columnNmae);
            m_col_names.put( l_columnNmae, new Integer (i));
        }

        // Check to make sure the columns are the same
        for( int i = 1; i < a_vec.size(); ++i)
            if( ((Vector)a_vec.get( 0)).size() != ((Vector)a_vec.get( i)).size())
                throw new wds_matrix_exception ("** UNEXPECTED: wds_query::wds_query: a_vec sub vectors not uniform length.");

        if( l_row_vec.size() == 0)
            throw new wds_matrix_exception( "wds_query( Vector a_vec) need all vectors in a_vec to be of non-zero size");

        if( !(l_row_vec.get( 0) instanceof String))
            throw new wds_matrix_exception( "wds_query( Vector a_vec) need all vectors in a_vec to have type String as vector elements.");

        m_more = false;
        
        //=====================================================================
        // Original Code
        //=====================================================================
        //m_iRecordCount = a_vec.size();
        //m_data = new Vector (a_vec);
        //=====================================================================
        
        //=====================================================================
        // THis code is to preserve the Vector data.  Usually, the vectors
        // are columns however, and this will not suffice.
        //=====================================================================
        //m_iRecordCount = a_vec.size();
        //m_data = new Vector ();
        //for( int r = 0; r < a_vec.size(); ++r)
        //{
        //    Vector l_new_row = new Vector ();
        //    Vector l_old_row = (Vector)a_vec.get( r);
        //    for( int c = 0; c < l_old_row.size(); ++c)
        //        l_new_row.add( new wds_col ( (String)l_old_row.get( c)));
        //    m_data.add( l_new_row);            
        //}
        //=====================================================================
        
        //=====================================================================
        // Above code transposed...
        //=====================================================================
        m_iRecordCount = l_row_vec.size();
        m_data = new Vector ();
        for( int r = 0; r < l_row_vec.size(); ++r)
            m_data.add( new Vector ());

        for( int r = 0; r < l_row_vec.size(); ++r)
            for( int c = 0; c < a_vec.size(); ++c)
            {
                Vector l_old_col_vec = (Vector)a_vec.get( c);
                Vector l_new_col_vec = (Vector)m_data.get( r);
                l_new_col_vec.add( new wds_col ( (String)l_old_col_vec.get( r)));
            }
        //=====================================================================
        
        
        m_start_row  = 0;
        m_end_before = m_iRecordCount;
    }
    
    /**
     * This function will cleanse the matrix of unwanted characters.
     */
    public void regexReplace( String a_searchFor, String a_replaceWith)
    {
        for( int r = 0; r < num_rows(); ++r)
            for( int c = 0; c < num_cols(); ++c)
                col( r, c).changeValue( col( r, c).getString().replaceAll( a_searchFor, a_replaceWith));
    }
    
    /**
     * This returns a subset of the number of rows in this object.
     * The sub-matrix wds_query object returned is a copy of the rows
     * in this matrix.  The submatrix will have counts as though it
     * represents a complete rowset starting at index 0.
     */
    public wds_query get_sub_query( int a_start_row, int a_end_before)
    throws wds_matrix_exception
    {
        if(    (a_start_row < 0)
            || (a_start_row >= a_end_before))
            throw new wds_matrix_exception ("** UNEXPECTED: wds_query.get_sub_query( int " + a_start_row + " , int " + a_end_before + ") has a_start_row out of range.");

        if(    (a_end_before <= 0)
            || (a_end_before > num_rows())
            || (a_end_before <= a_start_row)
           )
            throw new wds_matrix_exception ("** UNEXPECTED: wds_query.get_sub_query( int " + a_start_row + " , int " + a_end_before + ") has a_end_before out of range.");
        Vector l_vec_of_rows = new Vector ();
        for( int l_row = a_start_row; l_row < a_end_before; ++l_row)
            l_vec_of_rows.add( m_data.get( l_row));
            
        return new wds_query( l_vec_of_rows);
    }

    /**
     * This will convert a result set into a wds_query object.  This object is
     * used in place of a "lightweight" CachedResultSet.  It's purpose is to convert
     * the query into a data structure.
     */
    private void init ( ResultSet a_rs, int a_start_row, int a_end_before)
    throws wds_stream_exception
    , SQLException
    {
        m_start_row  = a_start_row;
        m_end_before = a_end_before;
        m_log.debug( "wds_query::init: a_start_row: " + a_start_row + " a_end_before: " + a_end_before);
        try
        {
            ResultSetMetaData l_rsmd = a_rs.getMetaData();
            for( int i = 1; i <= l_rsmd.getColumnCount(); i++)
            {
                //m_log.debug( "wds_query::init: cols [" + i + "] of " + l_rsmd.getColumnCount());
                m_col_index.put( new Integer (i-1), l_rsmd.getColumnName( i));
                m_col_names.put( l_rsmd.getColumnName( i), new Integer (i-1));
            }
            m_iRecordCount = 0;
            while( a_rs.next())
            {
                //m_log.debug( "wds_query::init: iter [" + a_rs.getRow() + "] " + m_iRecordCount);
                if(    (m_iRecordCount >= a_start_row)
                    && (    (a_end_before == 0)             // COUNTING RECORDS
                         || (m_iRecordCount < a_end_before) // COUNTING RECORDS
                       )
                  )
                {
                    //m_log.debug( "wds_query::init: added (" + ( l_rsmd.getColumnCount() > 1
                    //                                         ? a_rs.getString( 1)
                    //                                         : "") + ")");
                    Vector l_vec = new Vector ();
                    for( int i = 1; i <= l_rsmd.getColumnCount(); i++)
                    {
                        String l_str = a_rs.getString( i);
                        if(    (a_rs.wasNull())
                            || (l_str == ""))
                            l_vec.add( new wds_col ());
                        else
                        {
                            l_vec.add( new wds_col (l_str));
                            //m_log.debug( " -> (" + l_str + ")");
                        }
                    }
                    //m_log.debug( "wds_query::init: add row " + m_data.size());
                    m_data.add( l_vec);
                }
                m_iRecordCount++;

                //=============================================================
                // Commented out when counting records
                //=============================================================
                if(    (m_bCountRecords == false)
                    && (m_iRecordCount == a_end_before) // If a_end_before is zero, it will never break.
                  ) // Note, we don't have to cover the a_end_before == 0 case.  It is incremented above.
                {
                    //m_log.debug( "wds_query::init: breaking");
                    break;
                }
            }

            if(    (m_bCountRecords == false)
                && (a_rs.next() == true))
                m_more = true;
            else if (    (m_bCountRecords == true)
                      && (m_iRecordCount > a_end_before))
                m_more = true;

            //m_log.debug( "wds_query::init: added rows " + m_data.size());
        }
        catch( SQLException e)
        {
            wds_sstream l_wds = new wds_sstream ();
            int i = 0;
            do
            {
                l_wds.println( "********************** SQL Chained Exception: " + (i++) + " ************************");
                l_wds.dumpStackTrace( e);
            } while ((e = e.getNextException()) != null);
            m_log.warn( l_wds.str());
            throw e;
        }
    }
    
    /**
     * This will index the rows by whatever colum index is passed in.
     */
    public Hashtable indexByID( int a_iColIdx)
    throws wds_matrix_exception
    {
        if( a_iColIdx >= num_cols())
            throw new wds_matrix_exception ("** UNEXPECTED: wds_query::indexByID(int) recived an index which does not exists.  Passed " + a_iColIdx + " and only " + num_cols() + " exists.");

        m_id = new Hashtable ();
        for( int i = 0; i < m_data.size(); ++i)
        {
            Vector l_vec = row( i);
            m_id.put( ((wds_col)l_vec.get( a_iColIdx)).getString()
                    , l_vec);
        }
        
        return m_id;
    }

    /**
     * This will index the rows by whatever colum index is passed in.
     */
    public Hashtable indexByID( int a_iColIdx1, int a_iColIdx2)
    throws wds_matrix_exception
    {
        if(    (a_iColIdx1 >= num_cols())
            || (a_iColIdx2 >= num_cols()))
            throw new wds_matrix_exception ("** UNEXPECTED: wds_query::indexByID(int, int) recived an index which does not exists.  Passed " + a_iColIdx1 + ", " + a_iColIdx2 + " and only " + num_cols() + " exists.");

        m_id = new Hashtable ();
        for( int i = 0; i < m_data.size(); ++i)
        {
            Vector l_vec = row( i);
            m_id.put( ((wds_col)l_vec.get( a_iColIdx1)).getString()
                    + "|"
                    + ((wds_col)l_vec.get( a_iColIdx2)).getString()
                    , l_vec);
        }
        
        return m_id;
    }

    /**
     * This will index the rows by whatever colum index is passed in.
     */
    public Hashtable indexByID( int a_iColIdx1, int a_iColIdx2, int a_iColIdx3)
    throws wds_matrix_exception
    {
        if(    (a_iColIdx1 >= num_cols())
            || (a_iColIdx2 >= num_cols())
            || (a_iColIdx3 >= num_cols()))
            throw new wds_matrix_exception ("** UNEXPECTED: wds_query::indexByID(int, int) recived an index which does not exists.  Passed " + a_iColIdx1 + ", " + a_iColIdx2 + ", " + a_iColIdx3 + " and only " + num_cols() + " exists.");

        m_id = new Hashtable ();
        for( int i = 0; i < m_data.size(); ++i)
        {
            Vector l_vec = row( i);
            m_id.put( ((wds_col)l_vec.get( a_iColIdx1)).getString()
                    + "|"
                    + ((wds_col)l_vec.get( a_iColIdx2)).getString()
                    + "|"
                    + ((wds_col)l_vec.get( a_iColIdx3)).getString()
                    , l_vec);
        }
        
        return m_id;
    }

    /**
     * This will add a row of values if it is unique.
     *
     * @return  true if the row was added, else false
     */
    public boolean addRowIfUnique( Vector a_column)
    throws wds_matrix_exception
    {
        m_log.debug( "wds_query::addRowIfUnique");
        checkVectorForAdd( a_column);
        
        //int i = 0;
        //for( i = 0; i < num_rows(); ++i)
        //    if( ((Vector)m_data.get( i)).equals( a_column))
        //        break; // Found a match!
        //
        //if( i < num_rows())
        //{
        //    m_log.debug( "wds_query::addRowIfUnique: found match, not adding row");
        //    return false;
        //}
        
        for( int i = 0; i < num_rows(); ++i)
        {
            boolean l_bMatch = true;
            for( int j = 0; j < num_cols(); ++j)
            {
                m_log.debug( "wds_query::addRowIfUnique"
                           + "cmp col(" + i + ", " + j + ") = "
                           + col( i, j).getString()
                           + "a_column[" + j + "] = " 
                           + ((wds_col)a_column.get( j)).getString()
                           );
                if( !(col( i, j).getString()).equals( ((wds_col)a_column.get( j)).getString()))
                {
                    m_log.debug( "wds_query::addRowIfUnique: MISMATCH!");
                    l_bMatch = false;
                    break;
                }
            }
            if( l_bMatch)
            {
                m_log.debug( "wds_query::addRowIfUnique: found match, exiting");
                return false;
            }
        }
        
        m_log.debug( "wds_query::addRowIfUnique: never found match, adding row");
        addTheRow( a_column);
        return true;            
    }
    
    /**
     * This will add a row of data (if compatable) to the matrix.
     */
    public void addRow( Vector a_column)
    throws wds_matrix_exception
    {
        m_log.debug( "wds_query::addRow");
        checkVectorForAdd( a_column);
        addTheRow( a_column);
    }
    
    /**
     * This will actually add the row of data to the Vector of Vectors
     * which makes up the matrix.
     */
    public void addTheStrings( String [] a_vals)
    throws wds_matrix_exception
    {
        m_log.debug( "wds_query::addTheStrings");
        Vector l_tmpVec = new Vector();
        l_tmpVec.add( new wds_col( ""));
        checkVectorForAdd( l_tmpVec);

        for( int i = 0; i < a_vals.length; ++i)
        {
            Vector l_vec = new Vector ();
            l_vec.add( new wds_col( a_vals[ i]));
            m_data.add( l_vec);
        }        
        m_iRecordCount += a_vals.length;
        m_end_before += a_vals.length;
    }

    /**
     * This will actually add the row of data to the Vector of Vectors
     * which makes up the matrix.
     */
    public void addUniqueStrings( String [] a_vals)
    throws wds_matrix_exception
    {
        m_log.debug( "wds_query::addTheRow");
        Vector l_tmpVec = new Vector();
        l_tmpVec.add( new wds_col( "not used"));
        checkVectorForAdd( l_tmpVec);
        
        Hashtable l_hash = new Hashtable ();
        int i = 0;
        for( i = 0; i < num_rows(); ++i)
        {
            if( !l_hash.containsKey( col( i, 0).getString()))
                l_hash.put( col( i, 0).getString(), "");
        }
        
        for( i = 0; i < a_vals.length; ++i)
        {
            if( !l_hash.containsKey( a_vals[ i]))
            {
                Vector l_vec = new Vector ();
                l_vec.add( new wds_col( a_vals[ i]));
                m_data.add( l_vec);
                m_iRecordCount++;
                m_end_before++;
            }        
        }        
    }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        dump( a_out, "");
    }
    
    public void dump( wds_stream a_out, String a_str)
    throws wds_stream_exception
    {
        m_log.debug( "wds_query::dump: CP01");
        if( a_str.length() > 0)
            a_out.println( "<h4>" + a_str + "</h4>");
        a_out.println( "<span class=\"table-dump\">");
        a_out.println( "<table cellspacing=\"0\">");

        int l_num_rows = num_rows();
        int l_num_cols = num_cols();

        m_log.debug( "wds_query::dump: CP02");
        a_out.println( "<tr>");
        a_out.println( "<th>Row</th>");
        for( int i = 0; i < l_num_cols; ++i)
        {
            String l_col_name = (String)m_col_index.get( new Integer (i));
            a_out.println( "<th>" + i + ":" + l_col_name + "</th>");
        }
        a_out.println( "</tr>");
        m_log.debug( "wds_query::dump: CP03");

        for( int i = 0; i < l_num_rows; ++i)
        {
            a_out.println( "<tr>");
        //m_log.debug( "wds_query::dump: CP03a");
            a_out.println( "<th>" + i + "</th>");
        //m_log.debug( "wds_query::dump: CP03b");
            Vector l_row = (Vector)m_data.get( i);
            for( int j = 0; j < l_num_cols; ++j)
            {
        //m_log.debug( "wds_query::dump: CP03c");
                wds_col l_col = (wds_col)l_row.get( j);
        //m_log.debug( "wds_query::dump: CP03d");
                a_out.print( "<td>");
                if( l_col.isNull())
                    a_out.print( "[NULL]");
                else
                    a_out.print( l_col.getString());
                a_out.println( "</td>");
            }
            a_out.println( "</tr>");
        }
        m_log.debug( "wds_query::dump: CP04");

        a_out.println( "<tr>");
        a_out.println( "<td colspan=\""      + (l_num_cols + 1) + "\">");
        a_out.println( "<b>Number of Rows</b>: "    + l_num_rows                       + "&nbsp;");
        a_out.println( "<b>Number of Columns</b>: " + l_num_cols                       + "&nbsp;");
        a_out.println( "<b>Start Row</b>: "         + m_start_row                      + "&nbsp;");
        a_out.println( "<b>End Before</b>: "        + m_end_before                     + "&nbsp;");
        a_out.println( "<b>More</b>: "              + (m_more          ? "Yes" : "No") + "&nbsp;");
        a_out.println( "<b>Count Records</b>: "     + (m_bCountRecords ? "Yes" : "No") + "&nbsp;");
        a_out.println( "<b>Record Count</b>: "      + m_iRecordCount);
        a_out.println( "</td>");
        a_out.println( "</tr>");

        a_out.println( "</table>");
        a_out.println( "</span>");
        m_log.debug( "wds_query::dump: CP05");
    }

    /**
     * This function will trim every column value in the matrix.
     */
    public void trim()      
    throws wds_stream_exception
    {
        m_log.debug( "wds_query::trim");
        int l_num_rows = num_rows();
        int l_num_cols = num_cols();
        for( int i = 0; i < l_num_rows; ++i)
        {
            Vector l_row = (Vector)m_data.get( i);
            for( int j = 0; j < l_num_cols; ++j)
            {
                wds_col l_col = (wds_col)l_row.get( j);
                l_col.trim();
            }
        }
    }
    
    //==========================================================================
    // memthods
    //==========================================================================
    /**
     * This will return the number of columns returned from the
     * java.sql.ResultSetMetaData object.
     */
    public int num_cols()
    { return m_col_index.size(); }

    /**
     * This will return a column name given an integer 0 based index.
     */
    public String colName( int a_idx)
    { return (String)m_col_index.get( new Integer (a_idx)); }

    /**
     * This will return the number of rows in the dataset.
     */
    public int num_rows()
    { return m_data.size(); }

    /**
     * This will return a row of the dataset if given the index position.
     *
     * @param    The 0th based index of rows in the dataset.  This must be
     *           0 or greater and less then the num_rows() value.
     */
    public Vector row( int i)
    { 
      //debug( "wds_query::row:i = " + i + ".");
      //debug( "wds_query::row:num_rows: " + num_rows() + ".");
      return (Vector)m_data.get( i); 
    }

    /**
     * This function will return the wds_col value at the index position of the column
     * postition in the dataset.This must be
     *
     * @param    The 0th based index of rows in the dataset.  This must be
     *           0 or greater and less then the num_cols() value.
     *
     * @see wds.com.utils.wds_col
     */
    public wds_col col( int a_row_idx, int a_col_idx)
    {
        //debug( "wds_query::col( " + a_row_idx + ", " + a_col_idx + ")");
        Vector l_vec = row( a_row_idx);
        //debug( "wds_query::col row: " + (l_vec == null ? "NULL" : "VALUE"));
        wds_col l_col = (wds_col)l_vec.get( a_col_idx);
        //debug( "wds_query::col col: " + (l_col == null ? "NULL" : l_col.getString()));
        return l_col;
    }

    public int position( String a_col_name)
    {
        Integer l_int = (Integer)m_col_names.get( a_col_name);
        return l_int.intValue();
    }

    /**
     * This function will return if a column of a certian name exists.
     */
    public boolean col_exists( String a_col_name)
    //throws wds_pairs_exception
    {
        return m_col_names.containsKey( a_col_name);
    }

    /**
     * This function will return the wds_col value at the column_name column
     * postition in the dataset.  The column name must be EXAXCTLY as it is returned
     * by the java.sql.ResultSetMetaData object.
     *
     * Note: This is not as effecient as getting the column with the index.
     *
     * @see wds.com.utils.wds_col
     */
    public wds_col col( int a_row_idx, String a_col_name)
    //throws wds_pairs_exception
    {
        if( !m_col_names.containsKey( a_col_name))
        {
            m_log.debug("wds_query::wds_col: COLUMN NOT PRESENT (" + a_row_idx + "): " + a_col_name);
            return new wds_col();
        }

        Integer l_int = (Integer)m_col_names.get( a_col_name);
        return col( a_row_idx, l_int.intValue());
    }

    public int start_row()
    { return m_start_row; }

    public int end_before()
    { return m_end_before; }

    public boolean more()
    { return m_more; }
    
    public boolean bCountRecords()
    { return m_bCountRecords; }

    public boolean colExists( String a_name)
    { return m_col_names.containsKey( a_name); }

    public int iRecordCount()
    { return m_iRecordCount; }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // Methods
    //==========================================================================
    /**
     * This checks to make sure the Vector has a compatable number of columns.
     * If it does not, the function will throw a wds_matrix_exception.
     */
    private void checkVectorForAdd( Vector a_column)
    throws wds_matrix_exception
    {
        m_log.debug( "wds_query::checkVectorForAdd");
        // If there is no columns currently, then any
        if( a_column.size() != m_col_names.size())
            throw new wds_matrix_exception ("wds_query::checkVectorForAdd: ** UNEXPECTED: You cannot call addRow with a "
                                                              + "vector of size (" + a_column.size() + " then the "
                                                              + "number of columns in the current matrix (" 
                                                              + m_col_names.size() + ").");
    }
    
    /**
     * This will actually add the row of data to the Vector of Vectors
     * which makes up the matrix.
     */
    private void addTheRow( Vector a_column)
    {
        m_log.debug( "wds_query::addTheRow");
        m_data.add( a_column);
        m_iRecordCount++;
        m_end_before++;
    }
    
    //==========================================================================
    // member data
    //==========================================================================
    /**
     * This hash maps the index to the column name.
     */
    private Hashtable m_col_index = new Hashtable ();
    /**
     * This hash maps the column name to the index.
     */
    private Hashtable m_col_names = new Hashtable ();
    /**
     * This Vector will be is a "Vector of Vectors".  Each of the Vectors is
     * a row of wds_col objects that are rows from a result set.
     *
     * @see wds.com.utils.wds_col
     */
    private Vector    m_data          = new Vector ();
    private int       m_start_row     = 0;
    private int       m_end_before    = 0;
    private boolean   m_more          = false;
    private boolean   m_bCountRecords = true;
    private int       m_iRecordCount  = 0;
    
    private Hashtable m_id            = null;
}
