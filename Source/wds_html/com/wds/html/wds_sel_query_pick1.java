package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.wds_stream;
import java.io.*;
import java.util.*;
import com.wds.utils.*;

import com.wds.utils.wds_stream_exception;

public class wds_sel_query_pick1 extends wds_sel_query
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================

    //=========================================================================
    // Accessors
    //=========================================================================
    public int type()
    { return wds_element.SELECTION_TYPE; }

    //=========================================================================
    // Constructors
    //=========================================================================
    public wds_sel_query_pick1( wds_form    a_form
                              , boolean     a_read_only
                              , String      a_text
                              , String      a_name
                              , String      a_val
                              , boolean     a_required
                              , Vector      a_hash
                              )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required
             , a_hash);
    }

    public wds_sel_query_pick1( wds_form    a_form
                              , boolean     a_read_only
                              , String      a_text
                              , String      a_name
                              , String      a_val
                              , boolean     a_required
                              , Vector      a_hash
                              , int         a_multiple_size
                              , boolean     a_all
                              )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required
             , a_hash
             , a_multiple_size
             , a_all
             );
    }
    
    protected boolean forceROSet()
    {
        m_log.debug( "wds_sel_query_pick1::forceROSet: (" + name() + ") enter");
        boolean l_b = (    (m_vect.size() == 1)
                      );
        m_log.debug( "wds_sel_query_pick1::forceROSet: l_b: " + l_b);
        return l_b;
    }
}
