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
    wds_xml_page    l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    wds_hash l_parms = null;
    if( l_page.parameterExists( "I"))
    {
        l_parms = new wds_hash (l_page.getParameterString( "I"));
        if( l_page.isDebug()) l_parms.dump( l_out);
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    String l_im_push_request_id = "0";
    if(    (l_page.parameterExists( "I"))
        && (l_parms.exists( "IM_PUSH_REQUEST_ID")))
        l_im_push_request_id = l_parms.get( "IM_PUSH_REQUEST_ID");
    if(    (!l_page.parameterExists( "I"))
        && (l_page.parameterExists( "IM_PUSH_REQUEST_ID")))
        l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID"); 
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Find out if we are ACS
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");
    String l_is_acs = "";
    l_is_acs = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') "
                                            + "from dual");
    if( l_page.isDebug()) l_out.println( "<h1>is_acs: " + l_is_acs + "</h1>");

    //=====================================================================
    // Find the current status of the push request.
    //=====================================================================
    String l_current_status = "P";
    if( !l_im_push_request_id.equals( "0"))
        l_current_status = l_db.db().selectValueString( "select status from im_push_requests where IM_PUSH_REQUEST_ID = " + l_im_push_request_id);
    if( l_page.isDebug()) l_out.println( "<h2>l_current_status: " + l_current_status + "</h2>");
    //=========================================================================
    // DAE 10/24/2005: ARCHWG:749
    // 
    //                    old logic                    new logic
    // 
    //                O    P    C    R              O    P    C    R
    //              +----+----+----+----+         +----+----+----+----+
    //              |EDIT|EDIT| RO | RO | is acs  |EDIT|EDIT| RO | RO |
    //              +----+----+----+----+         +----+----+----+----+
    //              |EDIT|EDIT| RO | RO | not acs |EDIT| RO | RO | RO |
    //              +----+----+----+----+         +----+----+----+----+
    //
    //=========================================================================
    boolean l_bNotLocked    = (l_current_status.equals( "P") && l_is_acs.equals( "Y")) || l_current_status.equals( "O");
    boolean l_bLocked = !l_bNotLocked;
    if( l_page.isDebug()) l_out.println( "<h2>l_bNotLocked: " + (l_bNotLocked ? "true" : "false") + "</h2>");
    if( l_page.isDebug()) l_out.println( "<h2>l_bLocked: " + (l_bLocked ? "true" : "false") + "</h2>");

    //=========================================================================
    // Create the form element on top
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    wds_form l_form = new wds_form (l_out, "f1", "action_custom_push_order_summ_p.jsp");
    wds_query l_job_name_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                         , "frmPushOrderSumm.load_form"
                                                         , l_im_push_request_id);
    l_form.add( new wds_text( l_form, true, "Push Name", "job_description", l_job_name_qry.col( 0, 0).getString(), true, 40));
    l_form.setSubmitButtonText( "");
    l_form.render_all();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Get the headers for the matrix
    //=========================================================================
    wds_query l_sp_header_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                          , "frmPushOrderSumm.get_columns"
                                                          , l_im_push_request_id);
    if( l_page.isDebug()) l_sp_header_qry.dump( l_out);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");
    
    //=========================================================================
    // Get the Data Matrix
    //=========================================================================
//    wds_query l_sp_body_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
//                                                        , "frmPushOrderSumm.load_values_matrix"
//                                                        , l_im_push_request_id);

	wds_oracle_sp l_sp2 = new wds_oracle_sp( l_db.get_base_connection()
                                               , "frmPushOrderSumm.load_values_matrix"
                                               , 4
                                               );

        l_sp2.setString( l_im_push_request_id);        
        int l_iBdyIdxCur  = l_sp2.setOutCursor();
        int l_iBdyIdxCode = l_sp2.setOutInt();
        int l_iBdyIdxErrm = l_sp2.setOutString();

if( l_page.isDebug()) l_out.println( "<h4>Steve 1: " + l_now.elapsed() + "</h4>");


        l_sp2.execute();


if( l_page.isDebug()) l_out.println( "<h4>Steve 2: " + l_now.elapsed() + "</h4>");
	
	String l_bdy_return_code = "0";
	String l_bdy_return_msg = "";	

if( l_page.isDebug()) l_out.println( "<h4>Steve 3: " + l_now.elapsed() + "</h4>");


	if( l_sp2.getOutInt( l_iBdyIdxCode) != 0)
	{
if( l_page.isDebug()) l_out.println( "<h4>Steve 4: " + l_now.elapsed() + "</h4>");

		l_bdy_return_code = "" + l_sp2.getOutInt( l_iBdyIdxCode);
		l_bdy_return_msg  = l_sp2.getOutString( l_iBdyIdxErrm);
	}

	wds_query l_sp_body_qry = l_sp2.getQuery();
        l_sp2.closeStmt();

    if( l_page.isDebug()) l_sp_body_qry.dump( l_out);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Get the Totals Matrix
    //=========================================================================
//    wds_query l_sp_qoh_qry = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
//                                                       , "frmPushOrderSumm.load_summary_matrix"
//                                                       , l_im_push_request_id);
//    
	String l_qoh_return_code = "99";
	wds_query l_sp_qoh_qry = l_db.db().select( "select 1 from dual");
	wds_oracle_sp l_sp1 = new wds_oracle_sp( l_db.get_base_connection()
                	                               , "frmPushOrderSumm.load_summary_matrix"
                        	                       , 4
                                	               );
	
	if( l_bdy_return_code.equals( "0"))
	{
    		
        	l_sp1.setString( l_im_push_request_id);        
        	int l_iQohIdxCur  = l_sp1.setOutCursor();
        	int l_iQohIdxCode = l_sp1.setOutInt();
        	int l_iQohIdxErrm = l_sp1.setOutString();

        	l_sp1.execute();

		l_qoh_return_code = "0";		
	
		if( l_sp1.getOutInt( l_iQohIdxCode) != 0)
		{
			l_qoh_return_code = "" + l_sp1.getOutInt( l_iQohIdxCode);
		}
	
		if( l_page.isDebug()) l_out.println( "<h4>Steve Checkpoint: " + l_qoh_return_code + "</h4>");
		
//        	if( l_sp1.getOutInt( l_iIdxCode) != 0)
//            		throw new wds_matrix_exception( "wds_oracle_sp::get_cursor_1 : " + l_sp1.getOutString( l_iIdxErrm));

        	l_sp_qoh_qry = l_sp1.getQuery();
        	l_sp1.closeStmt();
    
    		if( l_page.isDebug()) l_sp_qoh_qry.dump( l_out);
    		if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");
	}

       	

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
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 8: " + l_now.elapsed() + "</h4>");

    wds_xml_query l_sp_body_xml_qry   = new wds_xml_query (l_sp_body_qry);
    wds_xml_doc   l_sp_body_doc       = l_sp_body_xml_qry.get_wds_xml_doc();
    //l_sp_body_doc.htmlXmlOut( l_out);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 9: " + l_now.elapsed() + "</h4>");

    wds_xml_query l_sp_qoh_xml_qry    = new wds_xml_query (l_sp_qoh_qry);
    wds_xml_doc   l_sp_qoh_doc        = l_sp_qoh_xml_qry.get_wds_xml_doc();
    //l_sp_qoh_doc.htmlXmlOut( l_out);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10: " + l_now.elapsed() + "</h4>");
    
    //=========================================================================
    // Create a new document
    //=========================================================================
    wds_stream l_doc_str = new wds_sstream ();    
    l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><psh_order_ship/>");
    wds_xml_doc l_composite = new wds_xml_doc( l_doc_str);
    Element l_new_root = l_composite.getDocumentElement();
    l_new_root.setAttribute( "IM_PUSH_REQUEST_ID", l_im_push_request_id);
    l_new_root.setAttribute( "is_open", l_bNotLocked ? "Y" : "N");
// SGW 10/14/2005 Conc# 734
// Add Return code from the QOH Query return as an Attribute    
    l_new_root.setAttribute( "QOH_RETURN_CODE", l_qoh_return_code);
// SGW 10/14/2005 End Changes
// SGW 10/21/2005 Added Bdy return Message
    l_new_root.setAttribute( "BDY_RETURN_CODE", l_bdy_return_code);
    l_new_root.setAttribute( "BDY_RETURN_MSG", l_bdy_return_msg);
// SGW 10/21/2005 End Changes
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Create a copy of the body query for input
    //=========================================================================
    Element l_query_node = l_composite.createElement( "header");
    Element l_query1 = (Element)l_composite.importNode( (Node)l_sp_header_doc.getDocumentElement(), true);
    l_query_node.appendChild( l_query1);
    l_new_root.appendChild( l_query_node);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 12: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Create a copy of the header query for input
    //=========================================================================
    l_query_node = l_composite.createElement( "body");
    l_query1 = (Element)l_composite.importNode( (Node)l_sp_body_doc.getDocumentElement(), true);
    l_query_node.appendChild( l_query1);
    l_new_root.appendChild( l_query_node);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 13: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Create a copy of the qoh query for input
    //=========================================================================

    l_query_node = l_composite.createElement( "qoh");
    l_query1 = (Element)l_composite.importNode( (Node)l_sp_qoh_doc.getDocumentElement(), true);
    l_query_node.appendChild( l_query1);
    l_new_root.appendChild( l_query_node);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 14: " + l_now.elapsed() + "</h4>");

    wds_hash l_hash = new wds_hash ();
    l_hash.add( "IM_PUSH_REQUEST_ID", l_im_push_request_id);
    l_hash.add( "MODE", l_page.parameterExists( "MODE") ? l_page.getParameterString( "MODE") : "continue");
    l_new_root.setAttribute( "back_link", "action_custom_push_order_ship_page.jsp?I=" + l_hash.encrypt());
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 15: " + l_now.elapsed() + "</h4>");

    if( l_page.isDebug()) l_composite.htmlXmlOut( l_out);

    String l_xlt_file = l_page.properties().http_base() + "/xlt/action_custom_push_order_summ.xlt";
    if( l_page.isDebug()) l_out.println( "<h1>Transforming Page</h1><pre>" + l_xlt_file + "</pre>");
    
    if( l_page.isDebug()) l_composite.dump( l_out, "l_composite document");
    l_composite.transform( l_xlt_file, l_out.getWriter());
    
    if( l_page.isDebug()) l_out.println( "<h1>Transformed Page</h1>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 16: " + l_now.elapsed() + "</h4>");
    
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
