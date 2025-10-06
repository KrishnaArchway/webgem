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


public class wds_radio extends wds_element
{
    protected Vector      m_vect  = null;
    private   boolean     m_stack = true;

    private static final String m_scItemRadioSpace   = "&nbsp;";
    private static final String m_scNoStackSeperator = "&nbsp;&nbsp;&nbsp;";
    private static final String m_scStackSeperator   = "<br/>";

    public int type()
    { return wds_element.RADIO_TYPE; }

    public wds_radio( wds_form    a_form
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
             , a_required);

        m_vect   = a_hash;
    }

    public wds_radio( wds_form    a_form
                    , boolean     a_read_only
                    , String      a_text
                    , String      a_name
                    , String      a_val
                    , boolean     a_required
                    , Vector      a_hash
                    , boolean     a_stack
                    )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);

        m_vect   = a_hash;
        m_stack  = a_stack;
    }

    /**
     * This will give a read only value for a particular code for this control
     * It will look up the value in the vector used for the drop down
     */
    public String decodeValue( String a_code)
    {
        m_log.debug( "wds_sel_query::decodeValue( '" + a_code + "')");
        if(    (a_code == null)
            || (a_code.equals( "")))
            return wds_element.m_blankChangedValue;
            
        for( int i = 0; i < m_vect.size(); ++i)
            if( ((wds_ro_pair)m_vect.get( i)).first().equals( a_code))
                return ((wds_ro_pair)m_vect.get( i)).second();

        return m_dependentChangedValue;
    }
    
    public void client_js()
    throws wds_stream_exception
    { 
        if( read_only() == false)
        {
            String l_str = "l_str = CheckElemRadio( document."
				         + m_form.form_name()
				         + "."
				         + name()
				         + ", document.pst"
				         + m_form.form_name()
				         + "."
				         + name()
				         + ", "
				         + "\"" + text() + "\", "
                         + required()
				         + ", \"" + wds_form.f_null_option + "\""
                         + ");\n"
                         + "if( l_str.length > 0)\n"
                         + "{\n"
                         + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"
                         + "    g_bErrorInForm = true;\n"
                         + "}\n"
                         ;
            m_form.out().print( l_str);
        }
    }
    //{
    //    if( read_only() != true)
    //    {
    //        form().out().print( "document.pst" + form().form_name() + "." + name() + ".value = \"\";\n"); // Make sure that there is a blank string
    //        form().out().print( "for( i = 0; i < document." + form().form_name() + "." + name() + ".length; i++)\n");
    //        form().out().print( "    if( document." + form().form_name() + "." + name() + "[ i].checked)\n");
    //        form().out().print( "    {\n");
    //        form().out().print( "        document.pst" + form().form_name() + "." + name() + ".value = "); // Make sure that there is a blank string
    //                form().out().print( "document." + form().form_name() + "." + name() + "[ i].value;\n"); // Make sure that there is a blank string
    //        form().out().print( "        break;\n");
    //        form().out().print( "    }\n");
    //
    //        if( required() == true)
    //        {
    //            form().out().print( "if( document.pst" + form().form_name() + "." + name() + ".value.length == 0)\n");
    //            form().out().print( "{\n");
    //            form().out().print( "    g_ErrorString += ((g_ErrorCount++) + ') ') + '" + text() + " must have at least one selection\\n';\n");
    //            form().out().print( "    g_bErrorInForm = true;\n");
    //            form().out().print( "}\n");
    //        }
    //    }
    //}


    public void render()
    throws wds_stream_exception
    {
        int l_iCount = 0;
        if( read_only() == true)
        {
            if( val().length() > 0)
            {
                Enumeration l_enum_hash = m_vect.elements();
                while( l_enum_hash.hasMoreElements())
                {
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                    if( l_pair.first().equals( val()))
                        form().out().print( "<span class=\"read-only-value\">" + l_pair.second() + "</span>");
                }
        }   }
        else
        {
        	String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

            //=================================================================
            // Find out which item to check
            //=================================================================
            int l_iCheckLocation = (required() ? 0 : -1);
            m_log.debug( "wds_radio::render: l_iCheckLocation: " + l_iCheckLocation);
            l_iCount = 0;
            Enumeration l_enum_hash1 = m_vect.elements();
                while( l_enum_hash1.hasMoreElements())
                {
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash1.nextElement();
                    m_log.debug( "wds_radio::render: cmp[ " + l_iCount + "] " + l_pair.first() + " = " + val());
                    if( l_pair.first().equals( val()))
                    {
                        l_iCheckLocation = l_iCount;
                        m_log.debug( "wds_radio::render: l_iCheckLocation(2): " + l_iCheckLocation);
                        break;
                    }
                    l_iCount++;
                }
            m_log.debug( "wds_radio::render: l_iCheckLocation(3): " + l_iCheckLocation);

            Enumeration l_enum_hash2 = m_vect.elements();
            l_iCount = 0;
            if( m_stack == true)
            {
                m_log.debug( "wds_radio::render: m_stack is true");
                while( l_enum_hash2.hasMoreElements())
                {
                    m_log.debug( "wds_radio::render: l_enum_hash2[ " + l_iCount + "]");
                    if( l_iCount == 0)
                    {
                        form().out().println( "<div class=\"radio-box\">");
                        form().out().println( "<table cellspacing=\"0\">");
                    }
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash2.nextElement();

                    form().out().println( "<tr><td align=\"right\">");
                    form().out().print(       "<input " + l_class + " type=\"radio\" name=\"" + name() + "\" value=\"" + l_pair.first() + "\"");
                    if( l_iCount == l_iCheckLocation)
                    {
                        m_log.debug( "wds_radio::render: checking item");
                        form().out().print( " checked");
                    }
                    form().out().println( ">");
                    form().out().println( "</td><td>");
                    form().out().println( "<span class=\"radio-text\">");
                    form().out().println(     l_pair.second());
                    form().out().println( "</span>");
                    form().out().println( "</td></tr>");
                    l_iCount++;
                }
                if( l_iCount > 0)
                {
                    m_log.debug( "wds_radio::render: end table");
                    form().out().println( "</table>");
                    form().out().println( "</div>");
                }
            }
            else
            {
                m_log.debug( "wds_radio::render: m_stack is false");
                form().out().println( "<div class=\"radio-box\">");
                while( l_enum_hash2.hasMoreElements())
                {
                    m_log.debug( "wds_radio::render: (2)l_enum_hash2[ " + l_iCount + "]");
                    if( l_iCount > 0)
                        form().out().print( m_scNoStackSeperator);

                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash2.nextElement();

                    //form().out().print( m_scItemRadioSpace);
                    form().out().print( "<input " + l_class + " type=\"radio\" name=\"" + name() + "\" value=\"" + l_pair.first() + "\"");
                    if( l_iCount == l_iCheckLocation)
                    {
                        m_log.debug( "wds_radio::render: checking item (2)");
                        form().out().print( " checked");
                    }
                    form().out().print( ">");

                    form().out().print( "<span class=\"radio-text\">");
                    form().out().print( l_pair.second());
                    form().out().print( "</span>");

                    l_iCount++;
                }
                form().out().println( "</div>");
            }
        }
    }
}
