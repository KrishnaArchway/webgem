package com.wds.mde_aol;


import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;

import org.apache.log4j.Logger;
import com.wds.utils.*;
import org.apache.log4j.Logger;

// Servlet Stuff
import javax.servlet.http.HttpServletRequest;
// Other Stuff
import javax.xml.parsers.ParserConfigurationException;
import java.sql.SQLException;
import org.apache.regexp.RE;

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
public class wds_form_aol_skus_criteria extends wds_form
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
    public wds_form_aol_skus_criteria
    ( wds_stream         a_out
    , String             a_form_name
    , String             a_action
    , wds_xml_parm_page  a_page
    , wds_oracle_sp      a_base_connection
    , HttpServletRequest a_request
    , Writer             a_Writer
    , wds_multi_form     a_multi_form
    , String             a_next_page)
    {
        super( a_out, a_form_name, a_action);
        m_page            = a_page;
        m_base_connection = a_base_connection;
        m_request         = a_request;
        m_Writer          = a_Writer;
        m_multi_form      = a_multi_form;
        m_next_page       = a_next_page;
    }
    
    public void create()
    throws wds_stream_exception
    , wds_xml_exception
    , wds_matrix_exception
    , wds_xml_session_parm_exception
    , ParserConfigurationException
    , wds_oracle_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    , IOException
    , SQLException
    {
        if( m_page.isDebug()) m_out.print( "<h3>CP1</h3>");
        
        if(    (m_page.parameterExists( g_criteria_set))
            && (m_page.getParameterString( wds_form.f_button_field).equals( "add_skus"))
          )
        {
            RE l_re = new RE( "([ \n\r\t,]+)");
            String[] l_skus = l_re.split( m_page.getParameterString( "SKUS").toUpperCase());
        
            if( m_page.isDebug())
                for( int l_idx = 0; l_idx < l_skus.length; ++l_idx)
                    m_out.println( "<h3>Found Token: " + l_skus[ l_idx] + "</h3>");
            
            if( m_page.isDebug()) m_out.println( "<h3>Check SKUs Cache: " + m_cache_prefix + g_cached_skus + "</h3>");
            if( m_page.session().cachedQueryExists( m_cache_prefix + g_cached_skus))
            {
                if( m_page.isDebug()) m_out.println( "<h4>skus from cached query</h4>");
                m_curr_skus_doc = m_page.session().getCachedQuery( m_cache_prefix + g_cached_skus);
                m_curr_skus = m_curr_skus_doc.get_wds_query();
                m_page.session().removeCachedQuery( m_cache_prefix + g_cached_skus);
                m_curr_skus.addUniqueStrings( l_skus);
            }
            else
            {
                if( m_page.isDebug()) m_out.println( "<h4>skus being created</h4>");
                m_curr_skus = new wds_query (l_skus);
            }
            m_curr_skus_doc = new wds_xml_query (m_curr_skus);
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Display skus XML</h4>");
                m_curr_skus_doc.htmlXmlOut( m_out);
                m_out.println( "<h4>Display skus Matrix</h4>");
                m_curr_skus.dump( m_out);
            }

            m_page.session().cacheQuery( m_cache_prefix + g_cached_skus, m_curr_skus);
            m_page.writeSession();

            //Pattern l_pattern = Pattern.compile( "([a-zA-Z0-9_-]+)");
            //Matcher l_matcher = l_pattern.matcher( m_page.getParameterString( "skus"));
            //
            //while( l_matcher.find())
            //{
            //    if( m_page.isDebug()) m_out.println( "<h3>Found Token: " + l_matcher.group() + "</h3>");
            //}
        }
        else if(    (m_page.parameterExists( g_criteria_set))
                 && (m_page.getParameterString( wds_form.f_button_field).equals( "reset_skus"))
                 && (m_page.session().cachedQueryExists( m_cache_prefix + g_cached_skus))
               )
        {
            m_page.session().removeCachedQuery( m_cache_prefix + g_cached_skus);
            m_page.writeSession();
        }
        
        if(    (m_curr_skus_doc == null)
            && (m_page.session().cachedQueryExists( m_cache_prefix + g_cached_skus)))
        {
            m_curr_skus_doc = m_page.session().getCachedQuery( m_cache_prefix + g_cached_skus);
            m_curr_skus = m_curr_skus_doc.get_wds_query();
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Display skus XML</h4>");
                m_curr_skus_doc.htmlXmlOut( m_out);
                m_out.println( "<h4>Display skus Matrix</h4>");
                m_curr_skus.dump( m_out);
            }
        }
        
        //=========================================================================
        // Create the wds_form object for the CRITERIA widget.
        //=========================================================================
        if( m_page.isDebug()) m_out.print( "<h3>CP22</h3>");
        m_skus = new wds_textarea( this, false, "Specific Stores", "skus", "", false, 1000000, 15, 40, "Soft");
        if( m_page.isDebug()) m_out.print( "<h3>CP24</h3>");
        
        m_multi_form.add( m_skus);
        m_multi_form.add( new wds_hidden( this, g_criteria_set, "Y"));
        setSubmitButtonText( "");
        if( m_page.isDebug()) m_out.print( "<h3>CP20</h3>");
        
        if( m_page.parameterExists( "self"))
            load_request( m_request);
    }

    public void render_table()
    throws wds_stream_exception
    {
        try
        {
            m_out.println( "<div class=\"form-table\">");
            m_out.println( "<table cellspacing=\"0\" border=\"0\">");
            
                m_out.println( "<tr><td class=\"form-label-cell\">Add More Stock Numbers</td><td class=\"form-label-cell\">&nbsp;</td><td class=\"form-label-cell\">Stock Numbers Added</td></tr>");

                m_out.println( "<tr><td>");
                    m_skus.render();
                m_out.println( "</td><td>");
                    m_out.println( "&nbsp;");
                m_out.println( "</td><td valign=\"top\">");
                    if( m_curr_skus_doc == null)
                        m_out.println( "<b>NONE SPECIFIED</b>");
                    else
                    {
                        String l_tx2_xlt = m_page.properties().http_base() + "/xlt/query_skus_display.xlt";
                        if( m_page.isDebug()) m_out.println( "<pre>" + l_tx2_xlt + "</pre>");
                        if( m_page.isDebug()) m_curr_skus_doc.get_wds_xml_doc().dump( m_out, "The SKUs XML");
                        m_curr_skus_doc.get_wds_xml_doc().transform( l_tx2_xlt, m_Writer);
                    }
                m_out.println( "</td></tr>");
            
                m_out.println( "<tr><td>");
                    m_out.println( "<input class=\"search-button-style\" type=\"button\" name=\"reset\" value=\"Add Stock Numbers\" onClick=\""
                                 + "if( !checkForNonWS( this.form.SKUS.value)) "
                                 + "alert( 'No Entries'); "
                                 + "else "
                                 + "{ "
                                 + "dalert('z31');  "
                                 + "document.pstmain.action = '" + m_next_page + "';  "
                                 + "dalert('z32'); document.pstmain." + wds_form.f_button_field + ".value = 'add_skus';  "
                                 + "dalert('z33');  "
                                 + "processmain( document.main, true);  "
                                 + "dalert('z34'); "
                                 + "} "
                                 + "\">");
                m_out.println( "</td><td>");
                    m_out.println( "&nbsp;");
                m_out.println( "</td><td>");
                    if( m_curr_skus_doc != null)
                        m_out.println( "<input class=\"search-button-style\" type=\"button\" name=\"reset\" value=\"Reset Stock Numbers\" onClick=\"dalert('z31'); document.pstmain.action = '" + m_next_page + "'; dalert('z32'); document.pstmain." + wds_form.f_button_field + ".value = 'reset_skus'; dalert('z33'); processmain( document.main, true); dalert('z34'); \">");
                    else
                        m_out.println( "&nbsp;");
                m_out.println( "</td></tr>");
            
            m_out.println( "</table>");
            m_out.println( "</div>");
        }
        catch( Exception e)
        { throw new wds_stream_exception( e.getMessage()); }
    }

    public void set_cache_prefix( String s)
    { m_cache_prefix = s; }
    
    public static final String   g_criteria_set  = "CRITERIA_SET";

    //=========================================================================
    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    //=========================================================================
    //=========================================================================
    private wds_xml_query m_disp_criteria_doc   = null;
    private wds_query     m_curr_criteria       = null;
    private wds_xml_query m_curr_skus_doc        = null;
    private wds_query     m_curr_skus            = null;
    private wds_xml_query m_curr_criteria_doc   = null;
    private Vector        m_attributes_lov      = null;

    protected static final String g_appender          = "skuprf_";
    protected static final String g_base_cached_skus  = "cached_skus";
    protected static final String g_cached_skus       = g_appender + g_base_cached_skus;
    
    protected              String m_cache_prefix      = "";

    private wds_xml_parm_page  m_page            = null;
    private wds_oracle_sp      m_base_connection = null; 
    private HttpServletRequest m_request         = null;
    private Writer             m_Writer          = null;
    private wds_sel_query      m_category        = null;
    private wds_sel_query      m_operator        = null;
    private wds_textarea       m_skus             = null;
    private wds_element        m_value           = null;
    private wds_multi_form     m_multi_form      = null;
    private String             m_next_page       = "";

    private boolean            m_bAllowEitherOr  = true;
}
