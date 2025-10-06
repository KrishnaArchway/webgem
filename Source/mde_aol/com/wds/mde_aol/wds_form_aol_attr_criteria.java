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
public class wds_form_aol_attr_criteria extends wds_form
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
    public wds_form_aol_attr_criteria
    ( wds_stream         a_out
    , String             a_form_name
    , String             a_action
    , Vector             a_attributes_lov
    , wds_xml_parm_page  a_page
    , wds_oracle_sp      a_base_connection
    , HttpServletRequest a_request
    , Writer             a_Writer
    , wds_multi_form     a_multi_form
    , String             a_next_page)
    {
        super( a_out, a_form_name, a_action);
        m_attributes_lov  = a_attributes_lov;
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
        m_disp_criteria_doc = null;
        m_curr_criteria     = null;
        m_curr_criteria_doc = null;
        
        if( m_page.isDebug()) m_out.print( "<h3>CP1b</h3>");
        if(    (m_page.parameterExists( g_criteria_set))
            && (m_page.getParameterString( wds_form.f_button_field).equals( "add_stores"))
          )
        {
            // We will be using stores now instead of the criteria...
            if(    (m_bAllowEitherOr)
                && (m_page.session().cachedQueryExists( m_cache_prefix + m_criteria_cache_name)))
                m_page.session().removeCachedQuery( m_cache_prefix + m_criteria_cache_name);
            
            //RE l_re = new RE( "([a-zA-Z0-9_-]+)");
            RE l_re = new RE( "([ \n\r\t,]+)");
            String[] l_bps = l_re.split( m_page.getParameterString( "BPS").toUpperCase());
        
            if( m_page.isDebug())
                for( int l_idx = 0; l_idx < l_bps.length; ++l_idx)
                    m_out.println( "<h3>Found Token: " + l_bps[ l_idx] + "</h3>");
            
            if( m_page.isDebug()) m_out.println( "<h3>Check BP Cache: " + m_cache_prefix + m_bps_cache_name + "</h3>");
            if( m_page.session().cachedQueryExists( m_cache_prefix + m_bps_cache_name))
            {
                if( m_page.isDebug()) m_out.println( "<h4>BPs from cached query</h4>");
                m_curr_bps_doc = m_page.session().getCachedQuery( m_cache_prefix + m_bps_cache_name);
                m_curr_bps = m_curr_bps_doc.get_wds_query();
                m_page.session().removeCachedQuery( m_cache_prefix + m_bps_cache_name);
                m_curr_bps.addUniqueStrings( l_bps);
            }
            else
            {
                if( m_page.isDebug()) m_out.println( "<h4>BPs being created</h4>");
                m_curr_bps = new wds_query (l_bps);
            }
            m_curr_bps_doc = new wds_xml_query (m_curr_bps);
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Display BPs XML</h4>");
                m_curr_bps_doc.htmlXmlOut( m_out);
                m_out.println( "<h4>Display BPs Matrix</h4>");
                m_curr_bps.dump( m_out);
            }

            m_page.session().cacheQuery( m_cache_prefix + m_bps_cache_name, m_curr_bps);
            m_page.writeSession();

            //Pattern l_pattern = Pattern.compile( "([a-zA-Z0-9_-]+)");
            //Matcher l_matcher = l_pattern.matcher( m_page.getParameterString( "BPS"));
            //
            //while( l_matcher.find())
            //{
            //    if( m_page.isDebug()) m_out.println( "<h3>Found Token: " + l_matcher.group() + "</h3>");
            //}
        }
        else if(    (m_page.parameterExists( g_criteria_set))
                 && (m_page.getParameterString( wds_form.f_button_field).equals( "reset_attr"))
                 && (m_page.session().cachedQueryExists( m_cache_prefix + m_criteria_cache_name))
               )
        {
            m_page.session().removeCachedQuery( m_cache_prefix + m_criteria_cache_name);
            m_page.writeSession();
        }
        else if(    (m_page.parameterExists( g_criteria_set))
                 && (m_page.getParameterString( wds_form.f_button_field).equals( "reset_stores"))
                 && (m_page.session().cachedQueryExists( m_cache_prefix + m_bps_cache_name))
               )
        {
            m_page.session().removeCachedQuery( m_cache_prefix + m_bps_cache_name);
            m_page.writeSession();
        }
        else if(    (!m_page.parameterExists( "self"))
                 && (m_page.parameterExists( g_criteria_set)))
        {
            if( m_page.isDebug()) m_out.println( "<h3>Criteria Specified</h3>");
        
            // We will be using the Criteria instead of the stores now...
            if(    (m_bAllowEitherOr)
                && (m_page.session().cachedQueryExists( m_cache_prefix + m_bps_cache_name)))
                m_page.session().removeCachedQuery( m_cache_prefix + m_bps_cache_name);
            
            // A new criteria has been entered into this page.
            if( m_page.isDebug()) m_out.println( "<h3>Check Criteria Cache: " + m_cache_prefix + m_bps_cache_name + "</h3>");
            if( m_page.session().cachedQueryExists( m_cache_prefix + m_criteria_cache_name))
            {
                if( m_page.isDebug()) m_out.print( "<h3>CP1d</h3>");
                m_curr_criteria_doc = m_page.session().getCachedQuery( m_cache_prefix + m_criteria_cache_name);
                if( m_page.isDebug()) m_out.print( "<h3>Retrieving Query</h3>");
                m_curr_criteria = m_curr_criteria_doc.get_wds_query();
                if( m_page.isDebug()) m_out.print( "<h3>CP1e</h3>");
                m_page.session().removeCachedQuery( m_cache_prefix + m_criteria_cache_name);
                if( m_page.isDebug()) m_out.print( "<h3>CP1f</h3>");
                //=================================================================
                // Add the new row to the matrix
                //=================================================================
                Vector l_newRow = new Vector();
                l_newRow.add( new wds_col( m_page.getParameterString( "CATEGORY_ID")));
                //l_newRow.add( new wds_col( wds_utils.escltgt( m_page.getParameterString( "OPERATOR"))));
                //l_newRow.add( new wds_col( wds_utils.escltgt( m_page.getParameterString( "CRIT_VALUE"))));
                l_newRow.add( new wds_col( m_page.getParameterString( "OPERATOR")));
                l_newRow.add( new wds_col( m_page.getParameterString( "CRIT_VALUE")));
                if( m_page.isDebug()) m_out.print( "<h3>CP1g</h3>");
                m_curr_criteria.addRowIfUnique( l_newRow);
                if( m_page.isDebug()) m_out.print( "<h3>CP1h</h3>");
            }
            else
            {
                if( m_page.isDebug()) m_out.println( "<h3>Criteria Not Specified</h3>");
                if( m_page.isDebug()) m_out.println( "<h3>CP3</h3>");
                if( m_page.isDebug()) m_out.println( "<h4>Creating Cached Session Criteria XML Doc</h4>");
                Vector l_cols = new Vector (4);
                l_cols.add( "category_id");
                l_cols.add( "operator");
                l_cols.add( "crit_value");
                if( m_page.isDebug()) m_out.print( "<h3>CP4</h3>");
                m_curr_criteria = new wds_query( l_cols, 1);
                if( m_page.isDebug()) m_out.println( "<h4>Got Query</h4>");
                m_curr_criteria.col( 0, 0).changeValue( m_page.getParameterString( "CATEGORY_ID"));
                m_curr_criteria.col( 0, 1).changeValue( wds_utils.escltgt( m_page.getParameterString( "OPERATOR")));
                m_curr_criteria.col( 0, 2).changeValue( wds_utils.escltgt( m_page.getParameterString( "CRIT_VALUE")));
                if( m_page.isDebug()) m_out.print( "<h3>CP5</h3>");
            }
            if( m_page.isDebug()) m_out.print( "<h3>CP6</h3>");
            m_curr_criteria_doc = new wds_xml_query (m_curr_criteria);
            
            //=====================================================================
            // Create a display version of the matrix substituting ID's for
            // values.  Since we already have all of the IDs / Values mapped
            // in m_attributes_lov, we will use that.
            //=====================================================================
            wds_query l_disp_criteria = new wds_query( m_curr_criteria);
            for( int l_row = 0; l_row < m_curr_criteria.num_rows(); ++l_row)
            {
                String l_category_id = l_disp_criteria.col( l_row, 0).getString();
                for( int l_idx = 0; l_idx < m_attributes_lov.size(); ++l_idx)
                {
                    wds_ro_pair l_pair = (wds_ro_pair)m_attributes_lov.get( l_idx);
                    if( l_pair.first().equals( l_category_id))
                    {
                        l_disp_criteria.col( l_row, 0).changeValue( wds_utils.escltgt( l_pair.second()));
                        break;
                    }
                }
            }
            m_disp_criteria_doc = new wds_xml_query( l_disp_criteria);
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Display Criteria XML</h4>");
                m_disp_criteria_doc.htmlXmlOut( m_out);
                m_out.println( "<h4>Display Criteria Matrix</h4>");
                m_curr_criteria.dump( m_out);
            }
        
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Current XML Doc</h4>");
                m_curr_criteria_doc.htmlXmlOut( m_out);
            }
        
            m_page.session().cacheQuery( m_cache_prefix + m_criteria_cache_name, m_curr_criteria);
            m_page.writeSession();
        }
        
        if(    (m_curr_bps_doc == null)
            && (m_page.session().cachedQueryExists( m_cache_prefix + m_bps_cache_name)))
        {
            m_curr_bps_doc = m_page.session().getCachedQuery( m_cache_prefix + m_bps_cache_name);
            m_curr_bps = m_curr_bps_doc.get_wds_query();
            if( m_page.isDebug())
            {
                m_out.println( "<h4>Display BPs XML</h4>");
                m_curr_bps_doc.htmlXmlOut( m_out);
                m_out.println( "<h4>Display BPs Matrix</h4>");
                m_curr_bps.dump( m_out);
            }
        }
        if(    (m_curr_criteria_doc == null)
            && (m_page.session().cachedQueryExists( m_cache_prefix + m_criteria_cache_name)))
        {
            if( m_page.isDebug()) m_out.print( "<h3>21e</h3>");
            m_curr_criteria_doc = m_page.session().getCachedQuery( m_cache_prefix + m_criteria_cache_name);
            m_curr_criteria     = m_curr_criteria_doc.get_wds_query();
            //=====================================================================
            // Create a display version of the matrix substituting ID's for
            // values.  Since we already have all of the IDs / Values mapped
            // in m_attributes_lov, we will use that.
            //=====================================================================
            wds_query l_disp_criteria = new wds_query( m_curr_criteria);
            for( int l_row = 0; l_row < m_curr_criteria.num_rows(); ++l_row)
            {
                String l_category_id = l_disp_criteria.col( l_row, 0).getString();
                for( int l_idx = 0; l_idx < m_attributes_lov.size(); ++l_idx)
                {
                    wds_ro_pair l_pair = (wds_ro_pair)m_attributes_lov.get( l_idx);
                    if( l_pair.first().equals( l_category_id))
                    {
                        l_disp_criteria.col( l_row, 0).changeValue( wds_utils.escltgt( l_pair.second()));
                        break;
                    }
                }
            }
            m_disp_criteria_doc = new wds_xml_query( l_disp_criteria);
        }
        
        //=========================================================================
        // Create the wds_form object for the CRITERIA widget.
        //=========================================================================
        if( m_page.isDebug()) m_out.print( "<h3>CP21</h3>");
        Vector l_operator_lov    = wds_oracle_sp.get_dd_0( m_base_connection, "frmAOLUpdateStoreProfAttrCmn.operator_lov");
        
        if( m_page.isDebug()) m_out.print( "<h3>CP22</h3>");
        
        m_category = new wds_sel_query( this
                                      , false
                                      , "Category"
                                      , "category_id"
                                      , ( m_page.parameterExists( "CATEGORY_ID")
                                        ? m_page.getParameterString( "CATEGORY_ID")
                                        : ""
                                        )
                                      , false
                                      , m_attributes_lov
                                      );
        if( m_page.isDebug()) m_out.print( "<h3>CP23</h3>");
		
        String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  	  					  + "'" + m_next_page + "?self=Y'; dalert('x2');"
  	  					  + "processmain(document.main, false); dalert('x3');\""
						  ;
        m_category.setMoreAttrib( l_onChange);
        
        m_operator = new wds_sel_query( this, false, "Operator", "operator",    "", false, l_operator_lov);
        m_value    = null;
        if(    (m_page.parameterExists( "CATEGORY_ID"))
            && (!m_page.getParameterString( "CATEGORY_ID").equals( wds_form.f_null_option))
            && (!m_page.getParameterString( wds_form.f_button_field).equals( "add_stores"))
            && (wds_oracle_sp.is_proc_1( m_base_connection, "frmAOLUpdateStoreAttributes.is_drop_down", m_page.getParameterString( "CATEGORY_ID"))))
        {    
            Vector l_valid_values_lov = wds_oracle_sp.get_dd_1( m_base_connection, "frmAOLUpdateStoreAttributes.valid_values_lov", m_page.getParameterString( "CATEGORY_ID"));
            m_value = new wds_sel_query( this, false, "Value", "crit_value", "", false, l_valid_values_lov);
        }
        else
            m_value = new wds_text( this, false, "Value", "crit_value", "", false, 40);
        m_bps = new wds_textarea( this, false, "Specific Stores", "bps", "", false, 1000000, 15, 40, "Soft");
        if( m_page.isDebug()) m_out.print( "<h3>CP24</h3>");
        
        m_multi_form.add( m_category);
        m_multi_form.add( m_operator);
        m_multi_form.add( m_value);
        m_multi_form.add( m_bps);
        m_multi_form.add( new wds_hidden( this, g_criteria_set, "Y"));
        setSubmitButtonText( "");
        if( m_page.isDebug()) m_out.print( "<h3>CP20</h3>");
        
        if( m_page.parameterExists( "self"))
        {
            load_request( m_request);
            wds_element l_elem = get_element( "CRIT_VALUE");
            if( m_page.getParameterString( "CRIT_VALUE").equals( wds_form.f_null_option))
                l_elem.setVal( "");
        }
    }

    public void render_table()
    throws wds_stream_exception
    {
        try
        {
            m_out.println( "<div class=\"form-table\">");
            m_out.println( "<table cellspacing=\"0\" border=\"0\">");
            
                m_out.println( "<tr><td class=\"form-label-cell\" colspan=\"3\">Current Criteria:</td></tr>");
            
                m_out.println( "<tr><td class=\"form-label-cell\" colspan=\"3\">");
                if( m_disp_criteria_doc == null)
                    m_out.println( "&nbsp;&nbsp;&nbsp;<b>NONE SPECIFIED</b>");
                else
                {
                    String l_tx_xlt = m_page.properties().http_base() + "/xlt/query_criteria_display.xlt";
                    //if( m_page.isDebug()) m_disp_criteria_doc.get_wds_xml_doc().dump( m_out, "The Attributes XML Stylesheet");
                    m_disp_criteria_doc.get_wds_xml_doc().transform( l_tx_xlt, m_Writer);
                }
                m_out.println( "</td></tr>");
            
                m_out.println( "<tr><td class=\"form-label-cell\">Category</td><td class=\"form-label-cell\">Operator</td><td class=\"form-label-cell\">Value</td></tr>");
            
                m_out.println( "<tr><td>");
                    m_category.render();
                m_out.println( "</td><td>");
                    m_operator.render();
                m_out.println( "</td><td>");
                    m_value.render();
                m_out.println( "</td></tr>");
            
                m_out.println( "<tr><td>");
                    m_out.println( "<input class=\"search-button-style\" type=\"button\" name=\"add_criteria\" value=\"Add Criteria\" onClick=\"dalert('z21'); document.pstmain.action = '" + m_next_page + "'; dalert('z22'); document.pstmain." + wds_form.f_button_field + ".value = 'add_attr'; dalert('z23'); if( valuesPresent( this)) processmain( document.main, true); dalert('z24'); \">");
                m_out.println( "</td><td>");
                    m_out.println( "&nbsp;");
                m_out.println( "</td><td>");
                    if( m_disp_criteria_doc != null)
                        m_out.println( "<input class=\"search-button-style\" type=\"button\" name=\"reset\" value=\"Reset Criteria\" onClick=\"dalert('z11'); document.pstmain.action = '" + m_next_page + "'; dalert('z12'); document.pstmain." + wds_form.f_button_field + ".value = 'reset_attr'; dalert('z13'); processmain( document.main, true); dalert('z14'); \">");
                    else
                        m_out.println( "&nbsp;");
                m_out.println( "</td></tr>");
            
                m_out.println( "<tr><td class=\"form-label-cell\" colspan=\"3\" align=\"center\">");
                    m_out.println( "<b>" + (m_bAllowEitherOr ? "OR" : "AND") + "</b>");
                m_out.println( "</td></tr>");

                m_out.println( "<tr><td class=\"form-label-cell\">Add More Stores</td><td class=\"form-label-cell\">&nbsp;</td><td class=\"form-label-cell\">Stores Added</td></tr>");

                m_out.println( "<tr><td>");
                    m_bps.render();
                m_out.println( "</td><td>");
                    m_out.println( "&nbsp;");
                m_out.println( "</td><td valign=\"top\">");
                    if( m_curr_bps_doc == null)
                        m_out.println( "<b>NONE SPECIFIED</b>");
                    else
                    {
                        String l_tx2_xlt = m_page.properties().http_base() + "/xlt/query_bps_display.xlt";
                        m_curr_bps_doc.get_wds_xml_doc().transform( l_tx2_xlt, m_Writer);
                    }
                m_out.println( "</td></tr>");
            
                m_out.println( "<tr><td>");
                    m_out.println( "<input class=\"search-button-style\" type=\"button\" name=\"reset\" value=\"Add Stores\" onClick=\""
                                 + "if( !checkForNonWS( this.form.BPS.value)) "
                                 + "alert( 'No Entries'); "
                                 + "else "
                                 + "{ "
                                 + "dalert('z31');  "
                                 + "document.pstmain.action = '" + m_next_page + "';  "
                                 + "dalert('z32'); document.pstmain." + wds_form.f_button_field + ".value = 'add_stores';  "
                                 + "dalert('z33');  "
                                 + "processmain( document.main, true);  "
                                 + "dalert('z34'); "
                                 + "} "
                                 + "\">");
                m_out.println( "</td><td>");
                    m_out.println( "&nbsp;");
                m_out.println( "</td><td>");
                    if( m_curr_bps_doc != null)
                        m_out.println( "<input class=\"search-button-style\" type=\"button\" name=\"reset\" value=\"Reset Stores\" onClick=\"dalert('z31'); document.pstmain.action = '" + m_next_page + "'; dalert('z32'); document.pstmain." + wds_form.f_button_field + ".value = 'reset_stores'; dalert('z33'); processmain( document.main, true); dalert('z34'); \">");
                    else
                        m_out.println( "&nbsp;");
                m_out.println( "</td></tr>");
            
                m_out.println( "<tr><td class=\"form-label-cell\" colspan=\"3\">");
                    m_out.println( "<br/>");
                    m_out.println( "<ul>");
                    m_out.println( "<li>Either the <b>Current Criteria</b> OR <b>Stores</b> may be specified, but not both.</li>");
                    m_out.println( "<li>If you add a <b>Current Criteria</b> condition, any <b>Stores</b> specified will be removed.</li>");
                    m_out.println( "<li>If you add a <b>Stores</b> condition, any <b>Current Criteria</b> specified will be removed.</li>");
                    m_out.println( "<li>The <b>Add Criteria</b> or <b>Add Stores</b> button <em>must</em> be pressed for the query filter to take effect.</li>");
                    m_out.println( "</ul>");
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
    private wds_xml_query m_curr_bps_doc        = null;
    private wds_query     m_curr_bps            = null;
    private wds_xml_query m_curr_criteria_doc   = null;
    private Vector        m_attributes_lov      = null;
    private String        m_criteria_cache_name = "cached_criteria";
    private String        m_bps_cache_name      = "cached_bps";
    private String        m_cache_prefix        = "";
    
    private wds_xml_parm_page  m_page            = null;
    private wds_oracle_sp      m_base_connection = null; 
    private HttpServletRequest m_request         = null;
    private Writer             m_Writer          = null;
    private wds_sel_query      m_category        = null;
    private wds_sel_query      m_operator        = null;
    private wds_textarea       m_bps             = null;
    private wds_element        m_value           = null;
    private wds_multi_form     m_multi_form      = null;
    private String             m_next_page       = "";

    private boolean            m_bAllowEitherOr  = true;
}
