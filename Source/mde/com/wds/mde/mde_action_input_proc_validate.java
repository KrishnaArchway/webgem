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
 * This will present a form that is the input for a maintenance
 * function.  It is intended to be the web bridge to the packages
 * that execute appliaction processes.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_action_input_proc_validate
extends mde_action_base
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
    public mde_action_input_proc_validate( HttpSession          a_session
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
        m_log.debug( "mde_action_input_proc_validate::execute_page: enter");
        
        //=====================================================================
        // Get the Paramters
        //=====================================================================
        m_PRES_ID = Integer.parseInt( m_page.getParameterString( "PRES_ID"));
        m_url_args += "&PRES_ID=" + m_PRES_ID;
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP1");

        //=====================================================================
        // Execute Page Rendering
        //=====================================================================
        mde_action_item  l_action   = null;
        wds_hash         l_val_hash = null;
        m_pres = new mde_presentation( m_page, m_PRES_ID, 0);

        //=====================================================================
        // Prepare all of the screens in this presentation
        //=====================================================================
        Vector           l_screens  = m_pres.prepare_screens();

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 2: " + m_now.elapsed() + "</h4>");
        m_log.debug( "mde_action_input_proc_request::execute_page: CP4");
        m_scrn = (mde_screen)l_screens.get( 0);
        m_scrn.header( m_out);
        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"This action or action class action_add_request is intended to run with a presentation with one screen.");
        if( m_page.isDebug()) m_scrn.dump( m_out);
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP4a");

        //=====================================================================
        // Make sure this is for validation
        //=====================================================================
        //if( m_request.getParameter( "self") == null)
        //    throw new wds_form_exception( "mde_action_input_proc_validate expects the self flag to be set.");
            
        //=====================================================================
        // Excute the validation procedure
        //=====================================================================
        wds_oracle_sp l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                                               , m_scrn.validation_procedure()
                                               , Integer.parseInt( m_scrn.action_num_parms()) + 1
                                               );
        
        int l_iOutIdx = m_scrn.get_proc_cur_filled( new wds_hash( m_request), l_sp, "");
        if( m_page.isDebug()) m_out.println( "<h1>CP 1: " + l_iOutIdx + "</h1>");
        if( m_page.isDebug()) l_sp.dump( m_out);
        l_sp.execute();
        if( m_page.isDebug()) l_sp.dump( m_out);
        if( m_page.isDebug()) m_out.println( "<h1>CP 2</h1>");
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP6");

        int    l_sqlcode = l_sp.getOutInt(    l_iOutIdx);
        if( m_page.isDebug()) m_out.println( "<h1>CP 3: " + l_sqlcode + "</h1>");
        String l_sqlerrm = l_sp.getOutString( l_iOutIdx + 1);
        if( m_page.isDebug()) m_out.println( "<h1>CP 4: " + l_sqlerrm + "</h1>");

        wds_query l_value_hash = l_sp.getQuery();
        l_sp.closeStmt();
        if( m_page.isDebug()) l_value_hash.dump( m_out);
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP7");

        //=====================================================================
        // Encode which values need to be handled
        //=====================================================================
        wds_hash l_on_off_vals = new wds_hash ();
        for( int i = 0; i < l_value_hash.num_rows(); ++i)
            l_on_off_vals.add( l_value_hash.col( i, 0).getString().toUpperCase()
                             , l_value_hash.col( i, 2).getString());
        String l_on_off_packed = l_on_off_vals.pack();
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP10");

        l_val_hash = new wds_hash( l_value_hash);
        
        if( m_page.isDebug()) m_pres.dump( m_out);
        if( m_page.isDebug()) m_pres.setDebug( m_out);
        l_screens = m_pres.prepare_screens();
        if( l_screens.size() != 1)
            throw new mde_form_exception ( m_scrn,"(2) This action or action class action_add_request is intended to run with a presentation with one screen.");
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP12");

        //=====================================================================
        // Create the second form.
        //=====================================================================
        //m_page.session().addBreadcrumb( "PRQ" + m_page.getParameterString( "AID")
        //                              , m_scrn.description()
        //                              , m_page.return_this_page( m_url_args));
        //if( m_page.isDebug()) m_page.session().xmlTXHtml( m_out);
        //m_page.writeSession();
        
        mde_actions l_page_actions = m_scrn.get_page_actions();
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP13");
        
        wds_form l_form = new wds_form ( m_out, f_default_form_name, "action_parameters_proc_response.jsp");
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP13b");
        
        mde_actions     l_actions = new mde_actions( m_pres, m_page.getParameterInt( "AID"));
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP13c");
        l_action  = l_actions.get_action_item( 0);
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP13d");
        l_form.setSubmitButtonText( l_action.action_button_text());
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP13e");
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP14");

        // This loads only the values where SHOW_FLAG = 'Y'        
        //wds_hash l_val_hash = new wds_hash();
        //for( int i = 0; i < l_value_hash.num_rows(); ++i)
        //    l_val_hash.add( l_value_hash.col( i, 0).getString().toUpperCase()
        //                  , l_value_hash.col( i, 1).isNull()
        //                    ? ""
        //                    : ( l_value_hash.col( i, 2).equals( "Y")
        //                      ? l_value_hash.col( i, 1).getString()
        //                      : ""));
        
        //debug( "mde_action_input_proc_validate::execute_page: CP14");
        //if( m_request.getParameter( "self") == null)
        //{
            m_log.debug( "mde_action_input_proc_validate::execute_page: CP14a");
            l_val_hash.add( "self", "Y"); // Fool the load_form function into thinking that
                                          // this is a page reload.
            m_log.debug( "mde_action_input_proc_validate::execute_page: CP14b");
        //}
        //debug( "mde_action_input_proc_validate::execute_page: CP15");

        if( m_page.isDebug()) m_out.println( "<h4>Val Hash</h4>");
        if( m_page.isDebug()) l_val_hash.dump( m_out);
        
        String l_prefix = "";
        m_scrn.load_form( m_page.session() // a_session
                        , l_form           // a_form
                        , ""               // a_pks
                        , l_prefix         // a_prefix
                        , false            // a_bForceWriteable
                        , false            // a_bForceReadOnly
                        , l_val_hash       // a_request
                        , ""               // a_filterSeq
                        , null             // a_vals
                        , 0                // a_row
                        , null             // a_filter
                        , null             // a_fks
                        , null             // a_fks2
                        );
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP16");
        l_form.add( new wds_transparent( l_form, "ACTION_PROCEDURE", wds_utils.encrypt( m_scrn.action_procedure())));
        l_form.add( new wds_transparent( l_form, "ACTION_NUM_PARMS", m_scrn.action_num_parms()));
        //l_form.add( new wds_transparent( l_form, "R", m_page.pass_return_page()));
        l_form.add( new wds_transparent( l_form, "AID", m_page.getParameterString( "AID")));
        
        l_form.add( new wds_transparent( l_form, "ONOFF", l_on_off_packed));
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP17");
        
        //if( m_page.isDebug()) m_out.println( "<h4>making hidden values</h4>");
        
        //for( int i = 0; i < l_value_hash.num_rows(); ++i)
        m_log.debug( "mde_action_input_proc_validate::execute_page: l_on_off_packed: " + l_on_off_packed);
        Enumeration l_enum = l_val_hash.keys();
        while( l_enum.hasMoreElements())
        {
            m_log.debug( "mde_action_input_proc_validate::execute_page: CP18");
            String  l_field_name = (String)l_enum.nextElement();
            m_log.debug( "mde_action_input_proc_validate::execute_page: l_field_name: " + l_field_name);
            boolean l_bOn        = (l_on_off_packed.indexOf( l_field_name + "=Y") != -1);
            //if( m_page.isDebug()) m_out.println( "<b>Checking " 
            //                                    + l_value_hash.col( i, 0).getString() 
            //                                    + " [ "
            //                                    + i
            //                                    + "]"
            //                                    + "</b> val: " 
            //                                    + l_value_hash.col( i, 2).getString()
            //                                    + " evals as " 
            //                                    + l_value_hash.col( i, 2).getString().equals( "N") + "</br>"
            //                                    );
            if( !l_bOn) // l_value_hash.col( i, 2).getString().equals( "N"))
            {
                m_log.debug( "mde_action_input_proc_validate::execute_page: CP19");
                //if( m_page.isDebug()) m_out.println( "making hidden: " + l_value_hash.col( i, 0).getString() + "</br>");
                wds_element l_element = l_form.get_element( l_field_name); // l_value_hash.col( i, 0).getString().toUpperCase());
                //if( l_element == null)
                //    throw new mde_form_exception ( m_scrn,"** UNEXPECTED: Could not find element to make hidden: " + l_field_name); // l_value_hash.col( i, 0).getString().toUpperCase());
                if( l_element != null)
                    l_element.MakeHidden();
            }
        }        
        
        //m_out.println( "<div class=\"breadcrumb-links\">");
        //m_out.println( "<a href=\"" + wds_utils.decrypt( m_page.pass_return_page()) + "\">Back</a>");
        //m_out.println( "</div>");
        
        l_page_actions.generate_html( m_out
                                    , m_page
                                    , m_PRES_ID
                                    , ""
                                    );
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP20");
        
        l_form.render_all();
        m_log.debug( "mde_action_input_proc_validate::execute_page: CP21");
        
        if( m_page.isDebug()) m_out.println( "<h4>Timestamp Final: " + m_now.elapsed() + "</h4>");
    }
}
