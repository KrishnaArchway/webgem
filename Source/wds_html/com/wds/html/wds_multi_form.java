package com.wds.html;


import com.wds.utils.*;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;

import java.io.*;
import java.util.*;
import javax.servlet.http.HttpServletRequest;

/**
 * This class encapsulates all of the information needed to fully
 * generate an <b>HTML form</b>.  Primarily, it has a Vector of form
 * elements that are know to derrive from wds_element.  That way we
 * can polymorphically create the forms by allowing each element to
 * specify what Java Script and <b>HTML &lt;INPUT&gt;</b> elements make
 * up the form element.
 */
public class wds_multi_form extends wds_logging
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
    public wds_multi_form ( wds_stream   a_out
                          , String       a_form_name
                          , String       a_action)
    {
        
        super( "com.wds.html.wds_multi_form");
        m_out = a_out;
        m_main_form = new wds_form (m_out, a_form_name, a_action);
    }
    
    public wds_form push_form( String a_form_name)
    {
        if( m_top_form != null)
            m_last_offset += m_top_form.num_displyed();
        m_offset_hash.add( a_form_name, "" + m_last_offset);
        m_forms.add( m_top_form = new wds_form (m_out, a_form_name, ""));
        m_top_form.setSubmitButtonText( "");
        m_top_form.setMultiform();
        return m_top_form;
    }
    
    public wds_form push_form( wds_form a_form)
    {
        if( m_top_form != null)
            m_last_offset += m_top_form.num_displyed();
        m_offset_hash.add( a_form.form_name(), "" + m_last_offset);
        m_forms.add( m_top_form = a_form);
        m_top_form.setSubmitButtonText( "");
        m_top_form.setMultiform();
        return m_top_form;
    }
    
    public wds_element add( wds_element a_elem)
    {
        // Add the element to the top form.
        m_top_form.add( a_elem);
        // Make a hidden copy in the main form...
        if( a_elem.type() == wds_element.FILE_TYPE)
        {
            wds_file l_file = (wds_file)a_elem;
            m_main_form.add( new wds_file( m_main_form
                                         , a_elem.read_only()
                                         , a_elem.text()
                                         , a_elem.name()
                                         , a_elem.val()
                                         , a_elem.required()
                                         , l_file.size()));
        }
        else if( !a_elem.isSeparator())
            m_main_form.add( new wds_hidden( m_main_form, a_elem.name(), ""));
        // Return the same element passed in
        return a_elem;
    }
    
    public void render_all()
    throws wds_stream_exception
    { m_top_form.render_all(); }
    
    public void load_grid_values( wds_query a_query)
    throws wds_form_exception
    { m_top_form.load_grid_values( a_query); }
        
    public void render_all( wds_query l_load_query, int l_NumPerRow)
    throws wds_stream_exception
    { m_top_form.render_all( l_load_query, l_NumPerRow); }
    
    public void render_all( wds_query l_load_query, int l_NumPerRow, boolean l_bForceVertical)
    throws wds_stream_exception
    { m_top_form.render_all( l_load_query, l_NumPerRow, l_bForceVertical); }
    
    public void render_all( wds_query l_load_query, int l_NumPerRow, boolean l_bForceVertical, boolean l_bForceHorizontal)
    throws wds_stream_exception
    { m_top_form.render_all( l_load_query, l_NumPerRow, l_bForceVertical, l_bForceHorizontal); }
    
    public void load_request( HttpServletRequest  a_request)
    { m_top_form.load_request( a_request); }
    
    public void setExtraJS()
    throws wds_stream_exception
    {
        wds_stream l_extra_js = new wds_sstream ();
        for( int i = 0; i < m_forms.size(); ++i)
        {
            wds_form l_frm = (wds_form)m_forms.get( i);
            l_extra_js.println( "    if( process" + l_frm.form_name() + "( document." + l_frm.form_name() + ", p_force) == false) return false;");
        }
    
        for( int i = 0; i < m_forms.size(); ++i)
        {
            wds_form l_frm = (wds_form)m_forms.get( i);
            l_extra_js.println( "    dalert( 'document.pst" + l_frm.form_name() + ": ' + document.pst" + l_frm.form_name() + ");");
            l_extra_js.println( "    dalert( 'document.pst" + m_main_form.form_name() + ": ' + document.pst" + m_main_form.form_name() + ");");
            l_extra_js.println( "    dalert( 'Calling copyHiddenElements( document.pst" + l_frm.form_name() 
                                                                     + ", document.pst" + m_main_form.form_name() 
                                                                     + ", " + m_offset_hash.get( l_frm.form_name())
                                                                     + ")');");
            l_extra_js.println( "    copyHiddenElements( document.pst" + l_frm.form_name() 
                                                    + ", document.pst" + m_main_form.form_name() 
                                                    + ", " + m_offset_hash.get( l_frm.form_name())
                                                    + ");");
        }
        
        m_main_form.m_extra_js = l_extra_js.str();
    }

    public void render_main()
    throws wds_stream_exception
    {
        setExtraJS();
        m_main_form.render_all();
    }
    
    public void render_main( wds_query l_load_query, int l_NumPerRow)
    throws wds_stream_exception
    {
        setExtraJS();
        m_main_form.render_all( l_load_query, l_NumPerRow);
    }
    
    public wds_form  main_form()
    { return m_main_form; }
    
    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private wds_form     m_main_form   = null;
    private wds_form     m_top_form    = null;
    private wds_stream   m_out         = null;
    private Vector       m_forms       = new Vector();
    private wds_hash     m_offset_hash = new wds_hash ();
    private int          m_last_offset = 0;
    //private Map< String, int> m_offset_hash = new TreeMap();
}

