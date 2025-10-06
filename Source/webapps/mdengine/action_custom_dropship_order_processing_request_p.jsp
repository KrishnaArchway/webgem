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
	wds_xml_vect_page curPage = null;
	
	try 
	{
		curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
	
		//Create oracle stored procedure object
		sp = new wds_oracle_sp(custPage.get_base_connection()
    	                         , "dropship_save_data"
    	                         , 10);
 
		Vector trackingNumbers = new Vector();
		Vector packageWts = new Vector();
		Vector transCosts = new Vector();
		Vector shipDates = new Vector();
		Vector stockNumbers = new Vector();
		Vector shippedQty = new Vector();
		Vector cancelledQty = new Vector();
		
		//Store tracking info in arrays
		for(int i = 0; i < 20; i++) {
			String trackingNo = curPage.getParameterString("TRACKINGNO_" + i);
			if(trackingNo != null && trackingNo.trim().length() > 0) {
				trackingNumbers.add(trackingNo);
				packageWts.add(curPage.getParameterString("PKGWT_" + i));
				transCosts.add(curPage.getParameterString("TRANSCOST_" + i));
				shipDates.add(curPage.getParameterString("SHIPDATE_" + i));
			}
		}
		String lstrCount = curPage.getParameterString("COUNT");
		for(int i=0; i <Integer.valueOf(lstrCount).intValue(); i++)
		{
			stockNumbers.add(curPage.getParameterString("STOCKNUM_" + i));
			shippedQty.add(curPage.getParameterString("QUANTITYSHIPPED_" + i));
			cancelledQty.add(curPage.getParameterString("QUANTITYCANCELLED_" + i));
		}
		
  		//Parameters 
  		sp.setString(curPage.getParameterString("ORDER_NUMBER")); //1	
		sp.setArray(stockNumbers); 		//2
		sp.setArray(shippedQty);	//3
		sp.setArray(cancelledQty);		//4
		sp.setArray(trackingNumbers);	//5 
		sp.setArray(packageWts);	  //6
		sp.setArray(transCosts); //7
		sp.setArray(shipDates);  //8
		sp.setOutString();			//9
		sp.setOutString();			//10
 	
 		if( curPage.isDebug()) output.println( "Executing Procedure: " + sp.exec_str());
 		if( curPage.isDebug()) output.println( "Parameters "+curPage.getParameterString("ORDER_NUMBER")
 				+"Vector size: "+stockNumbers.size()+" "+shippedQty.size()+" "+cancelledQty.size()+
 				" "+trackingNumbers.size()+" "+packageWts.size()+" "+transCosts.size()+" "+shipDates.size());
 		sp.execute();
 		
		String errorCode = sp.getOutString(9);
	 	String errorMsg = sp.getOutString(10);
	 	//output.println("Error Code"+errorCode);
	 	//output.println("Error Msg"+errorMsg);
		if(errorCode != null && !errorCode.equals("S")) 
		{
			curPage.process_error(output, -1, errorMsg);
 		} 
 		else 
 		{	 	
		 	// print header
		    output.println("<div class=\"screen-description\">Dropship Order Processing</div>");
	 		output.println("Dropship Order Processing details saved successfully.");
	 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"javascript:history.go( -1);\">");
 		}
		curPage.bottom();
	    output.add_skin(curPage.session());
 
	} 
	catch(wds_xml_session_exception e) 
	{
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
	} 
	catch(Exception e) 
	{ 
		e.printStackTrace();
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
		curPage = null;
	}
%>
