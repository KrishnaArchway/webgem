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
    	                         , "frmMFScrapRequest.Wg_Submit"
    	                         , 9);
 
		Vector itemNumbers = new Vector();
		Vector scrapOptions = new Vector();
		Vector scrapDownQty = new Vector();
		Vector donateDestroy = new Vector();
		Vector deleteItemNumbers = new Vector();
		Vector destructionRequired = new Vector();
		
		for(int i = 0; i < 20; i++) {
			String itemNumber = curPage.getParameterString("ITEMNUMBER_" + i);
			if(itemNumber != null && itemNumber.trim().length() > 0) {
				itemNumbers.add(itemNumber);
				scrapOptions.add(curPage.getParameterString("SCRAPOPTION_" + i));
 
				scrapDownQty.add(request.getParameter("SCRAPDOWNQTY_" + i));
				
				donateDestroy.add(curPage.getParameterString("DONATEDESTROY_" + i));
				
				
				deleteItemNumbers.add(curPage.getParameterString("DELETEITEMNUMBER_" + i));
				destructionRequired.add(curPage.getParameterString("DESTRUCTIONREQUIRED_" + i));
			}
		}  
		
  		sp.setString(curPage.session().getValue("CLIENT" ));	//1								
		sp.setArray(itemNumbers); 		//2
		sp.setArray(scrapOptions);	//3
		sp.setArray(scrapDownQty);		//4
		sp.setArray(donateDestroy);		//5 
		sp.setArray(deleteItemNumbers); //6
		sp.setArray(destructionRequired);  //7
		
		sp.setOutString();			//8
		sp.setOutString();			//9
 	
 		sp.execute();
 		
		String errorCode = sp.getOutString(8);
	 	String errorMsg = sp.getOutString(9);

		if(errorCode != null && !errorCode.equals("0")) {
			curPage.process_error(output, new Integer(errorCode).intValue(), errorMsg);
 		} else {	 	
		 	// print header
		    output.println("<div class=\"screen-description\">Scrap Request</div>");
	 		
	 		output.println("Your email has been successfully sent.");
	 		
	 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_mf_scrap_request.jsp'\">");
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
	        sp.closeStmt();
		}
	    if(custPage != null) {
	        custPage.close();
		}
	}
%>
