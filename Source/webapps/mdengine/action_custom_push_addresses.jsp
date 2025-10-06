<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<%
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
    wds_xml_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);


    //=========================================================================
    // Get the driving parameter...
    //=========================================================================
    String l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID"));

    //=========================================================================
    // Create the form element on top
    //=========================================================================
    wds_form l_form = new wds_form (l_out, "f1", "action_custom_push_addresses_p.jsp");
    wds_query l_job_name_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                         , "frmPushOrdersAddresses.load_form"
                                                         , l_im_push_request_id);
    l_form.add( new wds_text( l_form, true, "Job name", "job_description", l_job_name_qry.col( 0, 0).getString(), true, 40));
    l_form.setSubmitButtonText( "");
    l_form.render_all();

    //=========================================================================
    // Get the headers for the matrix
    //=========================================================================
    wds_query l_sp_header_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                          , "frmPushOrdersAddresses.get_columns"
                                                          , l_im_push_request_id);
    if( l_page.isDebug()) l_sp_header_qry.dump( l_out);
    
    //=========================================================================
    // Get the Data Matrix
    //=========================================================================
    wds_query l_sp_body_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                        , "frmPushOrdersAddresses.load_values_matrix"
                                                        , l_im_push_request_id);
    if( l_page.isDebug()) l_sp_body_qry.dump( l_out);

    //=========================================================================
    // Get the Totals Matrix
    //=========================================================================
    wds_query l_sp_qoh_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                       , "frmPushOrdersAddresses.load_summary_matrix"
                                                       , l_im_push_request_id);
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

    if( l_page.isDebug()) l_composite.htmlXmlOut( l_out);

    if( l_page.isDebug()) l_out.println( "<h1>Transforming Page</h1>");
    l_composite.transform( l_page.properties().http_base() + "/xlt/action_custom_push_addresses.xlt", l_out.getWriter());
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
