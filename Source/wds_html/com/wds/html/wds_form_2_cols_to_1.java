package com.wds.html;


import org.apache.log4j.Logger;
import com.wds.utils.*;
import org.apache.log4j.Logger;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;

import java.io.*;
import java.util.*;

/**
 * This class encapsulates all of the information needed to fully
 * generate an <b>HTML form</b>.  Primarily, it has a Vector of form
 * elements that are know to derrive from wds_element.  That way we
 * can polymorphically create the forms by allowing each element to
 * specify what Java Script and <b>HTML &lt;INPUT&gt;</b> elements make
 * up the form element.
 */
public class wds_form_2_cols_to_1 extends wds_form
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================

    //=========================================================================
    // Constructors
    //=========================================================================
    /**
     * Constructor
     *
     * @param a_out        The wds_stream that is used as the page rendering stream for a JSP page processing a request.
     * @param a_form_name  The name of the form HTML attribute.
     * @param a_action     The name of the processing URL for the form
     * @see   wds_stream
     */
    public wds_form_2_cols_to_1 ( wds_stream   a_out
                                , String       a_form_name
                                , String       a_action
                                , wds_stream   a_other_html
                                , int          a_switch_col
                                )
    {
        super( a_out
             , a_form_name
             , a_action);
        m_other_html         = a_other_html;
        m_switch_col         = a_switch_col;
    }

    public void render_table()
    throws wds_stream_exception
    {
        m_log.debug( "wds_form_2_cols_to_1::render_table: enter");
    	boolean l_bRequired          = false;
    	boolean l_bAllFieldsRequired = true;
        int     i                    = 0;

        if( m_list.size() > 0)
            render_instr();

        m_out.println( "<div class=\"" + m_table_class + "\">");
        m_out.print( "<table border=\"");
        m_out.print( m_border);
        m_out.println( "\">");
    	boolean l_bAllReadOnly = true;

        m_log.debug( "wds_form_2_cols_to_1::render_table: list size: " + m_list.size());
        int l_iCount = 0;
        for( i = 0; i < m_list.size(); i++)
        {
            wds_element l_element = (wds_element)m_list.get( i);
            //m_log.debug( "-------------ELEMENT DATA (" + i + ")------------------------");
            m_log.debug( "wds_form_2_cols_to_1::render_table: l_elem( " + i + "): " + l_element.name());
            //m_log.debug( "wds_form_2_cols_to_1::render_table: type: " + l_element.type() + ".");
            //m_log.debug( "wds_form_2_cols_to_1::render_table: read_only: " + l_element.read_only() + ".");
            //m_log.debug( "wds_form_2_cols_to_1::render_table: val: " + l_element.val() + ".");
            //m_log.debug( "wds_form_2_cols_to_1::render_table: text: " + l_element.text() + ".");
            //m_log.debug( "wds_form_2_cols_to_1::render_table: required: " + l_element.required() + ".");
    		if( l_element.read_only() == false)
    			l_bAllReadOnly = false;

    		if( l_element.required() == true)
    			l_bRequired = true;
    		else
    			l_bAllFieldsRequired = false;

            if( l_element.type() == wds_element.FRM_TEXT_TYPE)
            {
                m_out.println( "<tr>");
                m_out.println( "    <td class=\"" + l_element.getStyle() + "\" "
                             + "colspan=\"2\""
                             + ">");
                    m_out.println( "        " + l_element.text());
                m_out.println( "    </td>");
                if( l_iCount == 0)
                    m_out.println( "<td rowspan=\"" + m_switch_col + "\">"
                                 + m_other_html.str()
                                 + "</td>");
                m_out.println( "</tr>\n");
                l_iCount++;
            }
            else if( l_element.type() == wds_element.FRM_SEPARATOR)
            {
                m_out.println( "<tr>");
                m_out.println( "    <td class=\"" + l_element.getStyle() + "\" "
                             + "colspan=\"2\""
                             + ">");
                    m_out.println( "<hr/>");
                m_out.println( "    </td>");
                if( l_iCount == 0)
                    m_out.println( "<td rowspan=\"" + m_switch_col + "\">"
                                 + m_other_html.str()
                                 + "</td>");
                m_out.println( "</tr>\n");
                l_iCount++;
            }
            else if(    (l_element.type() != wds_element.HIDDEN_TYPE)
                     && (l_element.type() != wds_element.TRANSPARENT_TYPE)
                     && (!l_element.isMadeHidden())
                   )
            {
                m_out.println( "<tr>");
                m_out.print(   "<td class=\"");
                m_out.print( "adjacent-");
                if( l_element.required() == true)
                    m_out.print( "required-");
                m_out.print( "form-label-cell\">");
            	if( l_element.required() == true)
                    m_out.print( m_required_symbol);
            	if( l_element.text().trim().length() > 0)
                    m_out.print( l_element.text() + ":");
            	else
                    m_out.print( "&nbsp;");
                m_out.println( "</td>"
                             + "<td class=\"no-wrap\" "
                             + (l_iCount >= m_switch_col ? " colspan=\"2\" " : "")
                             + ">");

			    m_out.print( "<table class=\"zero-size-table\" cellspacing=\"0\"><tr><td style=\"white-space: no-wrap\">");

                l_element.render();

                wds_element l_current_element = l_element;
                //===========================================================//
                // This section of code implements APPEND_FLAG in form.      //
                //===========================================================//
                while(    (i < m_list.size() - 1)                            //
                       && (((wds_element)m_list.get( i + 1)).isAppended()))  //
                {                                                            //
                    ++i;                                                     //
                    l_current_element = (wds_element)m_list.get( i);         //
                    m_out.println( "<span class=\"append-mid-text"           //
                                 + (l_current_element.required() ? "-required" : "") //
                                 + "\">"                                     //
                                 + l_current_element.text() + ":"            //
                                 + "</span>");                               //
                    l_current_element.render();                              //
                }                                                            //
                //===========================================================//
                // end section of code implements APPEND_FLAG in form.       //
                //===========================================================//

                if(    (l_element.getWidgetText().length() > 0)
                    && (l_current_element == l_element)
                    && (l_current_element.read_only() == false)
                  )
                {
                        m_out.println( "<span class=\"input-widget-text\">"
                                     + l_element.getWidgetText()
                                     + ( l_element.getHelpText().length() > 0
                                       ? " - "
                                       : "")
                                     + "</span>");
                }
                
                if(    (l_element.getPopupHelpText().length() > 0)
                    && (l_current_element == l_element)
                    && (l_current_element.read_only() == false)
                  )
                {
                        m_out.println( "<img src=\"images/help.gif\" border=\"0\" alt=\""
                                     + l_element.getPopupHelpText()
                                     + "\">");
                }
                
                if( l_current_element.getHelpText().length() > 0)
                    m_out.println( "<span class=\"input-help-text\">" + l_current_element.getHelpText() + "</span>");

                l_element = l_current_element;

			    m_out.print( "</td></tr></table>");
                
                m_out.println( "</td>");
                if( l_iCount == 0)
                    m_out.println( "<td align=\"center\" valign=\"center\" rowspan=\"" + m_switch_col + "\">"
                                 + m_other_html.str()
                                 + "</td>");
                m_out.println( "</tr>\n");
                l_iCount++;
            }
        }
        m_log.debug( "wds_form_2_cols_to_1::render_table: end of loop");

		//if( l_bAllReadOnly == false)
		//{
        //    m_out.println( "<tr><td colspan=\"2\" align=\"CENTER\">");
		//	if( l_bAllFieldsRequired == true)
        //        m_out.println( "<p class=\"required-form-label-cell\">" + m_required_symbol + " All fields are required</p></td></tr><tr><td align=\"CENTER\">");
		//	else if( l_bRequired == true)
        //        m_out.println( "<p class=\"required-form-label-cell\">" + m_required_symbol + " Marks required fields</p></td></tr><tr><td align=\"CENTER\">");
        //    m_out.println( "</td></tr>\n");
		//}
        m_out.println( "</table>\n");
        m_out.println( "</div>");
    }
    
    
    private  wds_stream  m_other_html = null;
    private  int         m_switch_col = 0;
}

