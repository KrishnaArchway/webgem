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

public class wds_cb_values_ma extends wds_cb_values
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================

    
    //=========================================================================
    // Constructors
    //=========================================================================
    public wds_cb_values_ma( wds_form    a_form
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
    
    protected String cb_getMoreAttrib()
    {
        return getMoreAttrib();    
    }    
    
}