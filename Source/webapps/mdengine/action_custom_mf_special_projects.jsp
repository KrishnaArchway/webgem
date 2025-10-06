<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
	// all the ship methods
	Vector shipMethods = new Vector(3);
	shipMethods.add(new wds_ro_pair("Ground", "Ground"));
	shipMethods.add(new wds_ro_pair("2nd Day", "2nd Day"));
	shipMethods.add(new wds_ro_pair("Next Day", "Next Day"));
		
	// all the dispositions	
	Vector dispositions = new Vector(3);
	dispositions.add(new wds_ro_pair("Place Into Inventory", "Place Into Inventory"));
	dispositions.add(new wds_ro_pair("Destroy Balance Of Materials", "Destroy Balance Of Materials"));
	dispositions.add(new wds_ro_pair("Return Balance Of Materials", "Return Balance Of Materials"));
	
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	try {
		// customize the page with style sheet.
		output.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} table{width:100%}</style>");
		// javascript
		output.println("<script type='text/javascript'>");
		output.println("function validateForm() {");
		// check item numbers & dispositions
		output.println("	validItemCount = 0;");
		output.println("	for(i = 0; i < 20; i++) {");
		output.println("		itemNum = eval('document.f2.ITEMNUMBER_' + i);");
		output.println("		disposition = eval('document.f2.DISPOSITION_' + i);");
		output.println("		if(!itemNum.value.isEmpty() || getSelectValue(disposition) != '-null-') {");
		output.println("			if(itemNum.value.isEmpty()) { alert('Item Number is empty.'); itemNum.focus(); return false;}");
		output.println("			if(getSelectValue(disposition) == '-null-') { alert('Please select disposition.'); disposition.focus(); return false;}");
		output.println("			validItemCount++; ");
		output.println("		} ");
 		output.println("	}");
		output.println("	if(validItemCount == 0) {");
		output.println("		alert('At least one item must be specified.');");
		output.println("		return false;");
		output.println("	}");
 		// check if the shipment arrival date is greater than two days from today's date.
 		output.println("	");
 		output.println("	shipmentArrivalDateObj = document.f1.SHIPMENTARRIVALDATE;");
 		output.println("	if(!greaterThanDate(shipmentArrivalDateObj, 'Shipment Arrival Date', 2)) {");
 		output.println("		return false;"); 
 		output.println("	}");
 		output.println("	return true;");
		output.println("}");
		output.println("</script>");
			
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
	 	
	 	// print header
	    output.println("<div class=\"screen-description\">Special Projects</div>");
	 	
	 	output.println("<table class='specialProjectOuterTable'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_mf_special_projects_p.jsp");
	    wds_form mainForm = multiForm.main_form();
		
		/**
		 * Begin Form1
		 */
	    wds_form form1 = multiForm.push_form("f1");
 	 
	    multiForm.add(new wds_text(form1, false, "Contact Name", "contactName", "", true, 40, 100));   
	    multiForm.add(new wds_phone_num(form1, false, "Contact Phone", "contactPhone", "", true, 40));     
	    multiForm.add(new wds_text(form1, false, "Program Name", "programName", "", true, 40, 240)); 

   		wds_text estimatedRecipientCount = new wds_int(form1, false, "Estimated Recipient Count", "estimatedRecipientCount", "", true, 40, 10);
 		estimatedRecipientCount.setWidgetText("Email recipient file to masterfoods_material@archway.com");
		estimatedRecipientCount.setMoreAttrib("onblur=\"checkElementLargerThan(this, 'Estimated Recipient Count', 0)\"");
  		multiForm.add(estimatedRecipientCount);

 		multiForm.add(new wds_sel_query(form1, false, "Ship Method", "shipMethod", "", true, shipMethods));
  		multiForm.add(new wds_date(form1, false, "Shipment Arrival Date", "shipmentArrivalDate", "", true));

 		multiForm.add(new wds_frm_txt(form1, "A quote will be provided. You may be contacted by an Archway team member if further info is required.", "staticHelper"));
 	 	multiForm.add(new wds_frm_separator(form1));
 	
		form1.m_table_class = "specialProjectTable";		
  	    multiForm.render_all();
	 	/**
	 	 * Begin Form2
	 	 */
	    wds_form form2 = multiForm.push_form("f2");
 
	
		String columns [] = new String [] {"itemNumber_", "sampleAvailable_", "disposition_"};
		
		// load matrix
		Vector itemValues = new Vector(3);
		for(int i = 0; i < 3; i++) {
			itemValues.add("");
		}

	    wds_query items = new wds_query(itemValues, 20);	  
	 
	    for(int l_idx = 0; l_idx < items.num_rows(); ++l_idx) {
			multiForm.add(new wds_srch_text(form2, false, "Item #", columns[0] + l_idx, "", false, 14, "392", "662", "", ""));
	    	
  		  	multiForm.add(new wds_checkbox(form2, false, "Is Sample Available?", columns[1] + l_idx, "", false));
			multiForm.add(new wds_sel_query(form2, false, "Disposition", columns[2] + l_idx, "", false, dispositions));
		}
	 
	    form2.load_grid_values(items);
	     
	    output.println("<div class='specialProjectTable' style='margin-left:3px'>");
 	    output.println("<table border=0 style=\"height: 125;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:125;\">");
	    multiForm.render_all(items, columns.length);
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");
 		
 		/**
 		 * Begin Form3
 		 */
	  	wds_form l_form3 = multiForm.push_form("f3");
		
		multiForm.add(new wds_frm_separator(l_form3));
	 	multiForm.add(new wds_frm_txt(l_form3, "Special Assembly & Shipping Instructions:", "staticHelper"));
	 	
	 	wds_textarea instruction = new wds_textarea(l_form3, false, "", "instruction", "", false, 1000, 3, 138, "");
	 	instruction.setAllCols(true); 
	 	multiForm.add(instruction);	 
		
	 	multiForm.add(new wds_frm_separator(l_form3));
	 	multiForm.add(new wds_frm_txt(l_form3, "Returned Material Shipping Information:", "staticHelper"));
	 	
	 	multiForm.add(new wds_text(l_form3, false, "Name", "name", "", false, 60, 60));
	 	multiForm.add(new wds_text(l_form3, false, "Address 1", "address1", "", false, 60, 60));
	  	multiForm.add(new wds_text(l_form3, false, "Address 2", "address2", "", false, 60, 60));
	  	
	  	wds_text city = new wds_text(l_form3, false, "City", "city", "", false, 20, 40);
	   	multiForm.add(city);
	 	
	   	wds_text state = new wds_text(l_form3, false, "State", "state", "", false, 2, 2);
	   	state.setAppend();
	   	multiForm.add(state);	
	 	
	   	wds_zip zip = new wds_zip(l_form3, false, "Zip", "zip", "", false);
	   	zip.setAppend();
	   	multiForm.add(zip);
 		
 		l_form3.m_table_class = "specialProjectTable";
 		 
		multiForm.render_all();
		
		output.println("</td></tr></table>");
 	
		/**
		 * Main Form
		 */ 	 
    	mainForm.addExtraBackButton();
		mainForm.addButton("sendEmail", "Send Email", "", "", "if(!validateForm()) return false; if(setButtonPresses('main', 'BTN_PRESSED', 'sendEmail')) processmain(this);");
 			
	    mainForm.m_table_class = "form-table-hide";
	    multiForm.render_main();
     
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
	} 
%>
