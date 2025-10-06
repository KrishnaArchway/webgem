package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;
import java.io.*;

import com.wds.utils.wds_stream_exception;


public class wds_zip extends wds_text
{
    public int type()
    { return wds_element.DATE_TYPE; }

    //=========================================================================
    //=========================================================================
    // CONSTRUCTORS
    //=========================================================================
    //=========================================================================

    public wds_zip( wds_form    a_form
                  , boolean     a_read_only
                  , String      a_text
                  , String      a_name
                  , String      a_val
                  , boolean     a_required)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , 10);
        //m_widgetText = "DDDDD or DDDDD-DDDD";
    }

    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemZip"); }
}
