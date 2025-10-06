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
public class mde_action_aol_manual_ord_search
extends mde_action_aol_manual_ord_base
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
    public mde_action_aol_manual_ord_search( HttpSession          a_session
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
    
    //private wds_xml_doc create_composite_doc( wds_query a_errors
    //                                        , wds_query a_data)
    //throws wds_stream_exception
    //, ParserConfigurationException
    //, wds_xml_exception
    //, wds_xml_session_parm_exception
    //, SAXException
    //, SQLException
    //, IOException
    //, wds_properties_exception
    //{
    //    //=====================================================================
    //    // New Root for document
    //    //=====================================================================
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 101: " + m_now.elapsed() + "</h4>");
    //    wds_stream l_doc_str    = new wds_sstream ();
    //    l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><manual_orders_page_data/>");
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 102: " + m_now.elapsed() + "</h4>");
    //    wds_xml_doc l_composite = new wds_xml_doc( l_doc_str);
    //    Element l_new_root      = l_composite.getDocumentElement();
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 103: " + m_now.elapsed() + "</h4>");
    //    l_new_root.setAttribute( "debug",      (m_page.isDebug() ? "1" : "0"));
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 105: " + m_now.elapsed() + "</h4>");
    //    
    //    //=====================================================================
    //    // Create a copy of the SKUs displayed on this page.
    //    //=====================================================================
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8a: " + m_now.elapsed() + "</h4>");
    //    wds_xml_query l_xml_errors = new wds_xml_query (a_errors);
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8b: " + m_now.elapsed() + "</h4>");
    //    add_xml_query( l_new_root, "errors", l_xml_errors, l_composite, 0);
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 8c: " + m_now.elapsed() + "</h4>");
    //    
    //    //=====================================================================
    //    // Create a copy of the child attributes for input
    //    //=====================================================================
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9a: " + m_now.elapsed() + "</h4>");
    //    wds_xml_query l_xml_data = new wds_xml_query (a_data);
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9b: " + m_now.elapsed() + "</h4>");
    //    add_xml_query( l_new_root, "data", l_xml_data, l_composite, 0);
    //    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9c: " + m_now.elapsed() + "</h4>");
    //    
    //    if( m_page.isDebug()) l_composite.dump( m_out, "Composit XML Document");
    //    
    //    return l_composite;
    //}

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
        Exception l_main_exception = null;
        try
        {
            m_log.debug( "mde_action_aol_manual_ord_search::execute_page (begin).");
            m_out.print( "<script language=\"JavaScript\" src=\"csjs/attr_criteria.js\"></script>");
            
            boolean l_bFirstTimeOnPage = !m_page.parameterExists( "PARTNER_ID");
            boolean l_bReloadingPage   = m_page.parameterExists( "PARTNER_ID");

            insertModuleUsage();
            if( m_page.isDebug()) m_out.println( "<h3>removedCachedQueries( " + (m_page.parameterExists( "WG_PRESENTATION_ID")
                                                                               ? "true"
                                                                               : "false"
                                                                               )
                                                                             + ")</h3>");
            removedCachedQueries( true);
            
            //=========================================================================
            // Some Initialization
            //=========================================================================
            String l_partner_id       = "0";
            String l_carrier_id       = "0";
            String l_detailer_store   = "0";
            String l_sort_by          = "0";
            String l_shipment_type_id = "0";

            String l_onChange2 = "onChange=\"dalert('xb1'); "
                               + "document.pstmain.action = 'action_custom_aol_manual_ord.jsp?self=Y'; "
                               + "dalert('xb2'); "
          					   + "processmain( document.main, true); "
                               + "dalert('xb3'); "
                               + "\""
        					   ;

            //=================================================================
            // Screen Title
            //=================================================================
            m_out.println( "<div class=\"screen-description\">AOL Manual Order</div>");

            //=================================================================
            // Get the Drop Down List Vectors
            //=================================================================
            Vector l_partner_lov    = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLInactiveShipment.partner_lov");
            Vector l_states_lov     = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLUpdateStoreProfAttrCmn.states_lov");
            Vector l_carrier_lov    = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmMetaAOLManualOrd.carrier_lov");
            if( l_bReloadingPage)
            {
                l_carrier_id = m_page.getParameterString( "CARRIER_ID");
            }
            else if( l_bFirstTimeOnPage)
            {
                l_partner_id       = ((wds_ro_pair)(l_partner_lov.get( 0))).first();
                l_carrier_id       = ((wds_ro_pair)(l_carrier_lov.get( 0))).first();
                l_detailer_store   = "STORE";
                l_sort_by          = "STORE";
            }
            if( m_page.isDebug()) m_out.println( "<h3>Calling frmMetaAOLManualOrd.shipment_lov with l_carrier_id: " + l_carrier_id);
            Vector l_shipment_lov   = wds_oracle_sp.get_dd_1( m_db.get_base_connection(), "frmMetaAOLManualOrd.shipment_lov", l_carrier_id);
            if( l_bReloadingPage)
                l_shipment_type_id = m_page.getParameterString( "SHIPMENT_TYPE_ID");
            else if( l_bFirstTimeOnPage)
                l_shipment_type_id = ((wds_ro_pair)(l_shipment_lov.get( 0))).first();
            Vector l_attributes_lov = wds_oracle_sp.get_dd_0( m_db.get_base_connection(), "frmAOLUpdateStoreProfAttrCmn.attributes_lov");
            Vector l_dtlstr_lov     = new Vector ();
            l_dtlstr_lov.add( new wds_ro_pair( "STORE",    "STORE"));
            l_dtlstr_lov.add( new wds_ro_pair( "DETAILER", "DETAILER"));
            Vector l_sort_lov       = new Vector ();
            l_sort_lov.add( new wds_ro_pair( "RANKING", "RANKING"));
            l_sort_lov.add( new wds_ro_pair( "STORE",   "STORE"));
            l_sort_lov.add( new wds_ro_pair( "STATE",   "STATE"));

            //=========================================================================
            // Create the Multiform / Form variables
            //=========================================================================
            wds_multi_form l_multi_form = new wds_multi_form (m_out, "main", "action_custom_aol_manual_ord_p.jsp");
            wds_form       l_main_form  = l_multi_form.main_form();
            wds_form       l_form       = l_multi_form.push_form( "f2");

            //=========================================================================
            // Create the Upper Form.
            //=========================================================================
            wds_element   l_e = null;
            if( m_page.isDebug()) m_out.print( "<h3>CP0c</h3>");

            l_multi_form.add( l_e = new wds_sel_query(   l_form, false, "Partner",                    "partner_id",        l_partner_id,       true,  l_partner_lov));
            l_multi_form.add(       new wds_sel_query(   l_form, false, "State",                      "state_id",          "",                 false, l_states_lov));
            l_multi_form.add( l_e = new wds_sel_query(   l_form, false, "Carrier",                    "carrier_id",        l_carrier_id,       true,  l_carrier_lov));
            l_e.setMoreAttrib( l_onChange2);
            l_multi_form.add(       new wds_sel_query(   l_form, false, "Shipment Type",              "shipment_type_id",  l_shipment_type_id, true,  l_shipment_lov));
            l_multi_form.add(       new wds_sel_query(   l_form, false, "Detailer / Store",           "detailer_store",    l_detailer_store,   true,  l_dtlstr_lov));
            l_multi_form.add(       new wds_sel_query(   l_form, false, "Sort By",                    "sort_by",           l_sort_by,          true,  l_sort_lov));
            l_multi_form.add( l_e = new wds_date_future( l_form, false, "In Store Date",              "in_store_date",     "",                 true));
            l_e.setAppend();
            l_multi_form.add(       new wds_checkbox(    l_form, false, "Include Against Opt Limits", "aginst_op_limits",  "",                 true));
            
            //=========================================================================
            // Hidden Variables
            //=========================================================================
            
            //=========================================================================
            // Load Form
            //=========================================================================
            if(    (m_page.parameterExists( wds_form_aol_attr_criteria.g_criteria_set))
                || (m_page.parameterExists( "back")))
                l_form.load_request( m_request);
            
            //=========================================================================
            // Render Form
            //=========================================================================
            l_multi_form.render_all();

            //=========================================================================
            // The middle Matrix
            //=========================================================================
            Vector l_skus = new Vector ();
            if( m_page.isDebug()) m_out.println( "<h3>Is Self"
                                               + ( m_page.parameterExists( "self")
                                                 ? "true"
                                                 : "false")
                                               + "</h3>"
                                               );
            if( m_page.parameterExists( "self"))
            {
                if( m_page.isDebug()) m_out.println( "<h3>Checking Stock Numbers</h3>");
                int l_iCount = 0;
                while(    (m_page.parameterExists( "V_STOCK_NUMBER_" + l_iCount))
                       && (!m_page.getParameterString( "V_STOCK_NUMBER_" + l_iCount).equals( "")))
                {
                    if( m_page.isDebug()) m_out.println( "Parameter Exists.  Value: " + m_page.getParameterString( "V_STOCK_NUMBER_" + l_iCount) + "</br>");
                    l_skus.add( m_page.getParameterString( "V_STOCK_NUMBER_" + l_iCount));
                    l_iCount++;
                }
            }
            
            m_sp1 = new wds_oracle_sp ( m_db.get_base_connection()
                                      , "frmMetaAOLManualOrd.get_screen_data"
                                      , 5);
            m_sp1.setArray( l_skus);
            int l_iIdxErrs = m_sp1.setOutCursor();
            int l_iIdxData = m_sp1.setOutCursor();
            int l_iIdxCode = m_sp1.setOutInt();
            int l_iIdxErrm = m_sp1.setOutString();
        
            if( m_page.isDebug()) m_sp1.dump( m_out);
            m_sp1.execute();
            if( m_page.isDebug()) m_sp1.dump( m_out);
        
            if( m_page.isDebug()) m_out.println( "<h2>SQL Returns (" 
                                               + m_sp1.getOutInt( l_iIdxCode)
                                               + "|"
                                               + m_sp1.getOutString( l_iIdxErrm)
                                               + ")"
                                               );

            if( m_sp1.getOutInt( l_iIdxCode) != 0)
                throw new wds_form_exception ("** UNEXPECTED: Error in frmAOLOrder.get_screen_data: " + m_sp1.getOutString( l_iIdxErrm));

            wds_query l_errors = m_sp1.getQuery( 0, 0, l_iIdxErrs);
            wds_query l_data   = m_sp1.getQuery( 0, 0, l_iIdxData);
            
            if( m_page.isDebug())
            {
                m_out.println( "<h2>l_errors</h2>");
                l_errors.dump( m_out);
                m_out.println( "<h2>l_data</h2>");
                l_data.dump( m_out);
            }
            
            //wds_xml_doc l_composite = create_composite_doc( l_errors, l_data);
            //if( m_page.isDebug()) l_composite.dump( m_out);
            
            //=========================================================================
            // Show the error matrix
            //=========================================================================
            if( l_errors.num_rows() > 0)
            {
                wds_xml_query l_xml_errors = new wds_xml_query (l_errors);
                wds_xml_doc   l_doc_errors = l_xml_errors.get_wds_xml_doc();
                if( m_page.isDebug()) l_xml_errors.dump( m_out, "l_xml_errors");
                
                l_doc_errors.transform( wds_properties.GetProperties().http_base() + "/xlt/error_table.xlt", m_out.getWriter());
            }
                            
            //=========================================================================
            // Render a Form.
            //=========================================================================
            if( m_page.isDebug()) m_out.println( "<h3>CP0c</h3>");
            wds_form       l_matrix_form = l_multi_form.push_form( "f3");
            l_matrix_form.setNet47Compatible( false);
            Vector         l_form_cols   = new Vector();
            l_form_cols.add( "stock_number");
            l_form_cols.add( "description");
            l_form_cols.add( "uofm");
            l_form_cols.add( "profile_qty");
            l_form_cols.add( "fixed_qty");
            l_form_cols.add( "tmp");
            wds_query      l_form_cells  = new wds_query( l_form_cols, l_data.num_rows());
            if( m_page.isDebug()) l_form_cells.dump( m_out);
            for( int i = 0; i < l_data.num_rows(); ++i)
            {
                l_form_cells.col( i, 0).changeValue( l_data.col( i, 0).getString());
                l_form_cells.col( i, 1).changeValue( l_data.col( i, 1).getString());
                l_form_cells.col( i, 2).changeValue( l_data.col( i, 2).getString());
                if( !l_data.col( i, 0).getString().equals( ""))
                {
                l_form_cells.col( i, 3).changeValue( m_page.getParameterString( "V_PROFILE_QTY_" + i));
                l_form_cells.col( i, 4).changeValue( m_page.getParameterString( "V_FIXED_QTY_"   + i));
                }
                else
                {
                l_form_cells.col( i, 3).changeValue( "N");
                }

                String l_tmp_element = "V_TMP_SN_" + i;                
                String l_onChange1 = "onBlur=\"if( document.pstf3." + l_tmp_element + ".value != this.value) { dalert('xb1'); "
                                   + "document.pstmain.action = 'action_custom_aol_manual_ord.jsp?self=Y'; "
                                   + "dalert('xb2'); "
              					   + "processmain(document.main, true); "
                                   + "dalert('xb3'); "
                                   + "}\" "
                                   + "onFocus=\"document.pstf3." + l_tmp_element + ".value = this.value; "
                                   + "\" "
            					   ;
                wds_srch_base l_sb = null;
                l_multi_form.add( l_sb = new wds_srch_text( l_matrix_form, false, "Stock Number",      "V_STOCK_NUMBER_" + i, l_form_cells.col( i, 0).getString(), false, 14
                                                          , "392"
                                                          , "662"
                                                          , ""
                                                          , "CLIENT"
                                                          ));
                l_sb.setMoreAttrib( l_onChange1);
                l_multi_form.add(        new wds_text(      l_matrix_form, true,  "Description",       "V_DESCRIPTION_"  + i, l_form_cells.col( i, 1).getString(), false, 60));
                l_multi_form.add(        new wds_float(     l_matrix_form, true,  "Unit of Measure",   "V_UOFM_"         + i, l_form_cells.col( i, 2).getString(), false, 10, 20));
                l_multi_form.add(        new wds_checkbox(  l_matrix_form, false, "Ship Profile Qty.", "V_PROFILE_QTY_"  + i, l_form_cells.col( i, 3).getString(), false));
                l_multi_form.add(        new wds_int(       l_matrix_form, false, "Fixed Qty.",        "V_FIXED_QTY_"    + i, l_form_cells.col( i, 4).getString(), false, 12));
                l_multi_form.add(        new wds_hidden(    l_matrix_form, l_tmp_element, ""));
            }
            
            if( m_page.isDebug())
            {
                m_out.println( "<h2>l_form_cells</h2>");
                l_form_cells.dump( m_out);
            }

            if( m_page.isDebug()) m_out.println( "<h3>CP0e</h3>");
            l_multi_form.add( new wds_hidden( l_matrix_form, "CLIENT", "195"));
            l_multi_form.render_all( l_form_cells, l_form_cols.size());
            if( m_page.isDebug()) m_out.println( "<h3>CP0f</h3>");
            
            //=========================================================================
            // The Criteria Form Widget
            //=========================================================================
            if( m_page.isDebug()) m_out.print( "<h3>CP22</h3>");
            wds_form_aol_attr_criteria l_criteria = new wds_form_aol_attr_criteria( m_out, "attr_criteria", "", l_attributes_lov
                                                                                  , m_page
                                                                                  , m_db.get_base_connection()
                                                                                  , m_request
                                                                                  , m_out.getWriter()
                                                                                  , l_multi_form
                                                                                  , "action_custom_aol_manual_ord.jsp"
                                                                                  );
            l_criteria.set_cache_prefix( g_page_appender);
            l_multi_form.push_form( l_criteria);
            l_criteria.create();
            
            //=========================================================================
            // Render the page.
            //=========================================================================
            l_multi_form.render_all();

            //=========================================================================
            // Render the main form.
            //=========================================================================
            l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit"));
            l_main_form.addButton( "reset" ,  "Reset",               "", "", "location.href = '?reset=Y';");
            l_main_form.addButton( "exit",	  "Back",                "", "", "location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
            l_main_form.addButton( "submit" , "Query Stock Numbers", "", "");

            l_main_form.m_table_class = "form-table-hide";

            if( m_page.isDebug()) m_out.println( "<h4>render_main</h4>");
            l_multi_form.render_main();

            ////=========================================================================
            //// Close the page up
            ////=========================================================================
            ////wds_htmlstream l_hstr = new wds_htmlstream ();
            ////l_hstr.print( m_out.str());
            ////m_out.print( l_hstr.str());
        }
        catch( Exception e)
        { l_main_exception = e; }
        finally
        {
            if( m_sp1 != null)
                m_sp1.closeStmt();
        }
        if( l_main_exception != null)
            throw new wds_form_exception (l_main_exception.getMessage());
    }
    
    private wds_oracle_sp     m_sp1 = null;
}
