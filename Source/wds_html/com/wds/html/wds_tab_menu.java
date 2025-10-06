package com.wds.html;


import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;
import java.util.Vector;
import com.wds.utils.wds_stream;

public class wds_tab_menu
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================
    public wds_tab_menu()
    {
    }

    public void addItem( String a_title, String a_url)
    {
        wds_tab_item l_ti = new wds_tab_item( a_title, a_url);
        m_vec.addElement( l_ti);
    }

    public void addItem( String a_title, String a_url, String a_target)
    {
        wds_tab_item l_ti = new wds_tab_item( a_title, a_url, a_target);
        m_vec.addElement( l_ti);
    }

    public void render( wds_stream out, int a_TabStop)
    throws wds_stream_exception
    {
        for( int i = 0; i < m_vec.size(); i++)
            ((wds_tab_item)m_vec.get( i)).render( out, (i == a_TabStop));
    }

    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private Vector m_vec = new Vector();
    public final static int m_iMenuHeight = 40;
}
