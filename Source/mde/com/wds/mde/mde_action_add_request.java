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
import org.apache.log4j.Logger;

/**
 * This action is used to add a record to the database for the table
 * that the screen is maintaining.  The request will generate an HTML
 * form that will collect the data for the insert and call a reponse
 * page to do the actual insert.
 *
 * @see com.wds.mde.mde_presentation
 * @see com.wds.mde.mde_screen
 */
public class mde_action_add_request
extends mde_action_add_request_base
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
    public mde_action_add_request( HttpSession          a_session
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
        m_log.debug( "mde_action_add_request::execute_page (begin).");
        m_pres = preparePresentation();
        Vector l_screens = m_pres.prepare_screens();

        //=====================================================================
        // Get the screen and the query of values from the screen...
        //=====================================================================
        m_scrn = (mde_screen)l_screens.get( 0);

        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This action or action class action_add_request is intended to run with a presentation with one screen.");

        formAddScreen( m_pres);
    }

    /**
     * This will call the super class.
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        try { m_pres.sdebug( "<h2>mde_action_add_request::beforeRenderingForm</h2>"); }
        catch( Exception e) { }
        super.beforeRenderingForm( a_form);
    }

    /**
     * This will add an extra buttons
     */ 
    protected void afterRenderingForm()
    throws mde_form_exception
    {
        m_log.debug( "mde_action_add_request::afterRenderingForm()");
        super.afterRenderingForm();
    }
}
