package com.wds.html;


import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;


public class wds_phone_num extends wds_text
{
    public int type()
    { return wds_element.PHONE_NUM_TYPE; }

    //=========================================================================
    //=========================================================================
    // CONSTRUCTORS
    //=========================================================================
    //=========================================================================

    public wds_phone_num( wds_form    a_form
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
    	     , 17); // This is for both size and maxlength
    }

    public wds_phone_num( wds_form    a_form
            , boolean     a_read_only
            , String      a_text
            , String      a_name
            , String      a_val
            , boolean     a_required
            , int         a_size)
    {
		super( a_form
		 , a_read_only
		 , a_text
		 , a_name
		 , a_val
		 , a_required
		 , a_size); // We don't want to add a fixed maxlength if this is variable.
    }
    
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemPhone"); }
}
