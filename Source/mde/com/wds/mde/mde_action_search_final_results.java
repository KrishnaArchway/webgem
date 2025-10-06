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
 * This is an implementation on the action_serach_request action, or jumping
 * into a grid presentation when a filter criteria set is known.  In either case
 * it will present the results in a HTML table grid defined with actions as
 * the result of a final transformation on the rowset XML.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_search_final_results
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
    public mde_action_search_final_results( HttpSession          a_session
                                          , HttpServletRequest   a_request
                                          , HttpServletResponse  a_response
                                          , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
    }

    public mde_presentation preparePresentation()
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    , wds_pairs_exception
    , wds_formating_exception
    , SQLException
    , wds_properties_exception
    , wds_oracle_exception
    {
        return super.preparePresentation();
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
        super.execute_page();
        m_out.println( "<br/><input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    }
    
    public void show_grid()
    throws wds_form_exception
    , wds_pairs_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , wds_oracle_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    , SQLException
    , wds_xml_session_exception
    , wds_properties_exception
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    , wds_formating_exception
    {
        super.show_grid();
    }
    
    public void UpdateBreadcrumbs()
    throws wds_xml_session_parm_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    , wds_xml_session_exception
    , wds_xml_exception
    { 
        // Do nothing on purpose.  We dont want the
        // breadcrumbs to restore STATE here.  We are in
        // the middle of a drill down.
        
        // super.UpdateBreadcrumbs();
    }
    
    public boolean bShowSearchForm()
    { return false; }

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
        m_log.debug( "mde_action_search_final_results::get_grid_xml_stylesheet");
        return super.get_grid_xml_stylesheet();
    }
}
