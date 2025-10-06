package com.wds.html;


import org.apache.log4j.Logger;
import com.wds.utils.*;
import org.apache.log4j.Logger;


//=============================================================================
// ** IMPORTANT **
//
// NOTE: This form is NOT GENERIC.  It is designed to be used with the file
// action_custom_asn_bulk_sku_upd.jsp.
//
// DO NOT USE THIS FORM FROM ANY OTHER JSP FILE>
//=============================================================================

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
public class wds_email_form extends wds_form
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
    public wds_email_form ( wds_stream  a_out
                          , String      a_form_name
                          , String      a_action
                          , String      a_copy_form
                          , String      a_text)
    {
        super( a_out, a_form_name, a_action);
        m_text      = a_text;
        m_copy_form = a_copy_form;
    }

    public void render()
    throws wds_stream_exception
    {
    	form_header();

        m_out.println( "<table cellspacing=\"0\"><tr><td class=\"email-table-cell\">");
        
            m_out.println( "<div class=\"email-table-cell-info\">");
            m_out.println( m_text);
            m_out.println( "</div>");
            
            //=================================================================
            // Now, we only want the button to appear on every form but the
            // first.
            //=================================================================
            if( !this.form_name().equals( m_copy_form))
            {
                m_out.println( "<input "
                             + "class=\"form-button\" "
                             + "type=\"button\" "
                             + "name=\"" + this.form_name() + "_button\" "
                             + "value=\"Same as Receiving\" "
                             + "onClick=\"copyEmailAddresses( document.email_form_0, document." + this.form_name() + ");\" "
                             + ">");
            }
        
        m_out.println( "</td><td>");

            m_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 70;\"><tr><td>");
            m_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 70;\">");
            m_out.println( "<span class=\"form-matrix\">");
            m_out.println( "<table cellspacing=\"0\">");

            if( (m_list.size() % 3) != 0)
                throw new wds_stream_exception( "wds_email_form::render: Expected triplets of email addresses.");

            // 
            for( int i = 0; i < m_list.size(); i += 3)
            {
                wds_element l_type_dd = (wds_element)m_list.get( i + 0);
                wds_element l_email   = (wds_element)m_list.get( i + 1);

                m_out.println( "<tr>");
                    m_out.println( "<td>");
                        l_type_dd.render();
                    m_out.println( "</td>");
                    m_out.println( "<td>");
                        l_email.render();
                    m_out.println( "</td>");
                m_out.println( "</tr>");
            }

            m_out.println( "</table>");
            m_out.println( "</span>");
            m_out.println( "</div>");
            m_out.println( "</td></tr></table>");

        m_out.println( "</td></tr></table>");

    	form_footer();
    }

    private String m_text           = "";
    private String m_copy_form      = "";
}
