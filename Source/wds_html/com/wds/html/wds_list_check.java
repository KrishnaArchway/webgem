package com.wds.html;


import com.wds.utils.wds_stream_exception;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.*;
import java.util.*;
import com.wds.utils.*;


public class wds_list_check extends wds_element
{
    private Vector      m_hash;

    public int type()
    { return wds_element.QUERY_SET_TYPE; }

    public wds_list_check( wds_form    a_form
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

        setVal( "," + a_val + ",");
        m_hash          = a_hash;
    }

    public void client_js()
    throws wds_stream_exception
    {
        if( read_only() != true)
        {
	    	form().out().println( "    document.pst" + form().form_name() + "." + name() + ".value = \"\";");
            Enumeration l_enum_hash = m_hash.elements();
            form().out().println( "    l_iSelectionCount = 0;");
            while( l_enum_hash.hasMoreElements())
            {
                wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                String l_name = name() + "_" + l_pair.first();
	    	    //form().out().println( "    alert('" + form().form_name() + "." + name() + ": ' + document."
                //                    + form().form_name()
                //                    + "."
                //                    + l_name
                //                    + ".checked);");
    		    form().out().println( "    if( document."
                                    + form().form_name()
                                    + "."
                                    + l_name
                                    + ".checked)");
	    	    form().out().println( "    {");
	    	    form().out().println( "        if( document.pst" + form().form_name() + "." + name() + ".value.length > 0)");
	    	    form().out().println( "            document.pst" + form().form_name() + "." + name() + ".value += \",\";");
	    	    form().out().println( "        document.pst" + form().form_name() + "." + name() + ".value += \"" + l_pair.first() + "\";");
                form().out().println( "        l_iSelectionCount++;");
	    	    form().out().println( "    }");
	    	    //form().out().println( "    alert('pst" + form().form_name() + "." + name() + ": ' + document.pst"
                //                    + form().form_name()
                //                    + "."
                //                    + name()
                //                    + ".value);");
            }

            if( required() == true)
            {
                form().out().print( "    if( l_iSelectionCount == 0)\n");
                form().out().print( "    {\n");
                form().out().print( "        g_ErrorString += ((g_ErrorCount++) + ') ') + '" + text() + " must have at least one selection\\n';\n");
                form().out().print( "        g_bErrorInForm = true;\n");
                form().out().print( "    }\n");
            }
        }
    }

    public void render()
    throws wds_stream_exception
    {
        int l_iCount = 0;
        if( read_only() == true)
        {
            if( val().length() > 0)
            {
                Enumeration l_enum_hash = m_hash.elements();
                while( l_enum_hash.hasMoreElements())
                {
			        form().out().println( "<table border=\"0\">\n");
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                    {
                        String l_str = "," + l_pair.first() + ",";

                        form().out().println( "<tr><td>");
                        form().out().println( l_pair.second());
                        form().out().println( "</td><td>");
                        if( val().indexOf( l_str) != -1)
			                form().out().print( "<b>X</b>");
                        else
			                form().out().print( "&nbsp;");
                        form().out().println( "</td></tr>\n");
                    }
			        form().out().println( "</table>\n");
                }
        }   }
        else
        {
        	String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

		    form().out().println( "<table border=\"0\">\n");
            Enumeration l_enum_hash = m_hash.elements();
            while( l_enum_hash.hasMoreElements())
            {
                wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                {
                    String l_str = "," + l_pair.first() + ",";

                    form().out().println( "<tr><td>");
                    form().out().println( l_pair.second());
                    form().out().println( "</td><td>");
		            form().out().print( "&nbsp;&nbsp;<input " + l_class + " type=\"CHECKBOX\" name=\"" + name() + "_" + l_pair.first() + "\" VALUE=\"N\"");
                    if( val().indexOf( l_str) != -1)
		                form().out().print( " checked");
		            form().out().print( ">");
                    form().out().println( "</td></tr>\n");
                }
            }
		    form().out().println( "</table>\n");
        }
    }
}
