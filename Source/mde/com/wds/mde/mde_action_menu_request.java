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

// Servlet Stuff
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.jsp.JspWriter;

// Exceptions
import java.util.Vector;
import java.sql.SQLException;
import java.io.IOException;
import java.lang.ClassNotFoundException;
import org.xml.sax.SAXException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;

/**
 * This will render a menu whose presentation is supplied.  It is a simple
 * implementation and is intended to be used in testing.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_menu_request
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
    public mde_action_menu_request( HttpSession          a_session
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

    public void set_breadcrumbs()
    throws wds_xml_session_parm_exception
    , wds_stream_exception
    {
        m_page.session().clear_bc();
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
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    {
        m_log.debug( "mde_action_menu_request::execute_page");

        //=====================================================================
        // Get the Paramters
        //=====================================================================
        if( m_request.getParameter( "I") != null)
        {
            m_log.debug( "mde_action_menu_request::execute_page create new wds_hash l_pk.");
            m_log.debug( "mde_action_menu_request::execute_page param: " + m_page.getParameterString( "I") + ".");
            wds_hash l_pk = new wds_hash (m_page.getParameterString( "I"));
            m_PRES_ID = l_pk.getSingleInt( "WG_PRESENTATION_ID");
            m_url_args += "&I=" + m_request.getParameter( "I");
        }
        else
        {
            m_log.debug( "mde_action_menu_request::execute_page: m_PRES_ID");
            m_PRES_ID   = m_page.getParameterInt( "PRES_ID");
            m_url_args += "&PRES_ID=" + m_PRES_ID;
        }
        
        m_log.debug( "mde_action_menu_request::execute_page: bread_crumbs");
        set_breadcrumbs();
        if( properties().breadcrumb_base_menu())
            m_page.session().addBreadcrumb( "MRQ"
                                          , "Main Menu"
                                          , m_page.return_this_page( m_url_args));
        if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        m_page.writeSession();
                                              
        if(    (properties().lock_menu())
            || (m_PRES_ID == 0))
        {
            m_log.debug( "mde_action_menu_request::execute_page: locked menu or main menu");
            if( wds_properties.GetProperties().cache_menu())
            {
                m_log.debug( "mde_action_menu_request::execute_page menu: cached");
                m_out.print( (String)m_session.getAttribute( "xmenu"));
            }
            else
            {
                m_log.debug( "mde_action_menu_request::execute_page menu: fresh");
                m_pres = new mde_presentation( m_page, m_PRES_ID, 0, "search_screen_seq");

                if( properties().default_skin_dir().equals( "gm_main"))
                {
                    try
                    {
                        //=========================================================================
                        // Print the I-MANAGE messages here.
                        //=========================================================================
                        wds_query     l_messages  = wds_oracle_sp.get_cursor_0( m_pres.get_base_connection(), "FRMGMMESSAGE.get_messages");
                        wds_xml_query l_xml_query = new wds_xml_query (l_messages);
                        if( m_page.isDebug()) l_xml_query.dump( m_out, "Messages:");
                        l_xml_query.get_wds_xml_doc().transform( properties().http_base() + "/xlt/menu_messages.xlt", m_out_writer);
                    }
                    catch( wds_matrix_exception e)
                    { throw new mde_select_exception (e.getMessage()); }
                }

                if( m_page.isDebug()) m_pres.setDebug( m_out);
                wds_oracle_sp l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                                                       , "wg_api_pkg.get_wg_menu"
                                                       , 1);
                l_sp.setOutCursor();
                //l_sp.dump( l_out);
                l_sp.execute();
                
                wds_query l_menu = l_sp.getQuery();
                l_sp.closeStmt();
                
                //=========================================================================
                // Encrypt the presentation_id
                //=========================================================================
                for( int i = 0; i < l_menu.num_rows(); ++i)
                {
                    wds_col l_col = l_menu.col( i, 8);
                    if( !l_col.getString().equals( "0"))
                        l_col.changeValue( wds_utils.encrypt( "WG_PRESENTATION_ID=" + l_col.getString()));
                }
                
                //=========================================================================
                // Create an HTML document
                //=========================================================================
                wds_xml_query l_xml_menu = new wds_xml_query (l_menu);
                //l_xml_menu.htmlXmlOut( l_out);
                
                //=========================================================================
                //=========================================================================
                wds_xml_doc l_xml_menu_doc = l_xml_menu.get_wds_xml_doc();
                wds_sstream l_sstream = new wds_sstream ();
                l_xml_menu_doc.transform( wds_properties.GetProperties().http_base() + "/xlt/xml_menu.xlt", l_sstream.getWriter());
                m_out.print( l_sstream.str());
            }
            m_page.session().clear_bc();
        }
        else
        {
            m_log.debug( "mde_action_menu_request::execute_page: locked menu or main menu");
            
            //=====================================================================
            // Execute Page Rendering
            //=====================================================================
            wds_oracle_sql l_exec = new wds_oracle_sql ();

            String l_scrn_sql = "select b.wg_screen_id "
                              + "from wg_presentations a"
                              + ", wg_screen_order b "
                              + "where a.wg_presentation_id = b.wg_presentation_id "
                              + "and a.wg_presentation_id = " + m_PRES_ID
                              ;
            m_log.debug( "mde_action_menu_request::execute_page: " + l_scrn_sql);
            m_SCRN_ID = l_exec.selectValueInt( l_scrn_sql);

            if( m_page.isDebug()) m_out.println( "<h1>l_scrn_id: " + m_SCRN_ID + "</h1>");

            String l_url_args = "&SCRN_ID=" + m_SCRN_ID;
            String l_sql = "select a.wg_screen_action_id"  // 00
                         + ", a.wg_screen_id"              // 01
                         + ", a.wg_presentation_id"        // 02
                         + ", b.action_method"             // 03
                         + ", a.link_text"                 // 04
                         + ", a.appear_on_form_seq"        // 05
                         + ", a.appear_on_grid_seq "       // 06
                         + ", a.url "                      // 07
                         + "from wg_screen_actions a "
                         + "    ,wg_actions b "
                         + "where wg_screen_id=" + m_SCRN_ID + " "
                         + "and a.active_flag = 'Y' "
                         + "and a.wg_action_id = b.wg_action_id "
                         + "order by appear_on_grid_seq";

            if( m_page.isDebug()) m_out.println( "<h4>Menu SQL</h4><p>" + l_sql + "</p>");
            wds_query l_query = l_exec.select( l_sql);
            l_exec.closeConnection();
            if( m_page.isDebug()) l_query.dump( m_out);

            //=====================================================================
            // Execute Page Rendering
            //=====================================================================
            if( m_pres != null)
            {
                m_pres.close();
                m_pres = null;
            }
            m_pres = new mde_presentation( m_page, m_PRES_ID, 0, "search_screen_seq");
            if( m_page.isDebug()) m_pres.setDebug( m_out);
            //m_out.println( "<div class=\"presentation-description\">" + m_pres.description() + "</div>");
            if( m_page.isDebug()) m_pres.dump( m_out);

            //=========================================================================
            // Prepare all of the screens in this presentation
            //=========================================================================
            Vector l_screens = m_pres.prepare_screens();

            //=========================================================================
            // Now, get the screen information.  Note that the presentation will not have
            // any screens available from the Vector returned from prepare_screens.
            // That is becuase menu screens dont have any fields associated with them
            //=========================================================================
            if( m_request.getParameter( "AID") != null)
            {
                wds_query l_results = m_pres.db().select( "select wg_screen_id "
                                                        + "from wg_screen_actions "
                                                        + "where wg_screen_action_id=" + m_page.getParameterString( "AID")
                                                        );
                if( l_results.num_rows() == 1)
                {        
                    m_scrn = new mde_screen( m_pres, 0, 0, l_results.col( 0, 0).getInt());
                    if( properties().show_page_screen_id())
                    {
                        m_out.print( "Menu <b>wg_presentation_id</b>: " + m_PRES_ID);
                        m_out.print( " <b>wg_screen_id</b>: " + m_SCRN_ID);
                        if( !m_pres.getPageParameter( "AID").equals( ""))
                        {
                            m_out.print( " <b>AID</b>: ");
                            m_out.print( m_pres.getPageParameter( "AID"));
                        }
                        m_out.println( "<br/>");
                    }
                    //m_scrn.header( m_out);
                }
            }
            else
                m_out.println( "<div class=\"screen-description\">Main Menu</div>");
            
            m_out.println( "<span class=\"menu-layout\">");
            m_out.println( "<table cellspacing=\"0\"><tr><td>");
            for( int i = 0; i < l_query.num_rows(); ++i)
            {
                if( i != 0)
                    m_out.println( "</td></tr><tr><td>");
                wds_hash l_pk = new wds_hash ();
                l_pk.add( "WG_PRESENTATION_ID", l_query.col( i, "WG_PRESENTATION_ID").getString());
                //m_out.print( "<b>url</b>: " + l_query.col( i, "URL").getString() + "</br>");
                //m_out.print( "<b>url length</b>: " + l_query.col( i, "URL").getString().length() + "</br>");
                
                if( l_query.col( i, "URL").getString().length() != 0)
                    m_out.print( "<a href=\"" + l_query.col( i, "URL").getString()
                                  + "\">"
                               + l_query.col( i, "LINK_TEXT").getString()
                               + ( properties().show_page_screen_id()
                                 ?   " - " + l_query.col( i, "WG_PRESENTATION_ID").getString()
                                   + ":" + l_query.col( i, "WG_SCREEN_ID").getString()
                                   + ":" + l_query.col( i, "WG_SCREEN_ACTION_ID").getString()
                                 : "")
                               + "</a>");
                else
                    m_out.print( "<a href=\"" + l_query.col( i, "ACTION_METHOD").getString().toLowerCase() + ".jsp"
                                  + "?I=" + l_pk.encrypt()
                                  + l_url_args
                                  + "&AID=" + l_query.col( i, "WG_SCREEN_ACTION_ID").getString()
                                  + "\">"
                               + l_query.col( i, "LINK_TEXT").getString()
                               + ( properties().show_page_screen_id()
                                 ?   " - " + l_query.col( i, "WG_PRESENTATION_ID").getString()
                                   + ":" + l_query.col( i, "WG_SCREEN_ID").getString()
                                   + ":" + l_query.col( i, "WG_SCREEN_ACTION_ID").getString()
                                 : "")
                               + "</a>");
            }
            m_out.println( "</td></tr></table>");
            m_out.println( "</span>");
        }
    }
}
