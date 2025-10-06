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
import java.io.IOException;

/**
 * This overrides the abstract virtual handling of the results of the
 * functions execute_action call to procedure_results.  It determined
 * the response to the functions execution.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_procedure_response
extends mde_action_procedure_response_base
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
    public mde_action_procedure_response( HttpSession          a_session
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

    public void procedure_results( mde_presentation a_pres, wds_col a_Result)
    throws mde_select_exception
    , wds_stream_exception
    , wds_properties_exception
    , wds_xml_session_parm_exception
    , SQLException
    , wds_pairs_exception
    , IOException
    {
        a_pres.sdebug( "<h4>Result: " + a_Result.getString() + "</h4>");
        if( a_Result.getInt() < 0)
            throw new mde_select_exception( "maintenance_procedure failed with " + a_Result.getInt());

        mde_actions     l_actions = new mde_actions( a_pres, m_page.getParameterInt( "AID"));
        mde_action_item l_item    = l_actions.get_action_item( 0);

        if( m_page.isDebug()) m_out.println( "<h2>Result</h2>");
        m_out.println( "<div class=\"action-add-response-success-text\">");
        m_out.println( l_item.action_success_text());
        m_out.println( "</div>");
    }
}
