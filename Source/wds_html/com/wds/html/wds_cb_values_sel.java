package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Vector;

import com.wds.utils.wds_ro_pair;
import com.wds.utils.wds_stream;
import com.wds.utils.wds_sstream;
import com.wds.utils.wds_stream_exception;
import com.wds.utils.wds_utils;

public class wds_cb_values_sel extends wds_cb_values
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
    { return wds_element.CB_VALUES_ALL; }

    //=========================================================================
    // Constructors
    //=========================================================================
    public wds_cb_values_sel( wds_form    a_form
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
        m_bAddSelections = true;
    }
}
