<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*	
,java.util.*
,java.text.*
,java.io.*
,org.w3c.dom.*
,org.apache.log4j.*" 
%>

<%
	mde_custom_page		l_db		=	null;
	wds_oracle_sp		l_sp1		=	null;
	wds_oracle_sp		l_sp2		=	null;	
	wds_oracle_sp		l_sp3		=	null;
	wds_oracle_sp		l_sp4		=	null;
	wds_oracle_sp		l_sp5		=	null;
	
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");

	try
	{
		m_log = Logger.getLogger(wds_logging.class);	
		
		String pattern =  "Date in ISO8601 format: %d{ISO8601} %n";
        pattern += "Location of log event: %l %n";
        pattern += "Message: %m %n %n"; 
        
        PatternLayout layout = new PatternLayout(pattern);
        FileAppender appender = null;
        appender = new FileAppender(layout,"webgem05.app.log",false);
        m_log.addAppender(appender);
        m_log.setLevel((Level) Level.DEBUG);
        
	
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/ajax_BPorCategory.js\" type=\"text/javascript\"></script>");
		
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.

		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");		
		
		output.println("function validateForm(str)");				
		output.println("{");
		output.println("	if(str=='Transfer')");
		output.println(" 	{");	
		output.println("   		if(checkRequiredValues())");	
		output.println("   		{");			
		output.println("			document.pstf2.action = 'action_custom_invAllocation_Gen_request_transfer_p.jsp';");	
		output.println(" 			processmain(this);");
		output.println("   		}");		
		output.println(" 	}");	
		output.println("}");	
		
		output.println("function moreValules()");
		output.println("{");			
			output.println("document.pstf2.action = 'action_custom_invAllocation_Gen_request_transfer.jsp?self=Y&moreValue=Y';");				
			output.println("document.pstf2.submit();");
		output.println("}");	
		
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		

		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();
		
		if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
		
		
		//==============================================================================

	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">Inventory Allocation Transfer</div><br><br>");			
	 	output.println("<table class='specialProjectOuterTable' style='width:500px'><tr><td align=\"center\">");

		
		// create form		
		wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_invAllocation_Gen_request_transfer_p.jsp");
	    wds_form mainForm = multiForm.main_form();	
		mainForm.setM_form_width("500");
		mainForm.m_show_button=false;
		
		wds_form l_form1 = multiForm.push_form("f2");
	    l_form1.setM_form_width("770");

//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		Vector l_client_lov				=	new Vector();
		Vector l_DC_lov					=	new Vector();		
		Vector l_job_lov				=	new Vector();		

		Vector l_to_all_type_lov		=	new Vector();		
		Vector l_to_all_type_val_lov	=	new Vector();		
		
		Vector	displayCol				=	new Vector();		
		displayCol.add("BP_CAT_ID_");
		displayCol.add("BP_CAT_");
		displayCol.add("DIV_BP_CAT_VALUE_");
		displayCol.add("ALLOCATEDQTY_");
		displayCol.add("UNSHIPPEDQTY_");
		displayCol.add("SHIPPEDQTY_");
		displayCol.add("NETALLOCATEDQTY_");
		displayCol.add("TRANSFERALLOCATEDQTY_");
		displayCol.add("INVALLOCATIONID_");
		displayCol.add("BP_CAT_VALUE_");
		displayCol.add("VALID_FLAG_");
						
		
		Vector	l_Allocation_type	=	new Vector ();		
		l_Allocation_type.add(new wds_ro_pair ("Business Partner", "Business Partner"));
		l_Allocation_type.add(new wds_ro_pair ("BP Category", "BP Category"));
		
		Vector l_bp_cat_Value	=	new Vector();

		String	user_id					=	"";
		String	l_client				=	"";
		String	l_DC					=	""; 
		String	l_JobNo					=	""; 
		String	l_StockNo				=	"";

		String	l_InvId					=	"";
		String	l_InvallocationId		=	"";
		String	l_AllocationType		=	"";
		String	l_AllocationTypeName	=	"";
		String	l_AllocationValue		=	"";
		String	l_AllocationValueName	=	"";
		String	l_QTYNetAllocated		=	"";
		String	l_toAllocationType		=	"";
		String  l_FROM_BPCATID			=	"";
		
		String	strSearch_flag			=	"";
		String	strRefresh_flag			=	"";

		
		String[]	lstrArrOperands		=	new String[4];
		int rowCount 					= 	10;

		if( curPage.parameterExists( "self") && curPage.parameterExists("moreValue"))
		{
			int noRows = Integer.parseInt(curPage.getParameter( "NUMBEROFROWS"));
			rowCount = noRows + 5;
		}
			
		
		user_id					=	curPage.session().getValue("USER_ID");			
		l_client				=	curPage.getParameter( "CLIENT_LOV");
		l_DC					=	curPage.getParameter( "DC");
		l_JobNo					=	curPage.getParameter( "JOBNUMBER");
		l_StockNo				=	curPage.getParameter( "STOCK_NUMBER_LOV");
		strSearch_flag			=	curPage.getParameter("SEARCH_FLAG");	

		l_InvId					=	curPage.getParameter("INVID");
		l_InvallocationId		=	curPage.getParameter("INVALLOCATIONID");
		l_AllocationType		=	curPage.getParameter("ALLOCATIONTYPE");
		l_AllocationTypeName	=	curPage.getParameter("ALLOCATIONTYPENAME");
		l_AllocationValue		=	curPage.getParameter("ALLOCATIONVALUE");
		l_AllocationValueName	=	curPage.getParameter("ALLOCATIONVALUENAME");
		l_QTYNetAllocated		=	curPage.getParameter("QTYNETALLOCATED");	
		l_FROM_BPCATID			=	curPage.getParameter("FROM_BPCATID");	
		

		if(curPage.getParameter("TOALLOCATIONTYPE") == null)
			l_toAllocationType			=	"";		
		else
			l_toAllocationType			=	curPage.getParameter("TOALLOCATIONTYPE");	
		
		if(curPage.getParameter("REFRESH_FLAG") == null)
			strRefresh_flag			=	"N";		
		else
			strRefresh_flag			=	curPage.getParameter("REFRESH_FLAG");	

		System.out.println("Client : " + l_client);
		System.out.println(l_InvId);
		System.out.println(l_InvallocationId);
		System.out.println(l_AllocationType);
		
//========================================================================================================================
		// Creating Client LOV
		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);

//========================================================================================================================		
		// DC LOV 
		
		l_DC_lov   =  wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "FRM_INVENTORY_ALLOCATION.DC_LOV", l_client);
			
		//Job#
		l_job_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "FRM_INVENTORY_ALLOCATION.JOBNUMBER_LOV", l_client);
		

//=================== End of Getting Client =============================================

		wds_element lobjElement		=	null;			
		wds_element l_e1			=	null;
				

		wds_element l_e2 = null;
		multiForm.add(l_e2= new wds_sel_query(l_form1, true, "Client", "CLIENT_LOV",l_client, false, l_client_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		multiForm.add( l_e2= new wds_sel_query(l_form1, true, "DC", "DC", l_DC, false, l_DC_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		
		multiForm.add( l_e2= new wds_sel_query(l_form1, true, "Job Number", "JOBNUMBER", l_JobNo, false, l_job_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		multiForm.add(new wds_text( l_form1, true, "SKU Number", "STOCK_NUMBER_LOV",l_StockNo, false, 40, 40));
	
		multiForm.add(new wds_frm_separator ( l_form1));
		
		multiForm.add( new wds_hidden(l_form1, "CleinetId",l_client));		
		multiForm.add( new wds_hidden(l_form1, "INVID",l_InvId));
		multiForm.add( new wds_hidden(l_form1, "INVALLOCATIONID",l_InvallocationId));
		multiForm.add( new wds_hidden(l_form1, "ALLOCATIONTYPE",l_AllocationType));
		multiForm.add( new wds_hidden(l_form1, "ALLOCATIONTYPENAME",l_AllocationTypeName));
		multiForm.add( new wds_hidden(l_form1, "ALLOCATIONVALUE",l_AllocationValue));
		multiForm.add( new wds_hidden(l_form1, "ALLOCATIONVALUENAME",l_AllocationValueName));
		multiForm.add( new wds_hidden(l_form1, "QTYNETALLOCATED",l_QTYNetAllocated));
		multiForm.add( new wds_hidden(l_form1, "FROM_BPCATID",l_FROM_BPCATID));
				
		multiForm.add( new wds_hidden(l_form1, "NUMBEROFROWS",rowCount+""));
		multiForm.add( new wds_hidden(l_form1, "TOTALTRANSFER",""));
		
		multiForm.add(new wds_text( l_form1, true, "From Allocation Type", "fromAllocType",l_AllocationTypeName, false, 40, 40));
		multiForm.add(new wds_text( l_form1, true, "From Allocation Value", "fromAllocValue",l_AllocationValue+"-"+ l_AllocationValueName, false, 40, 40));
		multiForm.add(new wds_text( l_form1, true, "From Allocation Qty", "fromAllQty",l_QTYNetAllocated, false, 40, 40));
		
		multiForm.add(new wds_frm_separator ( l_form1));
			
		l_form1.m_table_class = "";
		
		wds_form form1 = multiForm.push_form("f1");
		
		
		wds_query l_new_matrix	= new wds_query(displayCol,rowCount);
		System.out.println("No Of Rows ============================ : "  + l_new_matrix.num_rows());		
		wds_element lobjE =	null;
		wds_element lobjElement1 =	null;
	    wds_element lobjElement2 =	null;
		
		for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
		{
			String strBPCatId			=  ""; 
			String strBPCat				=  "X"; 
			String strBPCatValue		=  ""; 
			String strAllocatedQty		=  ""; 
			String strUnShippedQty		=  ""; 
			String strShippedQty		=  ""; 
			String strNetAllocatedQty	=  ""; 
			String strTransferAllQty	=  "";
			String strInvAllocationId	=  "";
			
			
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+i, strBPCatId));
			
			
			multiForm.add(lobjElement1=new wds_sel_query( form1, false, "Allocation Type", ((String)displayCol.get(1))+i ,strBPCat, false, l_Allocation_type));			
			lobjElement1.setMoreAttrib( " onChange=\"javaScript:getBPorCategory(this,'"+i+"');\" ");
			
			wds_div bpCat = new wds_div(form1, false, "Business Partner/Business Partner Category", ((String)displayCol.get(2))+i, "", false, ((String)displayCol.get(2))+i); 
			String strOptionValue	=	"";
			String strSelect		=	"";

			strOptionValue += "<option selected value=\"-null-\"></option>";
			strSelect = "<select disabled id=\"H_BP_CAT_VALUE_"+i+"\" name=\"H_BP_CAT_VALUE_"+i+"\" onChange=\"getBPorCategoryDetails(this,'"+i+"');\">"+strOptionValue+"</select>";
			bpCat.setContent(strSelect);	
			multiForm.add(bpCat); 
			
			wds_div allocatedQty = new wds_div(form1, false, "Allocated Qty", ((String)displayCol.get(3))+i, "", false, ((String)displayCol.get(3))+i); 
			multiForm.add(allocatedQty); 
			
			wds_div unshippedQty = new wds_div(form1, false, "Unshipped Qty", ((String)displayCol.get(4))+i, "", false, ((String)displayCol.get(4))+i); 
			multiForm.add(unshippedQty); 
			
			wds_div shippedQty = new wds_div(form1, false, "Shipped Qty", ((String)displayCol.get(5))+i, "", false, ((String)displayCol.get(5))+i); 
			multiForm.add(shippedQty); 
			
			wds_div netAllocatedQty = new wds_div(form1, false, "Net Allocated Qty", ((String)displayCol.get(6))+i, "", false, ((String)displayCol.get(6))+i); 
			multiForm.add(netAllocatedQty); 
			
			multiForm.add(lobjE= new wds_text( form1, false, "Transfer Qty", ((String)displayCol.get(7))+i ,strAllocatedQty, false,10,10));
			lobjE.setMoreAttrib( " onBlur=\"setTotalTransfer(this);\" ");
			
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(8))+i, strInvAllocationId));
			
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(9))+i, ""));
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(10))+i, ""));
			
		}			
		if( curPage.parameterExists( "self"))
				multiForm.load_request( request);

		l_form1.render_all();		
	
		output.println("<table border=0 style=\"height: 130;width:770;\" cellpadding=\"0\" cellspacing=\"0\">");
			output.println("<tr><td colspan=\"7\">"); 
				output.println("<div style='margin-left:3px;'>");
				output.println("<table border=0 style=\"height: 130;width:770;\" cellpadding=\"0\" cellspacing=\"0\">");
					output.println("<tr><td>");		
						multiForm.render_all(l_new_matrix, displayCol.size());		
					output.println("</td></tr>");					
				output.println("</table>");
				output.println("</div>");
			output.println("</td></tr>");
			
			/*output.println("<tr><td colspan=\"7\">"); 
				output.println("<table border=0 style=\"width:770px;\" cellpadding=\"0\" cellspacing=\"0\">");
					output.println("<tr>");
						output.println("<td class=\"adjacent-form-label-cell\" colspan=\"7\" style=\"text-align:left;\">"); 	 			
							output.println("<input class=\"form-button\" type=\"button\" name=\"MOREVALUES\" value=\"   More Values   \" onclick=\"moreValules();\">");			
						output.println("</td>");					
					output.println("</tr>");
				output.println("</table>");
			output.println("</td></tr>");
			*/
			
			output.println("<tr><td colspan=\"7\">"); 
				output.println("<table border=0 style=\"width:760px;\" cellpadding=\"0\" cellspacing=\"0\">");
					output.println("<tr>");
						output.println("<td class=\"adjacent-form-label-cell\" colspan=\"6\" style=\"text-align:right;\">"); 	 			
							output.println("<b>Total :</b>");					
						output.println("</td>");
						output.println("<td id=\"idTotal\" class=\"read-only-value\" colspan=\"1\" style=\"text-align:right;width:50px\"></td>");
					output.println("</tr>");
				output.println("</table>");
			output.println("</td></tr>");
			
					
		
		output.println("</table>");
		
		output.println("</td>");
		output.println("</tr></table>");
		
		output.println("<table width=\"770px\" border=0 ><tr>");		
			output.println("<td width=\"28\">"); 	 			
				output.println("<input class=\"form-button\" type=\"button\" name=\"Transfer\" value=\"   Transfer   \" onclick=\"validateForm(this.name);\">");
				output.println("<input class=\"form-button\" type=\"button\" name=\"Back\" value=\"   Back   \" onclick=\"history.go( -1);\">");		
			output.println("</td>");
		output.println("</tr></table>");
		
		
		
		output.println("<br>");
		mainForm.addButton( "", "","", "", "");
		
		mainForm.m_table_class = "form-table-hide";
		
	    multiForm.render_main();
		
		
		curPage.bottom();
		output.add_skin(curPage.session());
	}
	 catch(wds_xml_session_exception e) {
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
