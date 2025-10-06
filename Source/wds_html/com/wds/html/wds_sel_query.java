package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.wds_stream;
import java.io.*;
import java.util.*;
import com.wds.utils.*;

import com.wds.utils.wds_stream_exception;

public class wds_sel_query extends wds_element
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
    { return wds_element.SELECTION_TYPE; }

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

        return (    (a_code == null)
                 || (a_code.equals( ""))
                 || (a_code.equals( wds_form.f_null_option))
               )
               ? m_blankChangedValue
               : m_dependentChangedValue;
    }
    
    //=========================================================================
    // Constructors
    //=========================================================================
    public wds_sel_query( wds_form    a_form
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
        m_multiple_size = 0;
        m_all           = false;

        try
        {
            m_bRequiredEmptySelection = properties().require_empty_selection();
        }
        catch( wds_properties_exception e)
        { }
    }

    public wds_sel_query( wds_form    a_form
                        , boolean     a_read_only
                        , String      a_text
                        , String      a_name
                        , String      a_val
                        , boolean     a_required
                        , Vector      a_hash
                        , int         a_multiple_size
                        , boolean     a_all
                        )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);

        m_vect          = a_hash;
        m_multiple_size = a_multiple_size;
        m_all           = a_all;
    }
    
    protected boolean forceROSet()
    {
        m_log.debug( "wds_sel_query::forceROSet: (" + name() + ") enter");
        //return false;
        //debug( "wds_sel_query::forceROSet: continuing..");
        boolean l_b = (    (m_vect.size() == 1)
                        && (required() == true)
                      );

        // if(    (l_b)                 // So far we are going to make it read only
        //     && (val().length() > 0)  // But what if the current updating value is not in the list?
        //                              // (It probably wont becuase the dependency has changed.)
        //     && (!val().equals( ((wds_ro_pair)m_vect.get( 0)).first()))) // If this (line) is true then that means the currently
        //     return false;                                  // stored value is invalid.  So we want to present the
        //                                                    // list.
        m_log.debug( "wds_sel_query::forceROSet: l_b: " + l_b);
        return l_b;
    }

    //=========================================================================
    // public void client_js()
    //=========================================================================
    public void client_js()
    throws wds_stream_exception
    {

        m_log.debug( "wds_sel_query::client_js: (" + name() + ") enter");
 
		//Added by Shrinivas
		String m_text_hidden="";
        if(text().equals("") || text()==null)
        	m_text_hidden = getM_text_hidden();
        else
        	m_text_hidden = text();
        //Ended by Shrinivas
		if((!forceROSet())&&(read_only() == false))
		{            
			String l_str = "l_str = " 
							+ ( m_multiple_size == 0? "CheckElemSelection":"CheckElemMultipleSelection")
							+ "( "                         
							+ elemName()                         
							+ ", "                         
							+ pstElemName()                      
							+ ", '"                         
							+ m_text_hidden                         
							+ "', "                         
							+ (required() == true ? "true" : "false")                         
							+ ", '"                         
							+ wds_form.f_null_option                         
							+ "');\n"                         
							+ "if( l_str.length > 0)\n"                         
							+ "{\n"                         
							+ "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"                         
							+ "    g_bErrorInForm = true;\n"                         
							+ "}\n";            
			m_form.out().print( l_str);
		 }
    }

    //=========================================================================
    // public void post_form()
    //=========================================================================
    public void post_form()
    throws wds_stream_exception
    {
        if(    (read_only() == false)
            && (forceROSet()))
        {
            // It doesn't matter if there was a value 
            Enumeration l_enum_hash = m_vect.elements();
            wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
            setVal( l_pair.first());
        }
        super.post_form();
    }

    //=========================================================================
    // public void render()
    //=========================================================================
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
                    m_log.debug( "wds_sel_query::render: read_only: cmp " + l_pair.first() + " and " + val());
                    if( l_pair.first().equals( val()))
                        form().out().print( "<span class=\"read-only-value\">" + l_pair.second() + "</span>");
                }
        }   }
        else if( forceROSet())
        {
            // We know read_only() is false
            Enumeration l_enum_hash = m_vect.elements();
            wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
            form().out().print( "<span class=\"read-only-value\">" + l_pair.second() + "</span>");
        }
        else
        {
        	String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

            form().out().print( "<select " + l_class + " name=\"" + name() + "\"");
            if( m_multiple_size > 0)
                form().out().print( " multiple=\"multiple\" size=\"" + m_multiple_size + "\" ");
            if( getMoreAttrib().length() > 0)
                form().out().print( " " + getMoreAttrib() + " ");
            form().out().print( ">\n");
            boolean l_bValSelected = false;
            if(    (    (required() == false)
                     && (m_multiple_size == 0))
                || (    (m_bRequiredEmptySelection == true)
                     && (m_multiple_size == 0)))
            {
                form().out().print( "<option " + l_class + " value=\"" + m_null_option + "\"");
                if(    (val().length() > 0)
                    && (val().equals( m_null_option))
                    && (!m_bChooseFirst)
                  )
                {
                    form().out().print( " selected");
                    l_bValSelected = true;
                }
                form().out().print( ">" + m_null_text + "</option>\n");
            }
            if( m_all == true)
            {
                form().out().print( "<option " + l_class + " value=\"" + f_all_option + "\"");
                if(    (val().length() > 0)
                    && (val().equals( f_all_option)))
                {
                    form().out().print( " selected");
                    l_bValSelected = true;
                }
                form().out().print( ">" + f_all_text + "</option>\n");
            }
            Enumeration l_enum_hash2 = m_vect.elements();
            String l_cmp_val = "|" + val() + "|";
            int l_iNumOptions = 0;
            while( l_enum_hash2.hasMoreElements())
            {
                wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash2.nextElement();
                String l_name  = (String)l_pair.first();
                String l_value = (String)l_pair.second();

                form().out().print( "<option " + l_class);
                //if(    (val().length() > 0)
                //    && (l_name.equals( val())))
                if(    (    (val().length() == 0)
                         || (val().equals( wds_form.f_null_option)))
                    && (l_iNumOptions == 0)
                    && (m_bChooseFirst)
                    && (!l_bValSelected))
                    form().out().print( " selected");
                else if(    (    (m_multiple_size == 0)
                         && (val().length() > 0)
                         && (l_name.equals( val())))
                    || (    (m_multiple_size != 0)
                         && (val().length() > 0)
                         && (l_cmp_val.indexOf( "|" + l_name + "|") != -1)))
                    form().out().print( " selected");
                form().out().print( " value=\"" + l_name + "\">" + l_value + "</option>\n");
                l_iNumOptions++;
            }
            form().out().print( "</select>\n");
        }
    }

    public void set_null( String a_code, String a_text)
    {
        m_null_option = a_code;
        m_null_text   = a_text;
    }
    
    public String get_null ()
    {
        return m_null_text;
    }
//Added by Shrinivas while New Item Setup
	public void setM_text_hidden ( String m_text_hidden )
	{
		this.m_text_hidden = m_text_hidden;
	}

	
	/**
	 * @return Returns the m_text_hidden.
	 */
	public String getM_text_hidden ()
	{
		return m_text_hidden;
	}
//Ended by Shrinivas

    public void set_all( String a_code, String a_text)
    {
        f_all_option = a_code;
        f_all_text   = a_text;
    }

    public void ChooseFirst()
    { m_bChooseFirst = true; }

    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private   int          m_multiple_size;
    private   boolean      m_all;
//Added by Shrinivas while New Item Setup
	private   String			   m_text_hidden="";
//Ended by Shrinivas
    private   String               f_all_option    = "*All";
    private   String               f_all_text      = "ALL";
    private   String               m_null_option   = wds_form.f_null_option;
    private   String               m_null_text     = wds_form.f_null_text;

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    protected Vector       m_vect                    = null;;
    protected boolean      m_bRequiredEmptySelection = true;
    private   boolean      m_bChooseFirst            = false;
}
