<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" 
%>

<%
	mde_custom_page l_db   = null;
	wds_oracle_sp   l_sp1          = null;
	wds_oracle_sp   l_sp2          = null;
	wds_oracle_sp   l_sp3          = null;
	wds_oracle_sp   l_sp4          = null;
	wds_oracle_sp   l_sp5          = null;
	wds_oracle_sp   l_sp6          = null;

	Vector dispositions = new Vector(3);
	String show = "";
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" "); 
	try 
	{
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.
		// javascript
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");

		output.println("function validateForm() {");
		output.println("if(document.f1.COSTCENTER.value=='' && document.f1.PROMOTIONCODE.value=='') {");
		output.println("	alert('Please enter cost center or promotion code');");
		output.println("return false;");
		output.println("}if(document.f1.WILLREORDER.value == 'YES' && document.f1.REORDERQTYREACHES.value=='') {");
		output.println("	alert('Please enter Reorder When Qty Reaches');");
		output.println("return false; }");
		output.println("try { ");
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
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();
		/*show = (String)request.getParameter("show");
		if(show==null)
			show="N";
		String itemNo="";
		if(show.equals("Y"))
			itemNo= request.getParameter("ITEMNUMBER");
*/
	    if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">Incoming Item Notification </div>");	

	 
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_item_notification_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();

	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector l_brand_lov				=	new Vector ();
		Vector l_materialtype_lov		=	new Vector ();
		Vector l_invenownergroup_lov	=	new Vector ();
		Vector l_unitmeasure_lov		=	new Vector ();
		Vector l_itemorder_lov			=	new Vector ();
		Vector l_leadtime_lov			=	new Vector ();
		Vector l_before_push_lov		=	new Vector ();
		Vector l_department_lov			=	new Vector ();


		//=================== Getting Brands =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Brands vector</h3>");
		
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFSTOCKDETAIL.BRAND_LOV",4);
    	l_sp1.setString(curPage.session().getValue("CLIENT" )); //1
    	int l_iIdxCur1 = l_sp1.setOutCursor(); //2
    	l_sp1.setOutString();		//3
		l_sp1.setOutString();       //4
    	l_sp1.execute();

		String errorCode1 = l_sp1.getOutString(3);
	 	String errorMsg1 = l_sp1.getOutString(4);
		
		if(errorCode1 != null && !errorCode1.equals("0")) 
		{
			throw new Exception(errorMsg1);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_brand_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Brand", l_brand_lov );
		}
	    
		//=================== End of Getting Brands =============================
		
		//=================== Getting Material Type =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Material Type vector</h3>");
		
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFSTOCKDETAIL.MAT_TYPE_LOV",4);
    	l_sp2.setString(curPage.session().getValue("CLIENT" )); //1
    	int l_iIdxCur2 = l_sp2.setOutCursor(); //2
    	l_sp2.setOutString();		//3
		l_sp2.setOutString();       //4
    	l_sp2.execute();

		String errorCode2 = l_sp2.getOutString(3);
	 	String errorMsg2 = l_sp2.getOutString(4);
		
		if(errorCode2 != null && !errorCode2.equals("0")) 
		{
			throw new Exception(errorMsg2);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp2.getQuery();
	        l_sp2.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_materialtype_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Material Type", l_materialtype_lov );
		}
	    
		//=================== End of Getting Material Type =============================
		

		//=================== Getting Inventory Owner Group =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Inventory Owner Group vector</h3>");
		    	
		wds_query     l_sp1_query1      = l_db.db().select( "select a.REPORTING_LEVEL_ID||'|'||CLIENT, a.DESCRIPTION from REPORTING_LEVELS a where 1=1 and a.CLIENT = "+curPage.session().getValue("CLIENT" )+" AND UPPER(a.DESCRIPTION) LIKE 'OWNER%'  AND UPPER(a.DESCRIPTION) != 'OWNER - INTERNAL' AND a.VALID_FLAG = 'Y' order by UPPER(a.description)");

		
      	l_invenownergroup_lov = l_db.db().nameValueVector( l_sp1_query1);
	    
		//=================== End of Getting Inventory Owner Group =============================		
		 
		//=================== Getting Order Type =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Order Type vector</h3>");
		
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFSTOCKDETAIL.REP_LVL_LOV2",4);
    	l_sp3.setString(curPage.session().getValue("CLIENT" ));  //1
    	int l_iIdxCur3 = l_sp3.setOutCursor(); //2
    	l_sp3.setOutString();		//3
		l_sp3.setOutString();       //4
    	l_sp3.execute();

		String errorCode3 = l_sp3.getOutString(3);
	 	String errorMsg3 = l_sp3.getOutString(4);
		
		if(errorCode3 != null && !errorCode3.equals("0")) 
		{
			throw new Exception(errorMsg3);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp3.getQuery();
	        l_sp3.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp3.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_before_push_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Material Type", l_before_push_lov );
		}
	    
		//=================== End of Getting Order Type =============================

		//=================== Getting Department =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Department vector</h3>");
		
    	l_sp6 = new wds_oracle_sp(l_db.get_base_connection(), "WG_COMMON_LOV_PKG.DEPARTMENT_LOV",4);
    	l_sp6.setString(curPage.session().getValue("CLIENT" )+"|A"); //1
    	int l_iIdxCur6 = l_sp6.setOutCursor(); //2
    	l_sp6.setOutString();		//3
		l_sp6.setOutString();       //4
    	l_sp6.execute();

		String errorCode6	= l_sp6.getOutString(3);
	 	String errorMsg6	= l_sp6.getOutString(4);
		
		if(errorCode6 != null && !errorCode6.equals("0")) 
		{
			throw new Exception(errorMsg6);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp6.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_department_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Brand", l_brand_lov );
		}
	    
		//=================== End of Department =============================
		



		//=================== Unit of Measure =======================================		

		l_unitmeasure_lov.add(new wds_ro_pair ("SHEET", "SHEET"));
		l_unitmeasure_lov.add(new wds_ro_pair ("CASE", "CASE"));
		l_unitmeasure_lov.add(new wds_ro_pair ("BOX", "BOX"));
		l_unitmeasure_lov.add(new wds_ro_pair ("EACH", "EACH"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PACK", "PACK"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PAD", "PAD"));
		l_unitmeasure_lov.add(new wds_ro_pair ("SET", "SET"));
		//=================== End Unit of Measure ===================================	
		
		//=================== Unit of Measure =======================================		

		l_itemorder_lov.add(new wds_ro_pair ("YES", "YES"));
		l_itemorder_lov.add(new wds_ro_pair ("NO", "NO"));
		//=================== End Unit of Measure ===================================	

		//=================== Unit of Measure =======================================		

		l_leadtime_lov.add(new wds_ro_pair ("DAYS", "DAY(S)"));
		l_leadtime_lov.add(new wds_ro_pair ("WEEKS", "WEEK(S)"));
		l_leadtime_lov.add(new wds_ro_pair ("MONTHS", "MONTH(S)"));
		l_leadtime_lov.add(new wds_ro_pair ("YEARS", "YEAR(S)"));
		//=================== End Unit of Measure ===================================	
		
		/**
		 * Begin Form1
		 */
	    wds_form form1 = multiForm.push_form("f1");
		wds_sel_query l_e = null;
		
		if(request.getParameter("source") == null || !request.getParameter("source").trim().equalsIgnoreCase("back"))
		{
			session.removeAttribute("WG_ITEMNUMBER");
			session.removeAttribute("WG_INVENTORYOWNERGROUP"); //3
			session.removeAttribute("WG_UNITCOST"); //6
			session.removeAttribute("WG_LEADTIMES"); //7
			session.removeAttribute("WG_COMMENT"); //8
			session.removeAttribute("WG_UNITMEASURE"); //9
			session.removeAttribute("WG_ITEMDESC"); //10
			session.removeAttribute("WG_COSTCENTER"); //11
			session.removeAttribute("WG_UNITMEASUREQTY"); //12
			session.removeAttribute("WG_MAXORDERQTY"); //13
			session.removeAttribute("WG_SHIPPINGVENDOR"); //14
			session.removeAttribute("WG_MATERIALARRIVALDATE"); //15
			session.removeAttribute("WG_QUANTITY"); //16
			session.removeAttribute("WG_WILLREORDER"); //17
			session.removeAttribute("WG_BEFORE_PUSH"); //18
			session.removeAttribute("WG_ITEMDISTRIBUTION"); //19
			session.removeAttribute("WG_AFTER_PUSH"); //20
			session.removeAttribute("WG_PROMOTIONCODE"); //21
			session.removeAttribute("WG_LEADDESC"); //22
			session.removeAttribute("WG_UPLOADIMAGE"); //23
			session.removeAttribute("WG_BRAND"); //24
			session.removeAttribute("WG_MATERIALTYPE"); //25
			session.removeAttribute("WG_REORDERQTYREACHES"); //26
			session.removeAttribute("WG_EMAILID"); //27
		} //end if
		
		String lstrItemNum = "";
		if(session.getAttribute("WG_ITEMNUMBER") != null)
			lstrItemNum = (String)session.getAttribute("WG_ITEMNUMBER");
 		String lstrInvGroup = "";
		if(session.getAttribute("WG_INVENTORYOWNERGROUP") != null)
			lstrInvGroup = (String)session.getAttribute("WG_INVENTORYOWNERGROUP");
		
		String lstrDepartment = "";
		if(session.getAttribute("WG_DEPARTMENT") != null)
			lstrDepartment = (String)session.getAttribute("WG_DEPARTMENT");
			
		String lstrUnitCost = "";
		if(session.getAttribute("WG_UNITCOST") != null)
			lstrUnitCost = (String)session.getAttribute("WG_UNITCOST");
		String lstrLeadTimes = "";
		if(session.getAttribute("WG_LEADTIMES") != null)
			lstrLeadTimes = (String)session.getAttribute("WG_LEADTIMES");
		String lstrComment = "";
		if(session.getAttribute("WG_COMMENT") != null)
			lstrComment = (String)session.getAttribute("WG_COMMENT");
		String lstrUnitMeasure = "";
		if(session.getAttribute("WG_UNITMEASURE") != null)
			lstrUnitMeasure = (String)session.getAttribute("WG_UNITMEASURE");
		String lstrItemDesc = "";
		if(session.getAttribute("WG_ITEMDESC") != null)
			lstrItemDesc = (String)session.getAttribute("WG_ITEMDESC");
		String lstrCC = "";
		if(session.getAttribute("WG_COSTCENTER") != null)
			lstrCC = (String)session.getAttribute("WG_COSTCENTER");
		String lstrUmQty = "";
		if(session.getAttribute("WG_UNITMEASUREQTY") != null)
			lstrUmQty = (String)session.getAttribute("WG_UNITMEASUREQTY");
		String lstrMaxQty = "";
		if(session.getAttribute("WG_MAXORDERQTY") != null)
			lstrMaxQty = (String)session.getAttribute("WG_MAXORDERQTY");
		String lstrShippingVend = "";
		if(session.getAttribute("WG_SHIPPINGVENDOR") != null)
			lstrShippingVend = (String)session.getAttribute("WG_SHIPPINGVENDOR");
		String lstrArrDt = "";
		if(session.getAttribute("WG_MATERIALARRIVALDATE") != null)
			lstrArrDt = (String)session.getAttribute("WG_MATERIALARRIVALDATE");
		String lstrQty = "";
		if(session.getAttribute("WG_QUANTITY") != null)
			lstrQty = (String)session.getAttribute("WG_QUANTITY");
		String lstrWillReorder = "";
		if(session.getAttribute("WG_WILLREORDER") != null)
			lstrWillReorder = (String)session.getAttribute("WG_WILLREORDER");
		String lstrBeforePush = "";
		if(session.getAttribute("WG_BEFORE_PUSH") != null)
			lstrBeforePush = (String)session.getAttribute("WG_BEFORE_PUSH");
		String lstrItemDist = "";
		if(session.getAttribute("WG_ITEMDISTRIBUTION") != null)
			lstrItemDist = (String)session.getAttribute("WG_ITEMDISTRIBUTION");																																													
		String lstrAfterPush = "";
		if(session.getAttribute("WG_AFTER_PUSH") != null)
			lstrAfterPush = (String)session.getAttribute("WG_AFTER_PUSH");			
		String lstrPromotion = "";
		if(session.getAttribute("WG_PROMOTIONCODE") != null)
			lstrPromotion = (String)session.getAttribute("WG_PROMOTIONCODE");			
		String lstrLeadDesc = "";
		if(session.getAttribute("WG_LEADDESC") != null)
			lstrLeadDesc = (String)session.getAttribute("WG_LEADDESC");
		String lstrUploadImg = "";
		if(session.getAttribute("WG_UPLOADIMAGE") != null)
			lstrUploadImg = (String)session.getAttribute("WG_UPLOADIMAGE");
		String lstrBrand = "";
		if(session.getAttribute("WG_BRAND") != null)
			lstrBrand = (String)session.getAttribute("WG_BRAND");
		String lstrMatType = "";
		if(session.getAttribute("WG_MATERIALTYPE") != null)
			lstrMatType = (String)session.getAttribute("WG_MATERIALTYPE");
		String lstrReorderQty = "";
		if(session.getAttribute("WG_REORDERQTYREACHES") != null)
			lstrReorderQty = (String)session.getAttribute("WG_REORDERQTYREACHES");
		String lstrEmail = "";
		if(session.getAttribute("WG_EMAILID") != null)
			lstrEmail = (String)session.getAttribute("WG_EMAILID");
		else
			lstrEmail = l_db.db().selectValueString( "select bp.bill_to_e_mail from business_partner bp where bp.status = 'A' and bp.business_partner_type != 'CU' and bp.bill_to_e_mail is not null and rownum = 1 and bp.login_user_id = '" +curPage.session().getValue("USER_ID")+"'" );																					
			
		wds_element lobjElement = null;			
	    multiForm.add(new wds_text(form1, false, "Item #", "itemNumber", lstrItemNum, true, 10, 40)); 
	    multiForm.add(lobjElement = new wds_text(form1, false, "EStore Item Descr", "itemDesc", lstrItemDesc, true, 40, 240));   
   	    lobjElement.setHelpText("(Max. 240 Chars)");  
		multiForm.add(new wds_sel_query(form1, false, "Brand", "brand", lstrBrand, true, l_brand_lov));   
		multiForm.add(new wds_sel_query(form1, false, "Material Type", "materialtype", lstrMatType, true, l_materialtype_lov));   
		multiForm.add(new wds_sel_query(form1, false, "Inventory Owner Group", "inventoryOwnerGroup", lstrInvGroup, true, l_invenownergroup_lov));   

		multiForm.add(new wds_sel_query(form1, false, "Department", "department", lstrDepartment, true, l_department_lov));   
		
		multiForm.add(new wds_text(form1, false, "Cost Center", "costCenter", lstrCC, false, 40, 100));
		multiForm.add(new wds_text(form1, false, "Promotion Code", "promotionCode", lstrPromotion, false, 40, 100));
		multiForm.add(l_e= new wds_sel_query(form1, false, "Unit of Measure", "unitMeasure", lstrUnitMeasure, true, l_unitmeasure_lov));   
		multiForm.add(new wds_int(form1, false, "Unit of Measure Quantity", "unitMeasureQty", lstrUmQty, true, 5, 100));
		multiForm.add(lobjElement = new wds_float(form1, false, "Unit Cost", "unitCost", lstrUnitCost, true, 10, 12));
		lobjElement.setHelpText("$");
		multiForm.add(new wds_int(form1, false, "Max. Monthly Order Quantity", "maxOrderQty", lstrMaxQty, true, 5, 100));
		multiForm.add(new wds_textarea(form1, false, "Comment", "comment", lstrComment, false, 1000, 5,90,"Soft")); 

		multiForm.add(new wds_text(form1, false, "Shipping Vendor", "shippingVendor", lstrShippingVend, true, 40, 100));   
		multiForm.add(new wds_date(form1, false, "Date When Material Will Arrive", "materialArrivalDate", lstrArrDt, true));
		multiForm.add(new wds_int(form1, false, "Quantity", "quantity", lstrQty, true, 5, 100));
		multiForm.add(new wds_sel_query(form1, false, "Will This Item be Reordered?", "willReorder", lstrWillReorder, true, l_itemorder_lov));

		multiForm.add(new wds_int(form1, false, "Reorder When Qty Reaches", "reorderQtyReaches", lstrReorderQty, false, 10, 100));		
		multiForm.add(new wds_int(form1, false, "Lead Time", "leadTimes", lstrLeadTimes, false, 10, 100));	
		
		wds_sel_query leadDesc = new wds_sel_query(form1, false, " ", "leadDesc", lstrLeadDesc, false, l_leadtime_lov);
	   	leadDesc.setAppend();
	   	multiForm.add(leadDesc);	
		multiForm.add(new wds_cb_values(form1, false, "Who Can Order Before Push?","before_push",     lstrBeforePush,    true, l_before_push_lov));

		multiForm.add(new wds_cb_values(form1, false, "Who Can Order After Push?","after_push",     lstrAfterPush,    true, l_before_push_lov));

		multiForm.add(new wds_checkbox(form1, false, "Is this Item for Distribution?", "itemDistribution", lstrItemDist, true));
		
//Added by Shrinivas per the heat ticket# 115341 on 02/09/2009.
		multiForm.add(new wds_hidden(form1, "UPLOADIMAGE", lstrUploadImg));
//		multiForm.add(new wds_checkbox(form1, false, "Upload Image?", "uploadImage", lstrUploadImg, false));
//Ended by Shrinivas per the heat ticket# 115341 on 02/09/2009.
		
		multiForm.add(new wds_email_addr(form1, false, "Contact Email Address", "emailid", lstrEmail, true, 40, 40)); 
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
		if( l_sp3 != null)
        	l_sp3.closeStmt();
        if( l_sp2 != null)
        	l_sp2.closeStmt();
    	if( l_sp1 != null)
        	l_sp1.closeStmt();
	}
%>
