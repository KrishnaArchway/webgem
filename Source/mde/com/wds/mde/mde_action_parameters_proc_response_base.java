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
 * This implements the grid request base.
 */
public class mde_action_parameters_proc_response_base
extends mde_action_base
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
    public mde_action_parameters_proc_response_base( HttpSession          a_session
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
    
    public String prefix()
    throws wds_form_exception
    {
        throw new mde_form_exception ( m_scrn,"Classes derriving from mde_action_parameters_proc_response_base need to overload String prefix() function");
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
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = m_page.getParameterInt( "PRES_ID");
        m_url_args += "&PRES_ID=" + m_PRES_ID;

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        m_pres = new mde_presentation( m_page, Integer.parseInt( m_request.getParameter( "PRES_ID")), 0);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
        //if( m_page.isDebug()) m_out.print( m_pres.metaDataXML());
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");

        //=========================================================================
        // Prepare all of the screens in this presentation
        //=========================================================================
        Vector l_screens = m_pres.prepare_screens();
        
        m_scrn = (mde_screen)l_screens.get( 0);
        m_scrn.header( m_out);

        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This response to action or action class action_parameters_proc_request is intended to run with a presentation with one screens.");
        //m_out.println( "<div class=\"screen-description\">" + m_scrn.description() + "</div>");

        //=============================================================================
        //=============================================================================
        if( m_page.isDebug()) m_out.println( "<h1>CP 1</h1>");
        mde_actions     l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        if( m_page.isDebug()) m_out.println( "<h1>CP 2</h1>");
        mde_action_item l_action  = l_actions.get_action_item( 0);
        if( m_page.isDebug()) m_out.println( "<h1>CP 3</h1>");
        
        if( m_scrn.action_procedure().length() == 0)
            throw new mde_form_exception ( m_scrn,"** UNEXPECTED: no ACTION_PROCEDURE defined for this screen.  Cannot use this action.");

        wds_oracle_sp l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                                               , m_scrn.action_procedure()
                                               , Integer.parseInt( m_scrn.action_num_parms())
                                               );

        if( m_page.isDebug()) m_out.println( "<h1>CP 4</h1>");

        m_scrn.get_proc_filled( new wds_hash( m_request), l_sp, prefix(), mde_fields.m_scr_validation_proc_input_seq);
        int l_iOutIdx = l_sp.setOutInt();
                        l_sp.setOutString();
        if( m_page.isDebug()) m_out.println( "<h1>CP 5</h1>");

        if( m_page.isDebug()) l_sp.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h1>CP 6</h1>");
        l_sp.execute();
        if( m_page.isDebug()) l_sp.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h1>CP 7</h1>");

        int    l_sqlcode = l_sp.getOutInt(    l_iOutIdx);
        if( m_page.isDebug()) m_out.println( "<h1>CP 8</h1>");
        String l_sqlerrm = l_sp.getOutString( l_iOutIdx + 1);
        if( m_page.isDebug()) m_out.println( "<h1>CP 9</h1>");
        
        l_sp.closeStmt();

        if( l_sqlcode >= 0)
        {
            if( m_page.isDebug())
            {
                m_out.println( "<h1>Sucessfully Executed</h1>");
                m_out.println( "<h4>Code: " + l_sqlcode + "</h4>");
                m_out.println( "<h4>Code: " + l_sqlerrm + "</h4>");
            }
            
            m_out.println( "<div class=\"action-add-response-success-text\">");
            m_out.println( l_action.action_success_text());
            m_out.println( "</div>");
            m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
        }
        else if (m_page.isDebug())
        {
            m_out.println( "<h1>Error during Execution:</h1>");
            m_out.println( "<h4>Code: " + l_sqlcode + "</h4>");
            m_out.println( "<h4>Code: " + l_sqlerrm + "</h4>");
        }
        else
            throw new mde_form_exception ( m_scrn,"** PROCEDURE ERROR:(" + l_sqlcode + "):" + l_sqlerrm);
    }
}
