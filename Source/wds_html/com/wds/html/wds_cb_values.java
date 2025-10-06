package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Vector;

import com.wds.utils.wds_ro_pair;
import com.wds.utils.wds_stream;
import com.wds.utils.wds_sstream;
import com.wds.utils.wds_stream_exception;
import com.wds.utils.wds_utils;

public class wds_cb_values extends wds_element
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================

    //=========================================================================
    // Accessors
    //=========================================================================
    public int type()
    { return wds_element.CB_VALUES; }

    public String get_null ()
    {
        return wds_form.f_null_text;
    }
    
    //=========================================================================
    // Constructors
    //=========================================================================
    public wds_cb_values( wds_form    a_form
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

        m_vect          = a_hash;
        if( a_val.length() > 0)
            hash_val();
        //m_helpText = "Select All That Apply";
    }
    
    protected String cb_getMoreAttrib()
    {
        return "";
    }    
    
    public void hash_val()
    {
        Vector l_vec = wds_utils.split( val(), f_delim);
        for( int i = 0; i < l_vec.size(); ++i)
        {
            m_log.debug( "wds_cb_values::hash_val: hash( " + i + "): " + (String)l_vec.get( i));
            m_hash.put( (String)l_vec.get( i), "" + i);
        }
    }

    //=========================================================================
    // public void client_js()
    //=========================================================================
    public void client_js()
    throws wds_stream_exception
    {
        if(    (val().length() > 0)
            && (m_hash.size() == 0))
            hash_val();
            
        if( read_only() != true)
        {
            Enumeration l_enum_hash = m_vect.elements();
            int l_iCount = 0;
            form().out().println( "    " + pstElemNameVal() + " = '';");
            form().out().println( "    var l_ary_" + name() + " = new Array ();");
            form().out().println( "    var l_cnt_" + name() + " = 0;");
            while( l_enum_hash.hasMoreElements())
            {
                wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                String l_name  = (String)l_pair.first();
                String l_value = (String)l_pair.second();
                String v       = "document." + form().form_name() + ".cb_" + name() + "_" + l_iCount;

                form().out().println( "    if( " + v + ".checked)");
                form().out().println( "        l_ary_" + name() + ".push('" + l_name + "');");
                l_iCount++;
            }
            if( required() == true)
            {
                form().out().print( "    if( l_ary_" + name() + ".length == 0)\n"
                                  + "    {\n"
                                  + "        g_ErrorString += ('' + g_ErrorCount++)  +  ') " + text() + " must have at least one item checked\\n';\n"
                                  + "        g_bErrorInForm = true;\n"
                                  + "    }\n"
                                  );
            }
            form().out().println( "        " + pstElemNameVal() + " = l_ary_" + name() + ".join('|');");
        }
    }

    //=========================================================================
    // public void render()
    //=========================================================================
    public void render()
    throws wds_stream_exception
    {
        if(    (val().length() > 0)
            && (m_hash.size() == 0))
            hash_val();
            
        m_log.debug( "wds_cb_values::render enter");
        int l_iCount = 0;
        if( read_only() == true)
        {
            m_log.debug( "wds_cb_values::render (1)");
            if( val().length() > 0)
            {
                m_log.debug( "wds_cb_values::render (2)");
                Enumeration l_enum_hash = m_vect.elements();
                while( l_enum_hash.hasMoreElements())
                {
                    m_log.debug( "wds_cb_values::render (3)");
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();

                    if( m_hash.containsKey( l_pair.first()))
                    {
                        m_log.debug( "wds_cb_values::render (4)");
                        if( l_iCount > 0)
                            form().out().print( "<br/>");
                        form().out().print( "<span class=\"read-only-value\">" + l_pair.second() + "</span>");
                        l_iCount++;
                    }
                }
            }
        }
        else
        {
            m_log.debug( "wds_cb_values::render (5)");
            Enumeration l_enum_hash2 = m_vect.elements();
    	    
    	    form().out().println( "<!-- begin ctl -->");
            if( m_bLimitSize)
            {
    	        form().out().println( "<table class=\"all-that-apply-table\" "
                                    + (m_vect.size() > 8 ? " style=\"height=" + f_MaxHeight + ";\" " : "")
                                    + ">"
                                    + "<tr><td>\n");
    	        form().out().println( "<div class=\"all-that-apply-box\" "
                                    + (m_vect.size() > 8 ? " style=\"height=" + f_MaxHeight + ";\" " : "")
                                    + ">");
            }
            else
                form().out().println( "<table cellspacing=\"0\"><tr><td>\n");
            
            form().out().println( "<table cellspacing=\"0\" class=\"zero-size-no-wrap\" border=\"0\"><tr><td>\n");
            while( l_enum_hash2.hasMoreElements())
            {
                m_log.debug( "wds_cb_values::render (6)");
                wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash2.nextElement();
                String l_name  = (String)l_pair.first();
                String l_value = (String)l_pair.second();
                m_log.debug( "wds_cb_values::render (7) name: " + l_name + " value: " + l_value);

                if( l_iCount > 0)
                    form().out().println( "</td></tr><tr><td>\n");

                String l_class = "";
            	if( required() != false)
            	    l_class = "class=\"required-input\"";

                m_log.debug( "wds_cb_values::render (8)");
                form().out().println( "<span class=\"all-that-apply-choice\">");
    			form().out().println( "<input "
    			                    + "type=\"hidden\" "
    			                    + "name=\"" + name() + "_" + (l_iCount) + "\" "
                                    + "value=\"" + l_value + "\" "
                                    + "/>"
                                    );				
//Starts - Shrinivas for USERID Setup
				form().out().println( "<input "
    			                    + "type=\"hidden\" "
    			                    + "name=\"cb_" + name() + "_id_" + (l_iCount) + "\" "
                                    + "value=\"" + l_name + "\" "
                                    + "/>"
                                    );
//Ends - Shrinivas for USERID Setup
    			form().out().print( "<input "
    			                  + l_class
    			                  + " type=\"checkbox\" "
    			                  + "name=\"cb_" + name() + "_" + (l_iCount) + "\" "
                                  + "value=\"" + (m_hash.containsKey( l_name) ? "Y" : "N") + "\" "
                                  +  getMoreAttrib()   //Added by Shrinivas for USERID setup
                                  );
                if( m_hash.containsKey( l_name))
    		        form().out().print( " checked");
                if( cb_getMoreAttrib().length() > 0)
                    form().out().print( " " + cb_getMoreAttrib() + " ");
                form().out().print( "/>");

                form().out().println( "<span class=\"all-that-apply-text\">"
                                    + l_value
                                    + "</span>"
                                    + "</span>");
                m_log.debug( "wds_cb_values::render (9)");
                l_iCount++;
            }
            form().out().println( "</td></tr></table>\n");
    	    
            if( m_bLimitSize)
    	        form().out().println( "</div>");

            if( m_bAddSelections)
            {
            form().out().println( "</td></tr><tr><td align=\"center\">");

                Enumeration l_enum_hash = m_vect.elements();
                wds_stream l_oss_set = new wds_sstream ();
                wds_stream l_oss_clr = new wds_sstream ();
                l_iCount = 0;
                while( l_enum_hash.hasMoreElements())
                {
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                    String v = "document." + form().form_name() + ".cb_" + name() + "_" + l_iCount;
                    l_oss_set.println( "    " + v + ".checked = true;");
                    l_oss_clr.println( "    " + v + ".checked = false;");
                    l_iCount++;
                }
                
                form().out().println( "<script language=\"JavaScript\">");
                form().out().println( "function select" + name() + "All()");
                form().out().println( "{");
                form().out().println( l_oss_set.str());
                form().out().println( "}");
                form().out().println( "function clear" + name() + "All()");
                form().out().println( "{");
                form().out().println( l_oss_clr.str());
                form().out().println( "}");
                form().out().println( "</script>");

                form().out().println( "<div class=\"widget-link\">");
                form().out().println( "<a "
                                    + "href=\"\" "
                                    + "onClick=\"select" + name() + "All(); return false;\" "
                                    + ">"
                                    + "Select All"
                                    + "</a>"
                                    );
                form().out().println( "&nbsp;&nbsp;");
                form().out().println( "<a "
                                    + "class=\"widget-link\" "
                                    + "href=\"\" "
                                    + "onClick=\"clear" + name() + "All(); return false;\" "
                                    + ">"
                                    + "Clear All"
                                    + "</a>"
                                    );
                form().out().println( "</div>");
            }
            
    	    form().out().println( "</td></tr></table>");
    	    form().out().println( "<!-- end ctl -->");
        }
        m_log.debug( "wds_cb_values::render END");
    }


    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private final String f_delim         = "|";

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    protected Vector       m_vect                    = null;
    protected Hashtable    m_hash                    = new Hashtable ();
    protected boolean      m_bAddSelections          = false;
    protected boolean      m_bLimitSize              = true;

    private   final int    f_MaxHeight               = 125;
}
