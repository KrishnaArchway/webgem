package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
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
 * This will present a form that is the input for a maintenance
 * function.  It is intended to be the web bridge to the packages
 * that execute appliaction processes.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_input_proc_request
extends mde_action_parameters_request_base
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
    public mde_action_input_proc_request( HttpSession          a_session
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

    public String get_processing_page()                                 
    throws wds_form_exception
    { 
        //=====================================================================
        // This is in case the defulat next page is overridden in the
        // wg_screen_actions define for the transition to this page.
        //=====================================================================
        String l_next_page = "action_input_proc_response.jsp";

        try
        {
            l_next_page = m_pres.db().selectValueString( "select wg_mde_pkg.get_next_page"
                                                       + "( '" + m_page.getParameterString( "AID") + "'"
                                                       + ", '" + l_next_page + "') from dual");

        }
        catch( Exception e)
        { throw new wds_form_exception( e.getMessage()); }
        
        return l_next_page;
    }
    
    protected String getPrefix()
    { return ""; }

    protected boolean showPageActions()
    { return false; }
}
