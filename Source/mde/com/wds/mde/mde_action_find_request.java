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
 * This action executes a find, which is different from a action_search
 * in that it presents it's results for a "selection of one".  The actions
 * defined for the presentation will be ignored, and each primary key row
 * diplayed in the grid will have a "Select" action instead.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_find_request
extends mde_action_search_request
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
     *
     * This class is has all of the functionality of the mde_action_search_request
     * but we want to supress the breadcrumbs on the top, and the breadcrumbs
     * "push".
     */
    public mde_action_find_request( HttpSession          a_session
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
        m_bAddBreadcrumb   = false;
        m_extra_attributes.print( " hide_branding=\"Y\" ");
        m_next_page        = "action_find_results.jsp";
    }
    
    /**
     * This will add an extra close submit button
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_find_request::beforeRenderingForm");
        super.beforeRenderingForm( a_form);
        a_form.addExtraCloseButton();
        a_form.removeExtraBackButton();
        a_form.removeExtraResetButton();
        if( m_page.getParameter( wds_srch_base.m_fForceSubmitQueryVar) != null)
            a_form.add( new wds_transparent( a_form
                                           , wds_srch_base.m_fForceSubmitQueryVar
                                           , m_page.getParameter( wds_srch_base.m_fForceSubmitQueryVar)));
    }
    
    protected wds_hash getScreenFilter()
    {
        m_log.debug("mde_action_find_request::getScreenFilter: enter");
        if(    (m_page.getParameter( "self").length() == 0)
            && (m_page.getParameter( "FILTERNAMES").length() > 0))
        {
            m_log.debug("mde_action_find_request::getScreenFilter: adding filter");
            wds_hash l_filter = new wds_hash ();
            m_log.debug("mde_action_find_request::getScreenFilter: FILTERNAMES: " + m_page.getParameter( "FILTERNAMES"));
            m_log.debug("mde_action_find_request::getScreenFilter: FILTERVALUES: " + m_page.getParameter( "FILTERVALUES"));
            
            Vector l_names = wds_utils.split( m_page.getParameter( "FILTERNAMES"), "|");
            Vector l_vals  = wds_utils.split( m_page.getParameter( "FILTERVALUES"), "|");
            for( int i = 0; i < l_names.size(); ++i)
                l_filter.add( ((String)l_names.get( i))
                            , ((String)l_vals.get( i)));
            m_log.debug("mde_action_find_request::getScreenFilter: returning");
            return l_filter;
        }                        
        return null;
    }
    
    protected String get_submit_text()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    , wds_pairs_exception
    , SQLException
    {
        return "Search";
    }
    
    protected boolean showPageActions()
    { return false; }

    protected boolean autoSubmit()
    {
        m_log.debug( "mde_action_find_request::autoSubmit: len: " + m_page.getParameter( wds_srch_base.m_fForceSubmitQueryVar).length());
        boolean l_b = (!m_page.getParameter( wds_srch_base.m_fForceSubmitQueryVar).equals( ""));
        m_log.debug( "mde_action_find_request::autoSubmit: " + (l_b ? "true" : "false"));
        return l_b;
    }
    
    public void set_breadcrumbs()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    {
        // Nothing going on here on purpose
    }
}
