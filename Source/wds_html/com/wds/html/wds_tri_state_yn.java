package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;

import java.io.*;
import java.util.*;
import com.wds.utils.*;


public class wds_tri_state_yn extends wds_radio
{
    public int type()
    { return wds_element.TRI_STATE; }

    public wds_tri_state_yn( wds_form    a_form
                           , boolean     a_read_only
                           , String      a_text
                           , String      a_name
                           , String      a_val
                           , boolean     a_required
                           )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required
             , new Vector ()
             , false);

        m_vect.add( new wds_ro_pair( wds_form.f_null_option, "Either"));
        m_vect.add( new wds_ro_pair( "Y",                    "Yes"));
        m_vect.add( new wds_ro_pair( "N",                    "No"));

        if( val().length() == 0)
            setVal( wds_form.f_null_option);
    }
}
