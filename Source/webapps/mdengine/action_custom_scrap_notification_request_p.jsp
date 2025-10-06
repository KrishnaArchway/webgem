<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>

<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	wds_oracle_sp sp = null;
	mde_custom_page custPage = null;
	
	try {
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		sp = new wds_oracle_sp(custPage.get_base_connection()
    	                         , "Wms_Stg_In_Process_Pkg.Write_Scrap_Request_Rec"
    	                         , 8);
 
		Vector itemNumbersTemp = new Vector();
		
		for(int i = 0; i < 100; i++) {
			String itemNumber = curPage.getParameterString("ITEMNUMBER_" + i);
			if(itemNumber != null && itemNumber.trim().length() > 0) {
				itemNumbersTemp.add(itemNumber);
			}
		}  
			
		Set set = new LinkedHashSet();
		set.addAll(itemNumbersTemp);
		Vector itemNumbers = new Vector(set); 
		sp.setArray(itemNumbers); 		//1
		sp.setInt(Integer.valueOf(curPage.getParameterString("SCRAPQTY")).intValue());	//2
		sp.setString(curPage.getParameterString("SCRAPTYPE"));		//3
		sp.setString(curPage.getParameterString("EMAILCONFIRM"));		//4		
		sp.setString(curPage.getParameterString("COMMENTS")); //5
		sp.setString(custPage.db().selectValueString( "SELECT b.business_partner FROM BUSINESS_PARTNER b WHERE b.CLIENT = '"+curPage.session().getValue("CLIENT")+"' and b.login_user_id = '" +curPage.session().getValue("USER_ID")+"'" ));	//6 BUSINESS PARTNER																				
		sp.setOutString();			//7
		sp.setOutString();			//8	
 		sp.execute();
 		
		String errorCode = sp.getOutString(7);
	 	String errorMsg = sp.getOutString(8);

		if(errorCode != null && !errorCode.equalsIgnoreCase("S")) {
			curPage.process_error(output, -1, errorMsg);
 		} else {	 	
		 	// print header
		    output.println("<div class=\"screen-description\">Scrap Request</div>");
	 		
	 		output.println("Your scrap request has been successfully sent.");
	 		
	 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_scrap_notification_request.jsp'\">");
 		}
		curPage.bottom();
	    output.add_skin(curPage.session());
 
	} catch(wds_xml_session_exception e) {
	    output.println("<h2>Session Terminated</h2>");
	    wds_html_page.clientSideTimedRedirect(output, mde_action_base.m_logon_page, 2);
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h2>wds_xml_session_exception</h2>");
	        output.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
	    output.add_skin();
	} catch(Exception e) { e.printStackTrace();
	    output.println("<h2>System Error</h2>");
	    output.println("<div class=\"known-exception-text\">"
                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                 + "</div>");
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
	    output.add_skin();
	    wds_properties.GetProperties().process_exception_email(e, "action_custom_action_view");
	} finally {
	    if(sp != null) {
	        sp.closeStmt(); sp = null;
		}
	    if(custPage != null) {
	        custPage.close(); custPage = null;
		}
	}
%>
