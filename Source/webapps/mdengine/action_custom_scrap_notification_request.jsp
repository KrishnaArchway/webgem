<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
	// scrap type	
	Vector lobjScrapType = new Vector(3);
	lobjScrapType.add(new wds_ro_pair("A", "Scrap All but Leave Active"));
	lobjScrapType.add(new wds_ro_pair("D", "Scrap and Delete"));
	lobjScrapType.add(new wds_ro_pair("S", "Scrap Down To"));
	
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	mde_custom_page custPage = null;
	try 
	{
		//=============================================================================
	    // Page Header
		//=============================================================================
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		//setup the ajax framework
		output.println("<script src=\"csjs/awcfetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.
		output.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} table{width:100%}</style>");
		// javascript
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");
		
		output.println("function processError(html) {");
		output.println("	alert(_errorMsg);");
		output.println("}");
		output.println("function validateForm() {");
		// check for valid items
		output.println("	validItemCount = 0;");
		output.println("	for(i = 0; i < 100; i++) {");
		output.println("		itemNum = eval('document.f1.ITEMNUMBER_' + i);");
		output.println("		if(!itemNum.value.isEmpty()){");
		output.println("			validItemCount++; ");
		output.println("		} ");
 		output.println("	}");
		output.println("	if(validItemCount == 0) {");
		output.println("		alert('At least one item must be specified.');");
		output.println("		return false;");
		output.println("	}");
 		output.println("	return true;");
		output.println("}");
		
		output.println("function getItemDetail(skuObj, index) {");
		output.println("var skuval = skuObj.value; ");
		output.println("if( skuval != null && trim(skuval).length > 0) {");
		output.println(" url = \"action_custom_get_itemdetail_by_sku_request.jsp?destArrLen=7&destArr0=desc_\" + index + \"&destArr1=qtyonhand_\"+index+\"&destArr2=qtyavail_\"+index+\"&destArr3=lastdate_\"+index+ \"&destArr4=cost_\"+index+ \"&destArr5=price_\"+index+ \"&destArr6=uofm_\"+index+\"&SKU=\" + skuval.toUpperCase() + \"&itemNumberFieldName=\" + skuObj.name;");
        output.println("	sendRequest(url); "); 
		output.println("} }");
		
		output.println("function changeQty() {");
		output.println(" if(document.f2.SCRAPTYPE.value ==  'S') { ");
		output.println(" document.f2.SCRAPQTY.readonly = false; document.f2.SCRAPQTY.value = ''; document.f2.SCRAPQTY.disabled = false;");
		output.println(" } else if(document.f2.SCRAPTYPE.value ==  'A' || document.f2.SCRAPTYPE.value ==  'D'){ document.f2.SCRAPQTY.readonly = true; document.f2.SCRAPQTY.value = '0'; document.f2.SCRAPQTY.disabled = true;");
		output.println("		} ");
		output.println("}");

		output.println("</script>");	

	   	curPage.isDebug();
	    if( curPage.isDebug()) curPage.dump( output);
	 	if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">Scrap Notification</div>"); 	
	 	//output.println("<table class='scrapNotificationOuterTable'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_scrap_notification_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();
	    
	     
	 	/**
	 	 * Begin Form1
	 	 */
	    wds_form form1 = multiForm.push_form("f1");

		String columns[] = new String [] {"itemNumber_", "itemdesc_", "qonhand_","qavail_","lastdt_","unitcost_","sellprice_","unitmeasure_"};
		// load matrix
		Vector itemValues = new Vector(columns.length);
		for(int i = 0; i < columns.length; i++) {
			itemValues.add("");
		}

	    wds_query items = new wds_query(itemValues, 100);	  
	 	
	    for(int l_idx = 0; l_idx < items.num_rows(); ++l_idx) {    	
	    	wds_srch_text sku = new wds_srch_text(form1, false, "Item", columns[0] + l_idx, "", false, 20, "631", "45", "", "");  	
   	    	sku.setMoreAttrib("style=\"text-transform:uppercase;\" onchange=\"getItemDetail(this, " + l_idx + ");\"");
			multiForm.add(sku);
	  		  	
			wds_div desc = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Description</th></tr></table>", columns[1] + l_idx, "", false, "desc_" + l_idx);
  			multiForm.add(desc); 	    	
  			
  			wds_div qtyonhand = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Qty on Hand</th></tr></table>", columns[1] + l_idx, "", false, "qtyonhand_" + l_idx);
  			multiForm.add(qtyonhand);
  			
  			wds_div qtyavail = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Qty Available</th></tr></table>", columns[1] + l_idx, "", false, "qtyavail_" + l_idx);
  			multiForm.add(qtyavail); 
  			
  			wds_div lastdt = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Last Date</th></tr></table>", columns[1] + l_idx, "", false, "lastdate_" + l_idx);
  			multiForm.add(lastdt); 
  			
  			wds_div cost = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Cost</th></tr></table>", columns[1] + l_idx, "", false, "cost_" + l_idx);
  			multiForm.add(cost); 
  			
  			wds_div price = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Price</th></tr></table>", columns[1] + l_idx, "", false, "price_" + l_idx);
  			multiForm.add(price); 
  			
  			wds_div uofm = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Unit Measure</th></tr></table>", columns[1] + l_idx, "", false, "uofm_" + l_idx);
  			multiForm.add(uofm);  	    	
		}
	    form1.load_grid_values(items);
	     
	    output.println("<div class='scrapNotificationTable' style='margin-left:3px'>");
 	    output.println("<table border=0 cellspacing=\"0\" cellpadding=\"0\" style=\"height: 225;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:225;width:100%;\">");
	    multiForm.render_all(items, columns.length);
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");  
	    
	    multiForm.add(new wds_frm_separator(form1));
	    output.println("<br><br>");
 		//form1.m_table_class = "scrapNotificationTable";	
	    
 		/**
		 * Begin Form2
		 */
	    wds_form form2 = multiForm.push_form("f2");
	    wds_element lobjEle = null;
	    lobjEle = new wds_sel_query(form2, false, "Scrap Type", "scrapType", "", true, lobjScrapType);   
	    lobjEle.setMoreAttrib("onchange=\"changeQty();\"");
    	multiForm.add(lobjEle);
	    multiForm.add(new wds_int(form2, false, "Scrap to Quantity", "scrapQty", "", true, 8));
	    String lstrEmail = custPage.db().selectValueString( "SELECT bill_to_e_mail FROM BUSINESS_PARTNER b WHERE b.bill_to_e_mail is not null and rownum = 1 and b.CLIENT = '"+curPage.session().getValue("CLIENT")+"' and b.login_user_id = '" +curPage.session().getValue("USER_ID")+"'" );	//Email address																				
	    multiForm.add(new wds_email_addr(form2, false, "E-Mail Confirmation", "emailConfirm", lstrEmail, true, 40, 100)); 
 		multiForm.add(new wds_textarea(form2, false, "Comments to Archer", "comments", "", false, 1000, 5,90,"Soft")); 
		//form2.m_table_class = "scrapNotificationTable";		
  	    multiForm.render_all();
		
		//output.println("</td></tr></table>");
 	
		/**
		 * Main Form
		 */ 	 
		mainForm.addButton("processScraps", "Process Scraps", "", "", "if(!validateForm()) return false; if(setButtonPresses('main', 'BTN_PRESSED', 'processscrap')) processmain(this);");
    	mainForm.addExtraBackButton();
 			
	    mainForm.m_table_class = "form-table-hide";
	    multiForm.render_main();
     
	    curPage.bottom();
	    output.println("<script>document.f1.ITEMNUMBER_0.focus();</script>");

	    output.println("<script>changeQty();</script>");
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
	finally
	{
		if(custPage != null) {
	        custPage.close(); custPage = null;
		}
	}
%>
