package com.wds.html;


import com.wds.utils.wds_ro_pair;

import java.util.Vector;

import com.wds.utils.wds_stream_exception;

import com.wds.utils.wds_stream;


/**
 * This class is used to create a bread crumb trail of
 * Text / URL pairs at the top of a web page.
 */
public class wds_breadcrumb
{
    /**
     * Constructor
     */
    public wds_breadcrumb()
    {
    }


    /**
     * Add a URL / Text pair.
     *
     * @param a_URL      The URL that will indicate the target of the bread crumb item.
     * @param a_Caption  The text caption shown in the bread crumb.
     */
    public void add( String a_URL, String a_Caption)
    {
        m_vec.addElement( new wds_ro_pair (a_URL, a_Caption));
    }

    /**
     * This will actually render the UTL / Caption pairs into displayable
     * HTML that has all of the links embedded.
     *
     * @param out The wds_stream that the output is to be written to.
     * @see   wds_stream
     */
    public void render( wds_stream out)
    throws wds_stream_exception
    {
        out.println( "<div class=\"bread-box\">");
        for( int i = 0; i < m_vec.size(); i++)
        {
            wds_ro_pair l_pair = (wds_ro_pair)m_vec.get( i);
            out.println( "<span class=\"bread-crumbs\">"
                       + "&gt;&nbsp;"
                       + "<a href=\"" + l_pair.second() + "\">"
                       + l_pair.first()
                       + "</a>"
                       + "</span>");
        }
        out.println( "</div>");
    }

    private Vector m_vec = new Vector();
}
