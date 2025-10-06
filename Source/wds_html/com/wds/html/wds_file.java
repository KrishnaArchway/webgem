package com.wds.html;


import com.wds.utils.*;


/**
 * This class embodies the single text box with password protection
 * input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and maxlength can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 */
public class wds_file extends wds_text
{
    public wds_file( wds_form    a_form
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
             , a_size
             , a_size);
        m_html_type = "FILE";
    }

    public wds_file( wds_form    a_form
                   , boolean     a_read_only
                   , String      a_text
                   , String      a_name
                   , String      a_val
                   , boolean     a_required
                   , int         a_size
                   , int         a_maxlength)
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required
             , a_size
             , a_maxlength);
        m_html_type = "FILE";
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.FILE_TYPE; }

    /**
     * This function has a blank body.  It's implementation is to do
     * nothing.
     */
    public void client_js()
    throws wds_stream_exception
    { 
        //client_js_csjs( "CheckElemText");
    }

    /**
     * This will overload the wds_text.post_form method becuase we need to make this a file
     * type widget.
     */
    public void post_form()
    throws wds_stream_exception
    {
        m_log.debug( "wds_file::post_form: enter");
        super.post_form();
    }
}
