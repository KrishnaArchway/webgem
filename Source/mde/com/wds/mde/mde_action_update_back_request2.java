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
 * This is the same as the action_update_results action, except for it is expectin
 * a pair of screens to be in the presentation.  The second screens is assumed to
 * be represent a child table of the first screens table.  In this case, the passed
 * in key can be considered the parent tables primary key, and a filter for the child
 * table.  This implies that the child table has to have part of or all of the columns
 * in common with the parent tables primary key.
 *
 * The results of the child table are presented in grid format the same as they are
 * for the only screen in a presentation in the action_update_request action.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_update_back_request2
extends mde_action_update_request2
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
    public mde_action_update_back_request2( HttpSession          a_session
                                          , HttpServletRequest   a_request
                                          , HttpServletResponse  a_response
                                          , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        m_next_page = "action_update_back2_response.jsp";
    }
}
