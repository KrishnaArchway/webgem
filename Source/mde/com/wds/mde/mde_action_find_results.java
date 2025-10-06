package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;
import java.util.*;

// Servlet Stuff
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.jsp.JspWriter;

// Exceptions
import java.sql.SQLException;
import java.io.IOException;
import java.lang.ClassNotFoundException;
import org.xml.sax.SAXException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;

/**
 * This is the results page for the action_find class of actions.  It displays
 * the grid as a result of search criteria specified in the corresponding request
 * page.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_find_results
extends mde_action_search_results
// implements mde_action_interface
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /**
     * Default constructor.
     */
    public mde_action_find_results( HttpSession          a_session
                                    , HttpServletRequest   a_request
                                    , HttpServletResponse  a_response
                                    , JspWriter            a_out)
    throws wds_properties_exception
    , wds_stream_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        m_extra_attributes.print( " hide_branding=\"Y\" ");
        m_this_page = "action_find_results.jsp";
        if( a_request.getParameter( wds_srch_base.m_fForceSubmitQueryVar) != null)
            m_extra_attributes.print( " pick_value=\"Y\" ");
    }

    public void UpdateBreadcrumbs()
    throws wds_xml_session_parm_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    {
        // Dont do anything - on purpose
    }
    
    public void set_breadcrumbs()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    {
        // Nothing going on here on purpose
    }

    public void execute_page()
    throws SQLException
    , wds_oracle_exception
    , ParserConfigurationException
    , wds_stream_exception
    , wds_properties_exception
    , IOException
    , wds_xml_session_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    {
        m_out.println( "<script language=\"JavaScript\">");
        m_out.println( "<!--");
        m_out.println( "function selectedValue( a_val, a_disp_val)");
        m_out.println( "{");
        m_out.println( "    var l_pair = a_val.split( \"=\");");
        m_out.println( "    var l_val  = l_pair[ 1];");
        m_out.println( "    var l_form = opener.document."
                     + m_page.getParameterString( "FRMNAME")
                     + ";");
        m_out.println( "    var l_elem = l_form == null ? null : opener.document."
                     + m_page.getParameterString( "FRMNAME")
                     + "."
                     + m_page.getParameterString( "FLDNAME")
                     + ";");
        m_out.println( "    var l_last = l_form == null ? null : opener.document."
                     + m_page.getParameterString( "FRMNAME")
                     + "."
                     + m_page.getParameterString( "FLDNAME")
                     + "_LAST;");
        m_out.println( "    var l_disp = l_form == null ? null : opener.document."
                     + m_page.getParameterString( "FRMNAME")
                     + "."
                     + m_page.getParameterString( "FLDNAME")
                     + "_DISP;");
        m_out.println( "    //alert('Setting ' + l_val);");
        m_out.println( "    if(    (l_form != null)");
        m_out.println( "        && (l_elem != null)");
        m_out.println( "      )");
        m_out.println( "    {");
        m_out.println( "        l_elem.focus();");
        m_out.println( "        l_elem.value = l_val;");
        m_out.println( "        if(    (l_disp     != null)");
        m_out.println( "            && (a_disp_val != null))");
        m_out.println( "        {");
        m_out.println( "            l_last.value = l_val;");
        m_out.println( "            a_disp_val.replace( '&amp;', '&');");
        m_out.println( "            l_disp.value = a_disp_val;");
      //m_out.println( "            l_disp.onBlur();");
        m_out.println( "        }");
      //m_out.println( "        dalert('Checking for Func');");
      //m_out.println( "        dalert('Checking for Func2' + opener['element" + m_page.getParameterString( "FRMNAME") + "Checks']);");
      //m_out.println( "        dalert('Checking for Func2' + typeof(opener['element" + m_page.getParameterString( "FRMNAME") + "Checks']));");
        m_out.println( "        if( typeof(opener['element" + m_page.getParameterString( "FRMNAME") + "Checks']) != 'undefined' "
                               + "? typeof(opener['element" + m_page.getParameterString( "FRMNAME") + "Checks']) == 'object' "
                               + ": false)");
        m_out.println( "        {");
      //m_out.println( "            dalert('Executing Func');");
        m_out.println( "            opener.element" + m_page.getParameterString( "FRMNAME") + "Checks( l_elem);");
        m_out.println( "        }");
        m_out.println( "    }");
        m_out.println( "    else");
        m_out.println( "        alert('Parent window has changed.  Cannot set value');");
        m_out.println( "    //alert('Set ' + l_val);");
        
        m_out.println("		if(l_elem.onchange) {l_elem.onchange();}");
        
        m_out.println( "    window.close();");
        m_out.println( "}");
        m_out.println( "-->");
        m_out.println( "</script>");

        super.execute_page();
    }

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    
    /**
     * This determines what grid stylesheet is used.
     */
    protected String get_grid_xml_stylesheet()
    throws wds_properties_exception
    {
        m_log.debug( "mde_action_find_results::get_grid_xml_stylesheet");
        if(    (m_scrn != null)
            && (m_scrn.alternate_grid_xlt().length() > 0)) {
        	return (properties().http_base() + "/xlt/" + m_scrn.alternate_grid_xlt());
        }
        
        return (properties().http_base() + "/xlt/action_find_results.xlt");
    }

    /**
     * This will add an extra close submit button
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_find_results::beforeRenderingForm");
        super.beforeRenderingForm( a_form);
        a_form.addExtraCloseButton();
        a_form.removeExtraBackButton();
        a_form.removeExtraResetButton();
    }
    
    /**
     * This will force the submit button to always say 'Search' in the case
     * of the find results screen.
     */ 
    protected String get_submit_text( String a_value)
    {
        return "Search";
    }
}
