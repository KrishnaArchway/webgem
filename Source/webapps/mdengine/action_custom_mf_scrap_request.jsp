<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
	Vector scrapOptions = new Vector(2);
	scrapOptions.add(new wds_ro_pair("Scrap All", "Scrap All"));
	scrapOptions.add(new wds_ro_pair("Scrap Down", "Scrap Down"));

	Vector donateDestroyOptions = new Vector(2);
	donateDestroyOptions.add(new wds_ro_pair("Donate", "Donate"));
	donateDestroyOptions.add(new wds_ro_pair("Destroy", "Destroy"));
 
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	try {
		//setup the ajax framework
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.
		output.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} table{width:100%}</style>");
		// javascript
		output.println("<script type='text/javascript'>");
		
		output.println("window.onLoad = setupDynaRequest();");
		
		output.println("function processError(html) {");
		output.println("	alert(_errorMsg);");
		output.println("	eval('obj = document.f1.' + _errorFieldName);");
		output.println("	obj.value = ''; obj.focus();");
		output.println("	destDivID = getTagContent(html, 'DESTDIVID');");
		output.println("	document.getElementById(destDivID).innerHTML = '';");
		output.println("}");
 
		output.println("function validateForm() {");
		// check item numbers & dispositions
		output.println("	validItemCount = 0;");
		output.println("	for(i = 0; i < 20; i++) {");
		output.println("		itemNum = eval('document.f1.ITEMNUMBER_' + i);");
		output.println("		scrapOption = eval('document.f1.SCRAPOPTION_' + i);");
		output.println("		scrapDownQty = eval('document.f1.SCRAPDOWNQTY_' + i);");
		output.println("		donateDestroy = eval('document.f1.DONATEDESTROY_' + i);");
	
		output.println("		if(!itemNum.value.isEmpty() || getSelectValue(scrapOption) != '-null-' || !scrapDownQty.value.isEmpty() || getSelectValue(donateDestroy) != '-null-') {");
		output.println("			if(itemNum.value.isEmpty()) { alert('Item Number is empty.'); itemNum.focus(); return false;}");
		output.println("			if(getSelectValue(scrapOption) == '-null-') { alert('Please select Scrap Option.'); scrapOption.focus(); return false;}");
		output.println("			if(getSelectValue(scrapOption) == 'Scrap Down' && scrapDownQty.value.isEmpty()) { alert('Please enter the Scrap Down Qty'); scrapDownQty.focus(); return false;}");
		output.println("			if(getSelectValue(donateDestroy) == '-null-') { alert('Please select Donate / Destroy.'); donateDestroy.focus(); return false;}");

		output.println("			validItemCount++; ");
		output.println("		} ");
 		output.println("	}");
		output.println("	if(validItemCount == 0) {");
		output.println("		alert('At least one item must be specified.');");
		output.println("		return false;");
		output.println("	}");
 		output.println("	return true;");
		output.println("}");
		
		output.println("function changeSku(skuObj, index) {");
		output.println("	url = \"action_get_description_and_qty_by_sku_request.jsp?destDivID=desc_\" + index + \"&SKU=\" + skuObj.value + \"&itemNumberFieldName=\" + skuObj.name;");
		output.println("	sendRequest(url); "); 
		output.println("}");

		output.println("function changeScrapOption(optionObj, index) {");
		output.println("	selectValue = optionObj.options[optionObj.options.selectedIndex].value");
		output.println("		eval('qty = document.f1.SCRAPDOWNQTY_' + index);");
		output.println("	if(selectValue == 'Scrap All') {");
		output.println("		qty.value = ''; qty.disabled = true;");
		output.println("	} else {");
		output.println("		qty.disabled = false;");
		output.println("	}");
		output.println("}");
		
		//changeScrapDownQty
		output.println("function changeScrapDownQty(obj) {");
 		output.println("	if(isNumeric(obj.value)) {");
 		output.println("		inValue = parseInt(obj.value, 10); ");
 		output.println("		if(inValue <= 0) {");
 		output.println("			alert('Scrap Down Qty should be larger than 0.'); obj.value = ''; obj.focus();");	
	 	output.println("		}");	
 		output.println("	} else {");	
 		output.println("		alert('Scrap Down Qty is not a number.'); obj.value = ''; obj.focus();");	
 		output.println("	}");	
		output.println("}");		
		
		output.println("</script>");
			
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
	 	
	 	// print header
	    output.println("<div class=\"screen-description\">Scrap Request</div>");
	 	
	 	output.println("<table class='specialProjectOuterTable' style='width:800px'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_mf_scrap_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();
		
 
	 	/**
	 	 * Begin form1
	 	 */
		wds_form form1 = multiForm.push_form("f1");
 
		String columns [] = new String [] {"itemNumber_", "description_", 
										"scrapOption_", "scrapDownQty_", "donateDestroy_",
										"deleteItemNumber_", "destructionRequired_"};
		
		// load matrix
		Vector itemValues = new Vector(columns.length);
		for(int i = 0; i < columns.length; i++) {
			itemValues.add("");
		}

	    wds_query items = new wds_query(itemValues, 20);	  
	 
	    for(int l_idx = 0; l_idx < items.num_rows(); ++l_idx) {
	    	wds_srch_text sku = new wds_srch_text(form1, false, "Item #", columns[0] + l_idx, "", false, 40, "392", "662", "", "");
	    	sku.setMoreAttrib("onchange=\"changeSku(this, " + l_idx + ");\"");
			multiForm.add(sku);
	  		  	
			wds_div desc = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0' width='100%'><tr><th style='border:0px'>Description</th><th style='border:0px' width='40px'>Qty on Hand</th></tr></table>", columns[1] + l_idx, "", false, "desc_" + l_idx);
 			desc.setMoreAttrib("style='width:300px;'");
 			
  			multiForm.add(desc); 
  			
  			wds_sel_query scrapOptionSelect = new wds_sel_query(form1, false, "Scrap Option", columns[2] + l_idx, "", false, scrapOptions);
			scrapOptionSelect.setMoreAttrib("onChange='changeScrapOption(this, " + l_idx + ");'");
			multiForm.add(scrapOptionSelect);

			wds_int scrapDownQty = new wds_int(form1, false, "Scrap Down Qty", columns[3] + l_idx, "", false, 12, 12);
			scrapDownQty.setMoreAttrib("onchange='changeScrapDownQty(this);'");
			multiForm.add(scrapDownQty);

			multiForm.add(new wds_sel_query(form1, false, "Donate / Destroy", columns[4] + l_idx, "", false, donateDestroyOptions));
 		  	
 		  	multiForm.add(new wds_checkbox(form1, false, "Delete Item #", columns[5] + l_idx, "", false));
 		  	multiForm.add(new wds_checkbox(form1, false, "Is Certificate of Destruction Required?", columns[6] + l_idx, "", false));

		}
	  
	    form1.load_grid_values(items);
	     
	    output.println("<div style='margin-left:3px;'>");
 	    output.println("<table border=0 style=\"height: 125;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:225;\">");
	    multiForm.render_all(items, columns.length);
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");
 
		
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
