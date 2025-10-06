<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" 
%>

<%
	mde_custom_page l_db   = null;
	wds_oracle_sp   sp          = null;

	Vector dispositions = new Vector(3);
	String show = "";
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" "); 
	try 
	{
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
		
		output.println("<script src=\"csjs/action_custom_item_replenishment_sku_details.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.
		// javascript
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");

		output.println("function changeSku(skuObj) {");
		output.println("var skuval = skuObj.value; ");
		output.println("if( skuval != null) {");
		output.println(" url = \"action_custom_item_replenishment_by_sku_request.jsp?destArrLen=4&destArr0=ITEMDESC&destArr1=UNITMEASURE&destArr2=UNITMEASUREQTY&destArr3=UNITCOST&&SKU=\" + skuval + \"&itemNumberFieldName=\" + skuObj.name;;");
		output.println("	sendRequest(url); "); 
		output.println("}");
		output.println("}");



		output.println("function validateForm() {");
		/*output.println("if(document.f1.COSTCENTER.value=='' && document.f1.PROMOTIONCODE.value=='') {");
		output.println("	alert('Please enter cost center or promotion code');");
		output.println("return false;");
		output.println("}if(document.f1.WILLREORDER.value == 'YES' && document.f1.REORDERQTYREACHES.value=='') {");
		output.println("	alert('Please enter Reorder When Qty Reaches');");
		output.println("return false; }");
		*/
		output.println("try { ");
		output.println("var itdesc = document.f1.ITEMDESC.value;");
		output.println("if(itdesc.length > 60) {");
		output.println("alert('Item Description cannot be more than 60 characters'); return false;");
		output.println("}");


		output.println("var lUnitCost = document.f1.UNITCOST.value;");
		output.println("if(lUnitCost > 999999.99999) {");
        output.println("alert('Unit cost can only have six whole numbers and five decimal places'); return false; }");
        output.println("var l_parts = lUnitCost.split('.');");
        output.println("if(l_parts.length > 2) { alert(' Please enter valid Unit Cost'); return false; }");
        output.println("if( (l_parts.length == 2) && ((l_parts[0].length > 6) || (l_parts[1].length > 5)) ) { ");
        output.println("alert('Unit cost can only have six whole numbers and five decimal places'); return false; }");
        output.println("} catch(err) { ");
        output.println("alert('Invalid Unit cost'); return false; }");

		output.println(" processmain(this); ");
		output.println("}");
		
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	
		// print header
	    output.println("<div class=\"screen-description\">Item Replenishment Notification </div>");		 
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_item_replenishment_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();

	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector l_unitmeasure_lov		=	new Vector ();

		//=================== Unit of Measure =======================================		

		l_unitmeasure_lov.add(new wds_ro_pair ("EACH", "EACH"));
		l_unitmeasure_lov.add(new wds_ro_pair ("SET", "SET"));
		l_unitmeasure_lov.add(new wds_ro_pair ("CASE", "CASE"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PACK", "PACK"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PAD", "PAD"));
		
	/*	sp = new wds_oracle_sp(l_db.get_base_connection(),
								"frmMFInvReplenish.GetSKUInfo", 8);
 
  		sp.setString(curPage.session().getValue("CLIENT" ));	// 1	
  		
			sp.setString("F");  // 2   	      	
	 		sp.setOutString();			// 3	-	Description
	 		sp.setOutString();			// 4	-	unit_cost
	 		sp.setOutString();			// 5	-	Unit_Of_Measure
	 		sp.setOutString();			// 6	-	Uofm_Quantity
			sp.setOutInt();				// 7	-	ovn_sqlcode
			sp.setOutString();			// 8	-	ovc_sqlmesg
	 	
	 		sp.execute();
	 		
			int errorCode = sp.getOutInt(7);
			String str1 = String.valueOf(errorCode);

*/

		//=================== End Unit of Measure ===================================	

		/**
		 * Begin Form1
		 */
	    wds_form form1 = multiForm.push_form("f1");
		wds_sel_query l_e = null;
		
		if(request.getParameter("source") == null || !request.getParameter("source").trim().equalsIgnoreCase("back"))
		{
			session.removeAttribute("WG_ITEMNUMBER"); //3
			session.removeAttribute("WG_ITEMDESC"); //4
			session.removeAttribute("WG_UNITCOST"); //5
			session.removeAttribute("WG_COMMENT"); //6
			session.removeAttribute("WG_UNITMEASURE"); //7
			session.removeAttribute("WG_UNITMEASUREQTY"); //8
			session.removeAttribute("WG_SHIPPINGVENDOR"); //9
			session.removeAttribute("WG_MATERIALARRIVALDATE"); //10
			session.removeAttribute("WG_QUANTITY"); //11
			session.removeAttribute("WG_UPLOADIMAGE"); //12

		} //end if
		
		String lstrItemNum = "";
		if(session.getAttribute("WG_ITEMNUMBER") != null)
			lstrItemNum = (String)session.getAttribute("WG_ITEMNUMBER");
 	
		String lstrUnitCost = "";
		if(session.getAttribute("WG_UNITCOST") != null)
			lstrUnitCost = (String)session.getAttribute("WG_UNITCOST");
		
		String lstrComment = "";
		if(session.getAttribute("WG_COMMENT") != null)
			lstrComment = (String)session.getAttribute("WG_COMMENT");
		
		String lstrUnitMeasure = "";
		if(session.getAttribute("WG_UNITMEASURE") != null)
			lstrUnitMeasure = (String)session.getAttribute("WG_UNITMEASURE");
		
		String lstrItemDesc = "";
		if(session.getAttribute("WG_ITEMDESC") != null)
			lstrItemDesc = (String)session.getAttribute("WG_ITEMDESC");
		
		String lstrUmQty = "";
		if(session.getAttribute("WG_UNITMEASUREQTY") != null)
			lstrUmQty = (String)session.getAttribute("WG_UNITMEASUREQTY");
		
		String lstrShippingVend = "";
		if(session.getAttribute("WG_SHIPPINGVENDOR") != null)
			lstrShippingVend = (String)session.getAttribute("WG_SHIPPINGVENDOR");
		
		String lstrArrDt = "";
		if(session.getAttribute("WG_MATERIALARRIVALDATE") != null)
			lstrArrDt = (String)session.getAttribute("WG_MATERIALARRIVALDATE");
		
		String lstrQty = "";		
		if(session.getAttribute("WG_QUANTITY") != null)
			lstrQty = (String)session.getAttribute("WG_QUANTITY");

		String lstrUploadImg = "";
		if(session.getAttribute("WG_UPLOADIMAGE") != null)
			lstrUploadImg = (String)session.getAttribute("WG_UPLOADIMAGE");		
																	
			
		wds_element lobjElement = null;			
	    //multiForm.add(new wds_text(form1, false, "Item #", "itemNumber", lstrItemNum, true, 10, 100)); 

		wds_srch_text sku = new wds_srch_text(form1, false, "Item #", "itemNumber", lstrItemNum, true, 40, "392", "662", "", "");
	    sku.setMoreAttrib("onchange=\"this.value=this.value.toUpperCase();changeSku(this);\"");
		multiForm.add(sku);

	//	wds_div desc = new wds_div(form1, false, "<table border='0' cellpadding='0' cellspacing='0'><tr><th style='border:0px;width=80px;'>Description</th></tr></table>", "itemDesc", "", false, "desc0");
  	//	multiForm.add(desc); 

	    multiForm.add(new wds_text(form1, false, "Item Description", "itemDesc", "", true, 90, 240));   
   	    //lobjElement.setHelpText("(Max. 240 Chars)");  


		multiForm.add(new wds_text(form1, false, "Shipping Vendor", "shippingVendor", lstrShippingVend, true, 40, 100));   


		multiForm.add(l_e= new wds_sel_query(form1, false, "Unit of Measure", "unitMeasure", lstrUnitMeasure, true, l_unitmeasure_lov));   
		multiForm.add(new wds_int(form1, false, "Unit of Measure Quantity", "unitMeasureQty", lstrUmQty, true, 5, 100));
		multiForm.add(lobjElement = new wds_float(form1, false, "Unit Cost", "unitCost", lstrUnitCost, true, 10, 12));
		lobjElement.setHelpText("$");

		multiForm.add(new wds_date(form1, false, "Date When Material Will Arrive", "materialArrivalDate", lstrArrDt, true));
		
		multiForm.add(new wds_textarea(form1, false, "Comment", "comment", lstrComment, false, 1000, 5,90,"Soft")); 

		multiForm.add(new wds_int(form1, false, "Quantity", "quantity", lstrQty, true, 5, 100));
		multiForm.add(new wds_checkbox(form1, false, "Upload Image?", "uploadImage", lstrUploadImg, false));
		//form1.m_table_class = "itemnotificationRequestTable";
		
		multiForm.render_all();

//=====================Added the Buttons ===================================		

	    mainForm.addButton( "reset" ,  "Reset",        "", "", "location.href = '?reset=Y';");
		mainForm.addButton( "exit",	  "Back",         "", "", "location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
		mainForm.addButton("Save", "Submit", "", "", "validateForm();");
//=====================End of Buttons Section ===============================		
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
	 //   wds_properties.GetProperties().process_exception_email(e, "action_custom_action_view");
	} 
	finally
	{
    	if( l_db != null)
        	l_db.close();	
    	if( sp != null)
        	sp.closeStmt();
	}
%>
