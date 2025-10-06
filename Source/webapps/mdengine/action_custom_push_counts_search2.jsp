<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<script >
<!--
var l_bSubmitOK = true;
function recomputeTotals( p_form)
{
    dalert( 'recomputeTotals: enter"');
    dalert( 'recomputeTotals: num cols: ' + parseInt( p_form.NUM_COLS.value));
    var l_iCol = 0;
    for( l_iCol = 0; l_iCol < parseInt( p_form.NUM_COLS.value) - 4; ++l_iCol)
    {
        var l_iColTotal = 0;
        var l_iCurrentRow = 1;
        while( typeof( p_form[ ('V_VAL_' + l_iCol + '_' + l_iCurrentRow)]) != 'undefined')
        {
            l_iColTotal += parseInt( p_form[ ('V_VAL_' + l_iCol + '_' + l_iCurrentRow)].value);
            l_iCurrentRow++;
        }
        dalert( 'recomputeTotals: l_iColTotal[ ' + l_iCol + '] ' + l_iColTotal);
        p_form[ 'S_SUMMARY_1_' + l_iCol].value = l_iColTotal;
        p_form[ 'S_SUMMARY_3_' + l_iCol].value = parseInt( p_form[ 'S_SUMMARY_2_' + l_iCol].value) - l_iColTotal;
    }
}
 
function IntegerBlurred( p_elem)
{
    if( p_elem.value.length == 0)
    {
        alert( 'You cannot leave this integer blank.\r\nIt will be changed to zero\r\n\r\nRe-enter a number');
        p_elem.value = '0';
        p_elem.focus()
        p_elem.select()
        return false;
    }
    if( !isNumeric( p_elem.value))
    {
        alert( 'This is not an integer value.\r\nIt will be changed to zero\r\n\r\nRe-enter a number');
        p_elem.value = '0';
        p_elem.focus()
        p_elem.select()
        return false;
    }

    return true;
}
-->
</script>
<%
String l_client         = "1";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp_header = null;
wds_oracle_sp   l_sp_body   = null;
wds_oracle_sp   l_sp_qoh    = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Push Order - Ship-To Page</div>");
    
    //=========================================================================
    // Create the form element on top
    //=========================================================================
    wds_form l_form = new wds_form (l_out, "f1", "action_custom_push_counts_search2_p.jsp");
    wds_hash l_parms = null;
    if( l_page.parameterExists( "I"))
    {
        l_parms = new wds_hash (l_page.getParameterString( "I"));
        if( l_page.isDebug()) l_parms.dump( l_out);
    }
    String l_im_push_request_id = l_parms == null
                                ? l_page.getParameterString( "IM_PUSH_REQUEST_ID")
                                : l_parms.get( "IM_PUSH_REQUEST_ID")
                                ;

    wds_query l_push_qry = l_db.db().select( "SELECT push_description "
                                           + " FROM  im_push_requests "
                                           + " WHERE im_push_request_id = " + l_im_push_request_id);

    String l_push_descr = "";
    if( l_push_qry.num_rows() == 1)    
        l_push_descr = l_push_qry.col( 0, 0).getString();

    l_form.add( new wds_text( l_form, true, "Push Name", "push_description", l_push_descr, true, 40));
    l_form.setSubmitButtonText( "");
    l_form.render_all();

    //=========================================================================
    // Get the headers for the matrix
    //=========================================================================
    l_sp_header = new wds_oracle_sp (l_db.get_base_connection() //l_sb is the custom page
                                    , "frmGMPushOrderCounts.GET_SHIP_TO_COUNT_HEADERS" // name of procedure
                                    , 4 // number of parameters for procedure
                                    );
    
    l_sp_header.setInt(Integer.parseInt(l_im_push_request_id));
    l_sp_header.setOutCursor();  // p_ship_to_header_rec, a ref-cursor
    int l_sqlcode_idx_head = l_sp_header.setOutInt();  //p_return_code
    int l_sqlmsg_head = l_sp_header.setOutString(); //p_return_value
    if( l_page.isDebug()) l_sp_header.dump( l_out);
    l_sp_header.execute();
    int  l_sqlcode = l_sp_header.getOutInt( l_sqlcode_idx_head);
    if( l_sqlcode != 0)
        throw new wds_matrix_exception( "frmGMPushOrderCounts.GET_SHIP_TO_COUNT_HEADERS returns error: " 
                                      + l_sqlcode 
                                      + ": "
                                      + l_sp_header.getOutString( l_sqlmsg_head));

    wds_query l_sp_header_qry = l_sp_header.getQuery();
    if( l_page.isDebug()) l_sp_header_qry.dump( l_out);
    
    //=========================================================================
    // Get the Data Matrix
    //=========================================================================
    l_sp_body = new wds_oracle_sp (l_db.get_base_connection() //l_sb is the custom page
                                  , "frmGMPushOrderCOunts.GET_SHIP_TO_COUNTS_SCREEN1" // name of procedure
                                  , 4 // number of parameters for procedure
                                  );
    l_sp_body.setInt(Integer.parseInt(l_im_push_request_id));
    l_sp_body.setOutCursor();  // p_ship_to_counts_rec, a ref-cursor
    int l_sqlcode_idx = l_sp_body.setOutInt();  //p_return_code
    int l_sqlmsg = l_sp_body.setOutString(); //p_return_value
    l_sp_body.execute();
    l_sqlcode = l_sp_body.getOutInt( l_sqlcode_idx_head);
    if( l_sqlcode != 0)
        throw new wds_matrix_exception( "frmGMPushOrderCounts.GET_SHIP_TO_COUNT_HEADERS returns error: " 
                                      + l_sqlcode 
                                      + ": "
                                      + l_sp_body.getOutString( l_sqlmsg_head));
    if( l_page.isDebug()) l_sp_body.dump( l_out);
    wds_query l_sp_body_qry = l_sp_body.getQuery();
    if( l_page.isDebug()) l_sp_body_qry.dump( l_out);

    //=========================================================================
    // Get the Totals Matrix
    //=========================================================================
    l_sp_qoh = new wds_oracle_sp (l_db.get_base_connection() //l_db is the custom page
                                    , "frmGMPushOrderCounts.GET_SHIP_TO_COUNT_QOH1" // name of procedure
                                    , 4 // number of parameters for procedure
                                    );
    
    l_sp_qoh.setInt(Integer.parseInt(l_im_push_request_id));
    l_sp_qoh.setOutCursor();  // p_ship_to_qoh_rec, a ref-cursor
    int l_sqlcode_idx_qoh = l_sp_qoh.setOutInt();  //p_return_code
    int l_sqlmsg_qoh = l_sp_qoh.setOutString(); //p_return_value
    if( l_page.isDebug()) l_out.println("<!-- " + l_sp_qoh.exec_str() + "-->");
    l_sp_qoh.execute();
    l_sqlcode = l_sp_qoh.getOutInt( l_sqlcode_idx_head);
    if( l_sqlcode != 0)
        throw new wds_matrix_exception( "frmGMPushOrderCounts.GET_SHIP_TO_COUNT_HEADERS returns error: " 
                                      + l_sqlcode 
                                      + ": "
                                      + l_sp_qoh.getOutString( l_sqlmsg_head));
    if( l_page.isDebug()) l_sp_qoh.dump( l_out);
    wds_query l_sp_qoh_qry = l_sp_qoh.getQuery();
    if( l_page.isDebug()) l_sp_qoh_qry.dump( l_out);

    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());

    //=========================================================================
    // Now create an XML document that has all three wds_query objects embedde
    // as follows:
    //
    // <psh_order_ship>
    //     <header>
    //         <wds_xml_query>...</wds_xml_query>
    //     </header>
    //     <body>
    //         <wds_xml_query>...</wds_xml_query>
    //     </body>
    //     <qoh>
    //         <wds_xml_query>...</wds_xml_query>
    //     </qoh>
    // </psh_order_ship>
    //=========================================================================
    wds_xml_query l_sp_header_xml_qry = new wds_xml_query (l_sp_header_qry);
    wds_xml_doc   l_sp_header_doc     = l_sp_header_xml_qry.get_wds_xml_doc();
    //l_sp_header_doc.htmlXmlOut( l_out);

    wds_xml_query l_sp_body_xml_qry   = new wds_xml_query (l_sp_body_qry);
    wds_xml_doc   l_sp_body_doc       = l_sp_body_xml_qry.get_wds_xml_doc();
    //l_sp_body_doc.htmlXmlOut( l_out);

    wds_xml_query l_sp_qoh_xml_qry    = new wds_xml_query (l_sp_qoh_qry);
    wds_xml_doc   l_sp_qoh_doc        = l_sp_qoh_xml_qry.get_wds_xml_doc();
    //l_sp_qoh_doc.htmlXmlOut( l_out);
    
    //=========================================================================
    // Create a new document
    //=========================================================================
    wds_stream l_doc_str = new wds_sstream ();    
    l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><psh_order_ship/>");
    wds_xml_doc l_composite = new wds_xml_doc( l_doc_str);
    Element l_new_root = l_composite.getDocumentElement();
    l_new_root.setAttribute( "IM_PUSH_REQUEST_ID", l_im_push_request_id);

    //=========================================================================
    // Create a copy of the body query for input
    //=========================================================================
    Element l_query_node = l_composite.createElement( "header");
    Element l_query1 = (Element)l_composite.importNode( (Node)l_sp_header_doc.getDocumentElement(), true);
    l_query_node.appendChild( l_query1);
    l_new_root.appendChild( l_query_node);

    //=========================================================================
    // Create a copy of the header query for input
    //=========================================================================
    l_query_node = l_composite.createElement( "body");
    l_query1 = (Element)l_composite.importNode( (Node)l_sp_body_doc.getDocumentElement(), true);
    l_query_node.appendChild( l_query1);
    l_new_root.appendChild( l_query_node);

    //=========================================================================
    // Create a copy of the qoh query for input
    //=========================================================================
    l_query_node = l_composite.createElement( "qoh");
    l_query1 = (Element)l_composite.importNode( (Node)l_sp_qoh_doc.getDocumentElement(), true);
    l_query_node.appendChild( l_query1);
    l_new_root.appendChild( l_query_node);

    //=========================================================================
    // Create a totaled summary of the qoh query for input
    //=========================================================================
    wds_stream l_doc_str2 = new wds_sstream ();    
    l_doc_str2.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><qoh_summary/>");
    wds_xml_doc l_summary        = new wds_xml_doc( l_doc_str2);
    Element l_summary_root       = l_summary.getDocumentElement();
    Element l_totals_to_ship     = l_summary.createElement( "row");
    l_totals_to_ship.setAttribute( "display", "Totals To Ship");
    l_summary_root.appendChild( l_totals_to_ship);
    Element l_quantity_available = l_summary.createElement( "row");
    l_quantity_available.setAttribute( "display", "Quantity Available");
    l_summary_root.appendChild( l_quantity_available);
    Element l_remaining_quantity = l_summary.createElement( "row");
    l_remaining_quantity.setAttribute( "display", "Remaining Quantity");
    l_summary_root.appendChild( l_remaining_quantity);
    for( int l_col = 4; l_col < l_sp_body_qry.num_cols(); ++l_col)
    {
        //=====================================================================
        // Add the totals element
        //=====================================================================
        int l_iTotal = 0;
        for( int l_row = 0; l_row < l_sp_body_qry.num_rows(); ++l_row)
            l_iTotal += l_sp_body_qry.col( l_row, l_col).getInt();
        Element l_totals_to_ship_element = l_summary.createElement( "val");
        Text l_totals_to_ship_text = l_summary.createTextNode( "" + l_iTotal);
        l_totals_to_ship_element.appendChild( l_totals_to_ship_text);
        l_totals_to_ship.appendChild( l_totals_to_ship_element);

        //=====================================================================
        // The return quantity avaialbe in the l_sp_qoh_qry matrix
        //=====================================================================
        Element l_quantity_available_element = l_summary.createElement( "val");
        Text l_quantity_available_text = l_summary.createTextNode( l_sp_qoh_qry.col( l_col - 4, 0).getString());
        l_quantity_available_element.appendChild( l_quantity_available_text);
        l_quantity_available.appendChild( l_quantity_available_element);

        //=====================================================================
        // The return quantity avaialbe in the l_sp_qoh_qry matrix
        //=====================================================================
        Element l_remaining_quantity_element = l_summary.createElement( "val");
        Text l_remaining_quantity_text = l_summary.createTextNode( "" + (l_sp_qoh_qry.col( l_col - 4, 0).getInt() - l_iTotal));
        l_remaining_quantity_element.appendChild( l_remaining_quantity_text);
        l_remaining_quantity.appendChild( l_remaining_quantity_element);
    }
    l_query1 = (Element)l_composite.importNode( (Node)l_summary.getDocumentElement(), true);
    l_new_root.appendChild( l_query1);

    if( l_page.isDebug()) l_composite.htmlXmlOut( l_out);

    if( l_page.isDebug()) l_out.println( "<h1>Transforming Page</h1>");
    l_composite.transform( l_page.properties().http_base() + "/xlt/action_custom_push_counts_search2.xlt", l_out.getWriter());
    if( l_page.isDebug()) l_out.println( "<h1>Transformed Page</h1>");
        
    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_matrix_exception e)
{
    //=========================================================================
    // This will trap any of the matrix and vector functions used in loading
    // the form.
    //=========================================================================
    String l_errMsg = e.getMessage();
    l_out.println( "<div class=\"known-exception-text\">");
    if( l_errMsg.indexOf( "|") != -1)
    {
        Vector l_messages = wds_utils.split( l_errMsg, "|");
        l_out.println( "<ul>");
        for( int i = 0; i < l_messages.size(); ++i)
            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
        l_out.println( "</ul>");
        
    }
    else
        l_out.println( l_errMsg);
    l_out.println( "</div>");

    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    l_out.add_skin();
}
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    wds_html_page.clientSideTimedRedirect( l_out, mde_action_base.m_logon_page, 2);
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h2>wds_xml_session_exception</h2>");
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    l_out.add_skin();
}
catch( Exception e)
{
    l_out.println( "<h2>System Error</h2>");
    l_out.println( "<div class=\"known-exception-text\">"
                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                 + "</div>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    l_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
}
finally
{
    if( l_sp_qoh != null)
        l_sp_qoh.closeStmt();
    if( l_sp_body != null)
        l_sp_body.closeStmt();
    if( l_sp_header != null)
        l_sp_header.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
