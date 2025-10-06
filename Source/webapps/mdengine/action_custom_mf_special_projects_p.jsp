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
		custPage              = new mde_custom_page(curPage, output);
	
		sp = new wds_oracle_sp(custPage.get_base_connection()
    	                         , "frmMFSpecialProject.Wg_Submit"
    	                         , 19);
 
		Vector itemNumbers = new Vector();
		Vector sampleAvailable = new Vector();
		Vector dispositions = new Vector();
		
		for(int i = 0; i < 20; i++) {
			String itemNumber = curPage.getParameterString("ITEMNUMBER_" + i);
			if(itemNumber != null && itemNumber.trim().length() > 0) {
				itemNumbers.add(itemNumber);
				sampleAvailable.add(curPage.getParameterString("SAMPLEAVAILABLE_" + i));
				dispositions.add(curPage.getParameterString("DISPOSITION_" + i));
			}
		}  
		
  		sp.setString(curPage.session().getValue("CLIENT" ));	//1								
		sp.setString(curPage.getParameterString("CONTACTNAME"));  // 2       
		sp.setString(curPage.getParameterString("CONTACTPHONE"));  // 3       
		sp.setString(curPage.getParameterString("PROGRAMNAME"));  // 4       
		sp.setInt(curPage.getParameterInt("ESTIMATEDRECIPIENTCOUNT"));  // 5       
		sp.setString(curPage.getParameterString("SHIPMETHOD"));  // 6       
		sp.setString(curPage.getParameterString("SHIPMENTARRIVALDATE"));	// 7
		sp.setString(curPage.getParameterString("NAME"));  // 8     
		sp.setString(curPage.getParameterString("ADDRESS1"));  // 9 
		sp.setString(curPage.getParameterString("ADDRESS2"));  // 10 
		sp.setString(curPage.getParameterString("CITY"));  // 11
		sp.setString(curPage.getParameterString("STATE"));  // 12 
		sp.setString(curPage.getParameterString("ZIP"));  // 13 
 
										
		sp.setArray(itemNumbers); 		//14
		sp.setArray(sampleAvailable);	//15
		sp.setArray(dispositions);		//16
		sp.setString(curPage.getParameterString("INSTRUCTION"));		//17 
		
		sp.setOutString();			//18
		sp.setOutString();			//19
 	
 		sp.execute();
 		
		String errorCode = sp.getOutString(18);
	 	String errorMsg = sp.getOutString(19);
 
 		if(errorCode != null && !errorCode.equals("0")) {
  			curPage.process_error(output, new Integer(errorCode).intValue(), errorMsg);
 		} else {	 	
	 
		 	// print header
		    output.println("<div class=\"screen-description\">Special Projects</div>");
	 		
	 		output.println("Your email has been successfully sent.");
	 		
	 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_mf_special_projects.jsp'\">");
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
	} catch(Exception e) {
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
