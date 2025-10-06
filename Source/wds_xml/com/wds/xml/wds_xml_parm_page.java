package com.wds.xml;


import org.apache.log4j.Logger;
import com.wds.html.*;
import com.wds.utils.*;

import java.io.FileOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.Writer;
import java.io.File;
import java.io.FileNotFoundException;
import java.sql.SQLException;
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.List;
import java.util.Vector;
import java.util.TreeMap;
import java.util.Iterator;

import javax.servlet.jsp.JspWriter;
import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;

import org.xml.sax.SAXException;

import org.apache.commons.fileupload.DiskFileUpload;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.FileUpload;
import org.apache.commons.fileupload.FileUploadException;

public class wds_xml_parm_page 
extends wds_xml_page
{
    public wds_xml_parm_page( javax.servlet.http.HttpSession          a_session
                            , javax.servlet.http.HttpServletRequest   a_request
                            , wds_stream                              a_out
                            , String                                  a_title)
    throws wds_stream_exception
    , ParserConfigurationException
    , SAXException
    , IOException
    , wds_xml_session_parm_exception
    , wds_xml_session_exception
    , wds_xml_exception
    , wds_pairs_exception
    , wds_properties_exception
    , SQLException
    {
        super( a_session
             , a_request
             , a_out
             , a_title);
        if( parameterExists( "I"))
            m_enc_parms = new wds_hash (getParameterString( "I"));
    }

    public boolean parameterExists( String a_parm)
    {
        if( m_enc_parms != null)
            return m_enc_parms.exists( a_parm);
        
        return super.parameterExists( a_parm);
    }

    public String getParameterString( String a_parm)
    throws wds_xml_session_parm_exception
    {
        if( m_enc_parms != null)
            return m_enc_parms.get( a_parm);
        
        return super.getParameterString( a_parm);
    }

    public int getParameterInt( String a_parm)
    throws wds_xml_session_parm_exception
    {
        if( m_enc_parms != null)
            return Integer.parseInt( m_enc_parms.get( a_parm));
        
        return super.getParameterInt( a_parm);
    }
    
    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        if( m_enc_parms == null)
        {
            a_out.println( "<h4>wds_xml_parm_page using request object</h4>");
        }
        else
        {
            a_out.println( "<h4>wds_xml_parm_page using hash</h4>");
            m_enc_parms.dump( a_out);
        }
        super.dump( a_out);
    }

    public void addCustomPageBreadCrumbs( wds_stream l_out, String a_bc_code)
    throws ParserConfigurationException
    , wds_stream_exception
    , IOException
    , wds_xml_exception
    { 
        addCustomPageBreadCrumbs( l_out
                                , a_bc_code
                                , "User Security Page"
                                , "action_custom_bp_user_sec.jsp"
                                  + "?I=" + m_request.getParameter( "I")
                                  + "&PRES_ID=" + m_request.getParameter( "PRES_ID")
                                  + "&AID=" + m_request.getParameter( "AID")
                                );
    }
    
    public void addCustomPageBreadCrumbs( wds_stream l_out
                                        , String      a_bc_code
                                        , String      a_title
                                        , String      a_page
                                        )
    throws ParserConfigurationException
    , wds_stream_exception
    , IOException
    , wds_xml_exception
    { 
        if( !parameterExists( "self"))
        {
            if( m_request.getParameter( "BCSI") != null)
                session().popAdjustList( Integer.parseInt( m_request.getParameter( "BCSI")) - 1);
            session().generate_bc_html( l_out);
            session().addBreadcrumb( a_bc_code + m_request.getParameter( "AID")
                                          , a_title
                                          , a_page
                                          );
            writeSession();
        }
        else
        {
            session().popAdjustList();
            session().generate_bc_html( l_out);
        }
    }

    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArrayTrimmed( String a_key)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\") enter");
        return getParameterArray( a_key, "", "", true);
    }
    
    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\") enter");
        return getParameterArray( a_key, "", "", false);
    }
    
    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key, String l_null_def)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\", \"" + l_null_def + "\") enter");
        return getParameterArray( a_key, l_null_def, "", false);
    }
    
    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key, String l_null_def, String l_null_rep)
    throws wds_xml_session_parm_exception
    {
        return getParameterArray( a_key, l_null_def, l_null_rep, false);
    }
    
    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key, String l_null_def, String l_null_rep, boolean a_bTrimmed)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\", \"" + l_null_def + "\", \"" + l_null_rep + "\") enter");
        String      l_key = a_key.toUpperCase();
        Vector      l_vect = new Vector ();
        
        // First, we need to sort the keyed values...
        TreeMap     l_TreeMap = new TreeMap ();
        Enumeration l_enum    = m_request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name = (String)l_enum.nextElement();
            if(    (l_arg_name.length() > l_key.length())
                && (l_arg_name.substring( 0, l_key.length()).equals( l_key))
              )
            {
                String l_str_arg_int = l_arg_name.substring( l_key.length(), l_arg_name.length());
                // This is necessary so the text will sort correctly when added
                // to the TreeMap container.
                l_str_arg_int = leadingZerosStr( l_str_arg_int, 6);
                String l_parm = a_bTrimmed == true
                              ? getParameterString( l_arg_name).trim()
                              : getParameterString( l_arg_name)
                              ;
                l_TreeMap.put( (Object)l_str_arg_int, (Object)l_parm);
            }
        }        
        
        Iterator l_i = l_TreeMap.keySet().iterator();
        int l_iCount = 0;
        while( l_i.hasNext())
        {
            String l_idx = (String)l_i.next();
            String l_arg_val = (String)l_TreeMap.get( l_idx);
            if( l_arg_val.equals( l_null_def)) // This is intentionally a 'Do Nothing' for
                l_arg_val = l_null_rep;        //   the l_arg_val if it is a blank string.
            m_log.debug( "wds_xml_vect_page::getParameterArray: val[ " + (l_iCount++) + "]: " + l_idx + " => " + l_arg_val);
            l_vect.add( (Object)l_arg_val);
        }
        
        return l_vect;
    }
    
    //=========================================================================
    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    //=========================================================================
    private              wds_hash   m_enc_parms  = null;
    private              String     m_I          = "";
}
