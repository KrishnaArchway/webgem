<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
	mde_custom_page l_db   = null;
	wds_oracle_sp   l_sp1          = null;
	wds_oracle_sp   l_sp2          = null;

	// all the dispositions	
	Vector dispositions = new Vector(3);
	dispositions.add(new wds_ro_pair("Place Into Inventory", "Place Into Inventory"));
	dispositions.add(new wds_ro_pair("Destroy Balance Of Materials", "Destroy Balance Of Materials"));
	dispositions.add(new wds_ro_pair("Return Balance Of Materials", "Return Balance Of Materials"));
	
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	try 
	{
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
		output.println("	eval('obj = document.f2.' + _errorFieldName);");
		output.println("	obj.value = ''; obj.focus();");
		output.println("	destDivID = getTagContent(html, 'DESTDIVID');");
		output.println("	document.getElementById(destDivID).innerHTML = '';");
		output.println("}");
		output.println("function validateForm() {");
		// check for valid items
		output.println("	validItemCount = 0;");
		output.println("	for(i = 0; i < 20; i++) {");
		output.println("	profileexists = false;");
		output.println("		itemNum = eval('document.f2.ITEMNUMBER_' + i);");
		output.println("		disposition = eval('document.f2.DISPOSITION_' + i);");
		output.println("		segment = eval('document.f2.BUSSEGMENT_' + i);");
		output.println("		profile_type = eval('document.f2.PROFILETYPE_' + i);");
		output.println("		fixedqty = eval('document.f2.FIXEDQTY_' + i);");
		output.println("		useqty = eval('document.f2.USEQTY_' + i);");
		output.println("		if(profile_type != null && profile_type != 'null' && profile_type != '' && profile_type != 'undefined') { if(profile_type.value != 'undefined' && profile_type.value != '' && getSelectValue(profile_type) != '-null-') { profileexists = true; eval('document.pstf2.PROFILETYPE_' + i).value = getSelectValue(profile_type);} }");
		output.println("		if(!itemNum.value.isEmpty() || getSelectValue(disposition) != '-null-' || getSelectValue(segment) != '-null-' || profileexists == true){");
		output.println("			if(itemNum.value.isEmpty()) { alert('Item Number is empty.'); itemNum.focus(); return false;}");
		output.println("			if(getSelectValue(disposition) == '-null-') { alert('Please select disposition.'); disposition.focus(); return false;}");
		output.println("			if(getSelectValue(segment) == '-null-') { alert('Please select business segment.'); segment.focus(); return false;}");
		output.println("			if(profile_type != null && profile_type != 'null' && profile_type != '' && profile_type != 'undefined') { if(getSelectValue(profile_type) == '-null-') { alert('Please select profile type.'); profile_type.focus(); return false;} }");
		output.println("			if(useqty.checked == true && !fixedqty.value.isEmpty()) { alert('Please uncheck Use Profile Quantity or remove Fixed Quantity'); fixedqty.focus(); return false;}");		
		output.println("			if(useqty.checked == false && fixedqty.value.isEmpty()) { alert('Please check Use Profile Quantity or enter Fixed Quantity'); fixedqty.focus(); return false;}");		
		output.println("			validItemCount++; ");
		output.println("		} ");
 		output.println("	}");
		output.println("	if(validItemCount == 0) {");
		output.println("		alert('At least one item must be specified.');");
		output.println("		return false;");
		output.println("	}");
 		// check if the distribution date is greater than today's date.
 		output.println("	");
 		output.println("	distributionDateObj = document.f1.DISTRIBUTIONDATE;");
 		output.println("	if(!greaterThanDate(distributionDateObj, 'Distribution Date', 1)) {");
 		output.println("		return false;"); 
 		output.println("	}");
 		output.println("	return true;");
		output.println("}");
		
		output.println("function changeProfileType(busSegObj, index) {");
		output.println("if(busSegObj.value == '-null-') { var probj = document.getElementById('PROFILETYPE_'+index);");
		output.println("if(probj != null) { ");
		output.println("probj.style.display = 'none'"); 
		output.println("probj.value = null } return false; }");
		output.println("	url = \"action_get_profiletype_by_bussegment_request.jsp?destDivID=proftype_\" + index + \"&bussegment=\" + busSegObj.value + \"&busSegmentFieldName=\" + busSegObj.name+\"&index=\"+index;");
		output.println("	sendRequest(url); "); 
		output.println("}");
		output.println("</script>");
			
		//=============================================================================
	    // Page Header
    	//=============================================================================
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();
	    if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">Request a Distribution</div>");
	 	
	 	output.println("<table class='distributionRequestOuterTable'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_mf_distribution_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();
		//mainForm.add( new wds_hidden( mainForm, "BUS_SEGMENT",""));
		//mainForm.add( new wds_hidden( mainForm, "CLIENT","20"));
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    if( curPage.isDebug()) output.println( "<h3>Getting owner group vector</h3>");
    	
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFInvDistributeSpc.Inv_Owner_Grp_Lov",4);
    	l_sp1.setString(curPage.session().getValue("CLIENT" )); //1
    	int l_iIdxCur = l_sp1.setOutCursor(); //2
    	l_sp1.setOutString();		//3
		l_sp1.setOutString();       //4
    	l_sp1.execute();

		String errorCode = l_sp1.getOutString(3);
	 	String errorMsg = l_sp1.getOutString(4);
		Vector l_group_lov = new Vector ();
		if(errorCode != null && !errorCode.equals("0")) 
		{
			throw new Exception(errorMsg);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_group_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Owner Groups", l_group_lov );
		}
	    
		if( curPage.isDebug()) output.println( "<h3>Getting business segments</h3>");
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFInvDistributeSpc.Business_Segment_Lov",4);
    	l_sp2.setString(curPage.session().getValue("CLIENT" ));  //1
    	l_sp2.setOutCursor(); //2
    	l_sp2.setOutString(); //3	
		l_sp2.setOutString(); //4
    	l_sp2.execute();
    	
    	errorCode = l_sp2.getOutString(3);
	 	errorMsg = l_sp2.getOutString(4);
		Vector l_segment_lov = new Vector ();
		if(errorCode != null && !errorCode.equals("0")) 
		{
			throw new Exception(errorMsg);
 		} 
 		else 
 		{
	        wds_query l_sp2_query = l_sp2.getQuery();
	        l_sp2.closeStmt();
	        if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
	        
	        for( int i = 0; i < l_sp2_query.num_rows(); ++i)
	        {
	            l_segment_lov.add( new wds_ro_pair(l_sp2_query.col( i, 0).getString(),l_sp2_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Business Segments", l_segment_lov );
		}
	    wds_sel_query l_e = null;
  
		/**
		 * Begin Form1
		 */
	    wds_form form1 = multiForm.push_form("f1");
 	 
	    multiForm.add(new wds_text(form1, false, "Contact Name", "contactName", "", true, 40, 100));   
	    multiForm.add(new wds_phone_num(form1, false, "Contact Phone", "contactPhone", "", true, 20)); 
	    multiForm.add(new wds_email_addr(form1, false, "Contact Email Address", "contactEmail", "", true, 40)); 
	    multiForm.add(new wds_sel_query(form1, false, "Inventory Owner Group", "ownerGroup", "", true, l_group_lov));   
	    multiForm.add(new wds_text(form1, false, "Cost Center", "costCenter", "", true, 8));
	    multiForm.add(new wds_text(form1, false, "Program Name", "programName", "", true, 40, 40)); 
 		multiForm.add(new wds_date(form1, false, "Distribution Date", "distributionDate", "", true));

 	 	multiForm.add(new wds_frm_separator(form1));
 	
		form1.m_table_class = "distributionRequestTable";		
  	    multiForm.render_all();
	 	/**
	 	 * Begin Form2
	 	 */
	    wds_form form2 = multiForm.push_form("f2");
 
	
		String columns [] = new String [] {"itemNumber_", "disposition_", "busSegment_","profileType_","useQty_","fixedQty_"};
		
		// load matrix
		Vector itemValues = new Vector(6);
		for(int i = 0; i < 6; i++) {
			itemValues.add("");
		}

	    wds_query items = new wds_query(itemValues, 20);	  
	 
	    for(int l_idx = 0; l_idx < items.num_rows(); ++l_idx) {
			multiForm.add(new wds_srch_text(form2, false, "Item#", columns[0] + l_idx, "", false, 14, "392", "662", "", ""));
	    	multiForm.add(new wds_sel_query(form2, false, "Disposition of Materials", columns[1] + l_idx, "", false, dispositions));
	    	l_e = new wds_sel_query(form2, false, "Business Segment", columns[2] + l_idx, "", false, l_segment_lov);
	    	l_e.setMoreAttrib("onchange=\"changeProfileType(this, " + l_idx + ");\"");
	    	multiForm.add(l_e);
	    	wds_div protype = new wds_div(form2, false, "<table border='0' cellpadding='0' cellspacing='0' width='100%'><tr><th style='border:0px'>Profile Type</th></tr></table>", columns[3] + l_idx, "", false, "proftype_" + l_idx);
	    	protype.setMoreAttrib("style='width:150px;'");
	    	multiForm.add(protype);
  		  	multiForm.add(new wds_checkbox(form2, false, "Use Profile Quantity?", columns[4] + l_idx, "", false));
			multiForm.add(new wds_text(form2, false, "Fixed Quantity", columns[5] + l_idx, "", false, 10, 100));
		}
	    form2.load_grid_values(items);
	     
	    output.println("<div class='distributionRequestTable' style='margin-left:3px'>");
 	    output.println("<table border=0 style=\"height: 125;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:125;width:100%;\">");
	    multiForm.render_all(items, columns.length);
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");
 		
 		/**
 		 * Begin Form3
 		 */
	  	wds_form l_form3 = multiForm.push_form("f3");
 		multiForm.add(new wds_frm_separator(l_form3));
 		multiForm.add(new wds_frm_txt(l_form3, "Exclude Business Partners from Distribution:", "staticHelper"));
 		l_form3.m_table_class = "distributionRequestTable";
		multiForm.render_all();

 		/**
 		 * Begin Form4
 		 */
	  	wds_form l_form4 = multiForm.push_form("f4");
		String bpcolumns [] = new String [] {"businessPartner_"};
		// load matrix
		Vector bpValues = new Vector(1);
		bpValues.add("");

	    wds_query bpnos = new wds_query(bpValues, 100);	  
	 
	    for(int l_idx = 0; l_idx < bpnos.num_rows(); ++l_idx) {
			multiForm.add(new wds_srch_text(l_form4, false, "Business Partner#", bpcolumns[0] + l_idx, "", false, 10, "495", "668", "", ""));
		}	 
	    l_form4.load_grid_values(bpnos);
	     
	    output.println("<div class='distributionRequestTable' style='margin-left:3px'>");
 	    output.println("<table border=0 style=\"height: 125; width: 135\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:125; width: 135\">");
	    multiForm.render_all(bpnos, bpcolumns.length);
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");

		/**
 		 * Begin Form5
 		 */
		wds_form l_form5 = multiForm.push_form("f5");
		wds_element bptext = null;
		l_form5.add(bptext = new wds_frm_txt(l_form5, "Exclude Business Partners from Distribution: (Comma separated values)", "staticHelper"));
		//bptext.setHelpText("(Comma separated values)");
		
		wds_textarea excludelist = new wds_textarea(l_form5, false, "", "excludelist", "", false, 4000, 3, 138, "");
	 	excludelist.setAllCols(true); 
	 	multiForm.add(excludelist);	 
	 	
	 	multiForm.add(new wds_frm_separator(l_form5));
	 	
	 	multiForm.add(new wds_frm_txt(l_form5, "Special Instructions:", "staticHelper"));
	 	
	 	wds_textarea instruction = new wds_textarea(l_form5, false, "", "instruction", "", false, 4000, 3, 138, "");
	 	instruction.setAllCols(true); 
	 	multiForm.add(instruction);	
 		
 		l_form5.m_table_class = "distributionRequestTable";
 		 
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
	finally
	{
    	if( l_db != null)
        	l_db.close();
        if( l_sp2 != null)
        	l_sp2.closeStmt();
    	if( l_sp1 != null)
        	l_sp1.closeStmt();
	}
%>
