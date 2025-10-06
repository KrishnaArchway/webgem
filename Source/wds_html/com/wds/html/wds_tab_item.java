package com.wds.html;

import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;
import com.wds.utils.wds_stream;
import java.util.Date;

public class wds_tab_item extends Object
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================
    public wds_tab_item( String a_name, String a_url)
    {
        m_name        = a_name;
        m_url         = a_url;
        m_target      = "";
        m_bSingleWord = (m_name.indexOf( " ") == -1);
        m_URLExtender = (m_url.indexOf( "?") == -1) ? "?" : "&";
    }

    public wds_tab_item( String a_name, String a_url, String a_target)
    {
        m_name        = a_name;
        m_url         = a_url;
        m_target      = a_target;
        m_bSingleWord = (m_name.indexOf( " ") == -1);
        m_URLExtender = (m_url.indexOf( "?") == -1) ? "?" : "&";
    }

    public void render( wds_stream out, boolean a_bSelected)
    throws wds_stream_exception
    {
        String l_end_file  = a_bSelected ? "_b.gif" : "_g.gif";

        String l_left_file  = "tab_lt_end"      + l_end_file;
        String l_mid_file   = "tab_middle_fill" + l_end_file;
        String l_right_file = "tab_rt_end"      + l_end_file;

        //int l_width = 20;
        int l_height = wds_tab_menu.m_iMenuHeight;

        out.println( "<td>");
        String l_select_js;
        if( m_target.length() == 0)
            l_select_js = "location.href = '"
                        + m_url
                        + m_URLExtender
                        + "tsx="
                        + (new Date()).getTime()
                        + "';";
        else
            l_select_js = "window.open( '" + m_url + "', '" + m_target + "', ''); return false;";

        out.println( "<span class=\"dynamic-tab\" onClick=\"" + l_select_js + "\">");
        out.println( "<table height=\"" + l_height + "\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\">");
        out.println( "<tr>");
        out.println( "<td valign=\"bottom\" height=\"" + l_height + "\" width=\"26\"><img src=\"../images/" + l_left_file + "\"></td>");
        out.println( "<td valign=\"top\" align=\"center\" height=\"" + l_height + "\" background=\"../images/" + l_mid_file + "\"><a href=\"" + m_url + "\">"
                   + "<div class=\"dynamic-tab-" + (m_bSingleWord ? "single" : "double") + "-text\">"
                   + m_name
                   + "</div>"
                   + "</a></td>");
        out.println( "<td valign=\"bottom\" height=\"" + l_height + "\" width=\"10\"><img src=\"../images/" + l_right_file + "\"></td>");
        out.println( "</tr>");
        out.println( "</table>");
        out.println( "</span>");
        out.println( "</td>");
    }

    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private String  m_name;
    private String  m_url;
    private String  m_target;
    private boolean m_bSingleWord;
    private String  m_URLExtender;
}
