package com.wds.mde_aol;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;
import com.wds.mde.*;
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
import org.w3c.dom.*;

/**
 * This action is used to add a record to the database for the table
 * that the screen is maintaining.  The request will generate an HTML
 * form that will collect the data for the insert and call a reponse
 * page to do the actual insert.
 *
 * @see com.wds.mde.mde_presentation
 * @see com.wds.mde.mde_screen
 */
public class mde_action_aol_manual_ord_base
extends mde_action_aol_store_base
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
    public mde_action_aol_manual_ord_base( HttpSession          a_session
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

    public void execute()
    throws wds_xml_session_exception
    , wds_xml_exception
    , wds_xml_properties_exception
    , wds_properties_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    , ParserConfigurationException
    , SAXException
    , IOException
    , ClassNotFoundException
    , mde_select_exception
    {
        Exception l_main_exception = null;
        try
        {
            super.execute(); // This will allow derriving class to enchance
        }
        catch( Exception e)
        { l_main_exception = e; }
        finally
        {
            if( l_main_exception != null)
                throw new wds_form_exception( l_main_exception.getMessage());
        }
    }
    
    public void execute_action()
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
        throw new mde_grid_exception ("** UNEXPECTED: You need to derrive mde_action_aol_manual_ord_base::execute_action");
    }
    
    protected void insertModuleUsage()
    throws wds_oracle_exception
    , SQLException
    , wds_stream_exception
    , wds_formating_exception
    , wds_properties_exception
    , wds_matrix_exception
    {
        if(    (!m_page.parameterExists( "self"))
            && (!m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set))
            && (!m_page.parameterExists( "back")))
        {
            String l_results = wds_oracle_sp.set_module_visit( m_db.get_base_connection()
                                                             , m_page.session().getValue( "USER_ID")
                                                             , "frmAOLOrder");
            if( m_page.isDebug())
                m_out.println( "<h4>insertModuleUsage: " + l_results + "</h4>");
        }
        else if( m_page.isDebug())
            m_out.println( "<h4>insertModuleUsage: cannot execute</h4>");
    }
    
    protected void removedCachedQueries( boolean l_bEvenCriterAndBPs)
    throws wds_xml_exception
    , ParserConfigurationException
    , IOException
    {
        if(    (!m_page.parameterExists( "self"))
            && (!m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set))
            && (!m_page.parameterExists( "back")))
        {
            if( l_bEvenCriterAndBPs == true)
            {
            m_page.session().removeIfCachedQueryExists( g_cached_criteria);
            m_page.session().removeIfCachedQueryExists( g_cached_bps);
            }
            m_page.writeSession();
        }
    }
    
    protected final String g_attr_appender                   = "manord_";
    protected final String g_cached_criteria                 = g_attr_appender + g_base_cached_criteria;
    protected final String g_cached_bps                      = g_attr_appender + g_base_cached_bps;

    //=========================================================================
    // private member data
    //=========================================================================
    private wds_oracle_sp   m_sp1                            = null;
    protected static final String g_page_appender            = "slupkg_";
}
