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
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");

	try 
	{	
		session.removeAttribute("SKU");	
		session.removeAttribute("CLIENTNAME");	
		
		for(int i=1; i<26; i++)
		{
			session.removeAttribute("OP_RAND_"+i);	
		}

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

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.

		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");

		output.println("function validateForm(str) {");						
		output.println(" if(str=='Search')");
		output.println(" {");
			output.println("document.pstmain2.SEARCH_FLAG.value = 'Y';");	
			output.println("document.pstmain2.action = 'action_custom_ssm_search_request.jsp';");	
			output.println(" processmain2(this);");
		output.println(" }");
		output.println(" else if(str=='newskusetup')");
		output.println(" {");
			output.println("document.pstmain1.MODE.value = 'NEW';");		
			output.println("document.pstmain1.action = 'action_custom_ssm_search_request_p.jsp';");	
			output.println(" processmain1(this);");
			output.println(" }");	
		output.println("}");	

		output.println("function processLink(Mode,ssmNomId,NomId,stkNo) {");						
//		output.println("function processLink(Mode,ssmNomId,NomId,stkNo,stkDesc) {");						
			//output.println("document.pstmain1.action = 'action_custom_ssm_search_request_p.jsp?MODE='+Mode+'&SSM_NOM_ID='+ssmNomId+'&NOM_ID='+NomId+'&STOCK_NUMBER='+stkNo+'&STOCK_DESC='+stkDesc;");	
			//output.println("document.pstmain1.action = 'action_custom_ssm_search_request_p.jsp?MODE='+Mode+'&SSM_NOM_ID='+ssmNomId+'&NOM_ID='+NomId+'&STOCK_NUMBER='+stkNo;");	
			output.println("document.pstmain1.action = 'action_custom_ssm_search_request_p.jsp?MODE='+Mode+'&SSM_NOM_ID='+ssmNomId+'&NOM_ID='+NomId+'&STOCK_NUMBER='+(stkNo.replace('~', '%5C'));");
//			output.println(" alert(document.pstmain1.CLIENT.value);");			
			output.println(" processmain1(this);");			

		output.println("}");
	
	/*  
		// This is commented beacuse it should be done in third phase

		output.println("function setSKU()");
		output.println("{");
		output.println("document.pstmain1.NEWSKU.value = 'Y';");
		output.println("document.pstmain1.action = 'action_custom_ssm_search_request.jsp';");	
		output.println(" processmain1(this);");
		output.println("}");
*/
		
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
	    output.println("<div class=\"screen-description\">SKU Setup and Maintenance</div><br><br>");	
	    // create form
		
		wds_form l_form1 = new wds_form( output, "main1", "");
		wds_form l_form2 = new wds_form( output, "main2", "");
	    

//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		Vector l_client_lov				=	new Vector();
		Vector l_Status_lov				=	new Vector();		
		Vector l_Sku_Desc_Operator_lov	=	new Vector();		
		Vector orderByOptions			=	new Vector();
		Vector sortByOptions			=	new Vector(2);
		Vector previewOptions			=	new Vector(2);
//		Added by Shrinivas for Phase-3		
		Vector	l_SkuStatus				=	new Vector();


		String	lstrArrCols[]			=	new String[] {
															"STOCK_NUMBER", 
															"DESCRIPTION",
															"SSM_STATUS",
															"OPEN_DATE",
															"SENT_DATE",
															"APPROVE_DATE",
															"REJECT_DATE",
															"SKU_STATUS",
															
														};
		String	user_id					=	"";
		String	l_client				=	"";
		String	strSearch_flag			=	"";

		String	lstrClientOpt			=	"";
		String	lstrSkuNum				=	"";
		String	lstrSkuDesc				=	"";
		String	lstrStatus				=	"";
		String	lstrOpenDt				=	"";
		String	lstrRejectDt			=	"";
		String	lstrAppReqDt			=	"";
		String	lstrApprovedDt			=	"";
		String	lstrCancelDt			=	"";


		String[]	lstrArrOperators	=	new String[]{
													"EQ",
													"EQ",
													"EQ",
													"GE",
													"GE",
													"GE",
													"GE",
													"GE",
													"EQ",  //Changes done for Phase-2
												};
		
		String[]	lstrArrOperands		=	new String[8];
		

				
		
		user_id					=	curPage.session().getValue("USER_ID");			
		l_client				=	curPage.session().getValue( "CLIENT");

		strSearch_flag			=	curPage.getParameter("SEARCH_FLAG");		
		
		if( curPage.parameterExists( "CLIENT"))
		{
			l_client = curPage.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		orderByOptions.add(new wds_ro_pair("n.stock_number", "Stock Number"));
		sortByOptions.add(new wds_ro_pair("ASC", "Ascending"));
		previewOptions.add(new wds_ro_pair("SCR", "On Screen"));

//=====================================================================================
// Creating Client LOV

		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);
		   
//=================== End of Getting Client =============================================	

//=====================================================================================		
//Creating Status LOV
		l_Status_lov.add(new wds_ro_pair ("ALL", "All"));
		l_Status_lov.add(new wds_ro_pair ("O", "Open"));
		l_Status_lov.add(new wds_ro_pair ("S", "Sent for Approval"));
	// Commented as per the heat ticket# 126369
	//	l_Status_lov.add(new wds_ro_pair ("A", "Approved"));

		l_Status_lov.add(new wds_ro_pair ("R", "Rejected"));
//=================== End of Status ================================
	
	
/* Changes done for Phase-3*/	
//==================================================================	
//Creating Sku Status Lov	
		l_SkuStatus.add(new wds_ro_pair ("ALL", "All"));
		l_SkuStatus.add(new wds_ro_pair ("A", "Active Only"));
		l_SkuStatus.add(new wds_ro_pair ("I", "Inactive Only"));
//=================== End of SKU Status ============================
	
	
	
//==================================================================
//Creating Sku / Desc Operator LOV
		l_Sku_Desc_Operator_lov.add(new wds_ro_pair("CT","contains"));
		l_Sku_Desc_Operator_lov.add(new wds_ro_pair("EQ","equals"));
		l_Sku_Desc_Operator_lov.add(new wds_ro_pair("NE","does not equal"));
		l_Sku_Desc_Operator_lov.add(new wds_ro_pair("SW","starts with"));
		l_Sku_Desc_Operator_lov.add(new wds_ro_pair("EW","ends with"));
//==================================================================
		
		/**
		 * Begin Form1
		 */
		
		
		if(lstrStatus=="")
			lstrStatus="O";
	
		for(int i=0; i<8; i++)
		{
			if(i == 2 || i == 7)
			  lstrArrOperands[i] = "ALL";  //Status
			else
			  lstrArrOperands[i] = "";
			  
			if(curPage.parameterExists("OP_RAND_"+(i+1)))
				lstrArrOperands[i] = curPage.getParameter("OP_RAND_"+(i+1));
			if(curPage.parameterExists("OP_RATOR_"+(i+1)))
				lstrArrOperators[i] = curPage.getParameter("OP_RATOR_"+(i+1));
		}

		
		
		wds_element lobjElement		=	null;			
		wds_element l_e1			=	null;
		
		output.println("<div>Create New SKU</div><br>");	

		l_form1.add( l_e1 = new wds_sel_query(l_form1, false,"Client", "CLIENT",l_client, true, l_client_lov));
	
		l_form1.add( new wds_text(l_form1, false, "SKU #", "OP_RAND_1", "", false, 44, 40));
		
	/*	
		// This is commented beacuse it should be done in third phase

		wds_element l_e12 = null;
		wds_button l_button = new wds_button(l_form1, "", "GENSKU", "GEM Automatically<br>Create SKU#", true,"setSKU();");		
		l_e12 = l_button;		
		l_e12.setAppend();
		l_form1.add(l_e12);
	*/
		
		if( curPage.parameterExists( "self"))
			l_form1.load_request( request);
		
		l_form1.add( new wds_hidden(l_form1, "MODE", ""));
		l_form1.add( new wds_hidden(l_form1, "NEWSKU", "N"));

		l_form1.addExtraButtons();		 
		l_form1.addButton("newskusetup", "New SKU Setup", "", "", "validateForm(this.name);");
		
		l_form1.render_all();
		

		output.println("<div>Search for Existing SKU</div><br>");	
		l_form2.add( new wds_sel_operator( l_form2, false, "Client", "CLIENT_OP_RATOR","EQ", true, "LOVM"));

		wds_element l_e2 = null;
		wds_sel_query l_Client = new wds_sel_query(  l_form2, false, "", "CLIENT",l_client, true, l_client_lov);
		l_Client.setM_text_hidden("Client1");
		l_e2 = l_Client;
		l_e2.setAppend();
		l_form2.add(l_e2);

//		l_form2.add( new wds_sel_operator(l_form2, false, "SKU #", "OP_RATOR_1", lstrArrOperators[0], false, "STR"));
		l_form2.add( l_e2= new wds_sel_query(l_form2, false, "SKU #", "OP_RATOR_1", lstrArrOperators[0], false, l_Sku_Desc_Operator_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		wds_text lobjSkuNumber = new wds_text(l_form2, false, "", "OP_RAND_1", lstrArrOperands[0], false, 40, 40); 
		lobjSkuNumber.setAppend();
		l_form2.add(lobjSkuNumber);

//		l_form2.add( new wds_sel_operator( l_form2, false, "SKU Description", "OP_RATOR_2", lstrArrOperators[1], false, "LOVM"));
		l_form2.add( l_e2= new wds_sel_query( l_form2, false, "SKU Description", "OP_RATOR_2", lstrArrOperators[1], false, l_Sku_Desc_Operator_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		wds_text lobjSkuDesc = new wds_text(l_form2, false, "", "OP_RAND_2", lstrArrOperands[1], false, 40, 40); 
		lobjSkuDesc.setAppend();
		l_form2.add(lobjSkuDesc);

//Changes done for Phase-3
		l_form2.add( new wds_sel_operator(l_form2, false, "SKU Status", "OP_RATOR_8", lstrArrOperators[7], false, "LOVM"));		
		wds_sel_query l_Sku_Status = new wds_sel_query(l_form2, false, "", "OP_RAND_8", lstrArrOperands[7], false,l_SkuStatus); 
		l_Sku_Status.setM_text_hidden("SKU Status");
		wds_element l_e_Sku_Status = null;			
		l_e_Sku_Status = l_Sku_Status;		
		l_e_Sku_Status.setAppend();
		l_form2.add(l_e_Sku_Status);
//Ends		
		
		
		l_form2.add( new wds_sel_operator(l_form2, false, "SSM Status", "OP_RATOR_3", lstrArrOperators[2], false, "LOVM"));
		
		wds_sel_query l_Status = new wds_sel_query(l_form2, false, "", "OP_RAND_3", lstrArrOperands[2], false,l_Status_lov); 
		
	//Changes done for Phase-3
	//	l_Status.setM_text_hidden("Status");

		l_Status.setM_text_hidden("SSM Status");

		wds_element l_e_Status = null;			
		l_e_Status = l_Status;		
		l_e_Status.setAppend();
		l_form2.add(l_e_Status);

   		l_form2.add( new wds_sel_operator( l_form2, false, "Open Date", "OP_RATOR_4", lstrArrOperators[3], false, "DATE"));
		wds_element l_e_Date = null;
		l_e_Date = new wds_date(l_form2, false, "", "OP_RAND_4", lstrArrOperands[3], false);
		l_e_Date.setM_text_hidden("Open Date");
		l_e_Date.setAppend();
	   	l_form2.add(l_e_Date);

		l_form2.add( new wds_sel_operator( l_form2, false, "Sent For Approval Date", "OP_RATOR_5", lstrArrOperators[4], false, "DATE"));
		wds_element l_e_AppReqDate = null;
		l_e_AppReqDate = new wds_date(l_form2, false, "", "OP_RAND_5", lstrArrOperands[4], false);
		l_e_AppReqDate.setM_text_hidden("Sent For Approval Date");
		l_e_AppReqDate.setAppend();
	   	l_form2.add(l_e_AppReqDate);
		
		
		/*l_form2.add( new wds_sel_operator( l_form2, false, "Approved Date", "OP_RATOR_6", lstrArrOperators[5], false, "DATE"));
		wds_element l_e_ApprovedDate = null;
		l_e_ApprovedDate = new wds_date(l_form2, false, "", "OP_RAND_6", lstrArrOperands[5], false);
		l_e_ApprovedDate.setM_text_hidden("Approved Date");
		l_e_ApprovedDate.setAppend();
	   	l_form2.add(l_e_ApprovedDate);
*/
		l_form2.add( new wds_sel_operator( l_form2, false, "Reject Date", "OP_RATOR_7", lstrArrOperators[6], false, "DATE"));
		wds_element l_e_RejectDate = null;
		l_e_RejectDate = new wds_date(l_form2, false, "", "OP_RAND_7", lstrArrOperands[6], false);
		l_e_RejectDate.setM_text_hidden("Reject Date");
		l_e_RejectDate.setAppend();
	   	l_form2.add(l_e_RejectDate);
	

		if( curPage.parameterExists( "self"))
			l_form2.load_request( request);
		
		l_form2.add( new wds_hidden(l_form2, "SEARCH_FLAG", strSearch_flag));
		
		
		l_form2.addExtraButtons();		 
		l_form2.addButton("Search", "Search", "", "", "validateForm(this.name);");

		l_form2.render_all();

		
		output.println("<script language=\"JavaScript\"> document.main2.CLIENT_OP_RATOR.disabled = true;</script>"); 
	   

	   if(curPage.getParameter("br") == null || curPage.getParameter("br").trim().length() == 0)
		  {
			session.removeAttribute("REPORTINSTANCEID");
		  }

	
		if(curPage.getParameter("SEARCH_FLAG").equals("Y") || session.getAttribute("REPORTINSTANCEID") != null )
		{
			
			long llonReportInstanceId = 0;
			//Get report instance id from session

			if(session.getAttribute("REPORTINSTANCEID") != null)
				llonReportInstanceId = Long.parseLong((String)session.getAttribute("REPORTINSTANCEID"));
				
			if(llonReportInstanceId == 0)
			{
				Vector	searchConditions	=	new Vector();
				Vector	paramDesc			=	new Vector();
				Vector	operatorDesc		=	new Vector();
				Vector	operandVals			=	new Vector();
				Vector	operandDescs		=	new Vector();
									
				// Build search criteria arraylist
				for(int i=1; i<=8; i++)
				{
					String lstrVal = curPage.getParameter("OP_RAND_"+i).trim().toUpperCase();
					String lstrOperatorVal = curPage.getParameter("OP_RATOR_"+i);
					String lstrDesc = lstrVal;
					System.out.println("lstrVal : " + lstrVal + " ========== lstrOperatorVal "+i+": " +lstrOperatorVal);
				
					if(lstrOperatorVal.trim().equalsIgnoreCase("SE") || lstrOperatorVal.trim().equalsIgnoreCase("SN"))
					{
						lstrVal = "";
						lstrDesc = "";
					}
					
					if( (lstrVal != null && lstrVal.trim().length() > 0 && !lstrVal.trim().equalsIgnoreCase("-null-")) || (lstrOperatorVal != null && (lstrOperatorVal.trim().equalsIgnoreCase("SE") || lstrOperatorVal.trim().equalsIgnoreCase("SN"))))
					{
						String lstrCondition = wds_sel_operator.getOperatorValueStmt(lstrOperatorVal,lstrVal,"STR");
						searchConditions.add(lstrCondition);
						paramDesc.add(lstrArrCols[i-1]);
						operatorDesc.add(wds_sel_operator.getOperatorDescription(lstrOperatorVal));
						operandVals.add(lstrVal);
						operandDescs.add(lstrDesc);
						
					} //end if
				}   //end for 
  			    
  			System.out.println("==========================================");
			System.out.println("searchConditions : "+searchConditions);
			System.out.println("paramDesc : "+paramDesc);
			System.out.println("operatorDesc : "+operatorDesc);
			System.out.println("operandVals : "+operandVals);
			System.out.println("operandDescs : "+operandDescs);
  			
  		
			// Create Report Instance Id
			l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "awc_report_pkg.createReportInstance",11,false);
			l_sp2.setString("INV_SKU_LIST");				//1 Report Definition
			l_sp2.setArray(paramDesc);						// 2 Parameter Desc
			l_sp2.setArray(operatorDesc);					// 3 Operator Desc
			l_sp2.setArray(operandVals);					// 4 Operand Value
			l_sp2.setArray(operandDescs);					// 5 Operand Value Description
			l_sp2.setArray(searchConditions);				// 6 Condition array (criteria in db format)
			l_sp2.setString("stock_number"+" "+"ASC");		//7 sort column (order by) and sort order
			l_sp2.setString("Stock Number Ascendeing");		//8 sort order desc 
			l_sp2.setOutDouble();							// 9 Report Instance Id
			l_sp2.setOutString();							//10 error code
			l_sp2.setOutString();							//11 error msg
			if( curPage.isDebug()) l_sp2.dump( output);
			l_sp2.execute();

			String lstrErrorCode = l_sp2.getOutString(10);
			String lstrErrorMsg = l_sp2.getOutString(11);
			if( curPage.isDebug()) 
			output.println(" Error Code "+lstrErrorCode+" Error Message: "+lstrErrorMsg);

			if(!lstrErrorCode.equalsIgnoreCase("S")) 
			throw new Exception(lstrErrorMsg);
			else 
			llonReportInstanceId = (new Double(l_sp2.getOutDouble(9))).longValue();
        } //end if
		System.out.println("llonReportInstanceId : " + llonReportInstanceId);
		System.out.println("l_client : " + l_client);
		System.out.println("==========================================");
		//Create oracle stored procedure object to perform search
		l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_INIT.get_SKU_List",7,false);
		l_sp1.setString(l_client);							//1
		l_sp1.setLong(llonReportInstanceId);				// 2 Report Instance Id
		String lstrPreviewType = "SCR";						//l_page.getParameter("PREVIEW");
		l_sp1.setString(lstrPreviewType);					//3 preview type
		l_sp1.setOutCursor();								// 4 Cursor
		l_sp1.setOutString();								// 5 Redirect URL (Used if preview type is not screen)
		l_sp1.setOutInt();									//6 error code
		l_sp1.setOutString();								//7 error msg
		if( curPage.isDebug()) l_sp1.dump( output);
		l_sp1.execute();

		int errorCode = l_sp1.getOutInt(6);
		String errorMsg = l_sp1.getOutString(7);
		if( curPage.isDebug()) 
		output.println(" Error Code "+errorCode+" Error Message: "+errorMsg);
		  
		if(errorCode != 0) 
		{
			throw new Exception(errorMsg);
		} 		
		else if(lstrPreviewType == null || lstrPreviewType.trim().length() == 0 || lstrPreviewType.equalsIgnoreCase("SCR"))
		{
		
			int l_start_row = ( (curPage.getParameter( "br") == null || curPage.getParameter( "br").trim().length() == 0)? 0 : Integer.parseInt( curPage.getParameter( "br")));
			l_start_row = ( l_start_row < 0 ) ? 0 : l_start_row;
			
			wds_query l_sp1_query = l_sp1.getQuery(l_start_row,l_start_row + 200,4);

			if( curPage.isDebug()) l_sp1_query.dump( output);
			if( l_sp1_query.num_rows() == 0)
			{  
			   output.println( "<h2>No Records Found</h2>"); 
			}
			else
			{    	
				// Store search criteria in form of report instance id in session
				session.setAttribute("REPORTINSTANCEID",String.valueOf(llonReportInstanceId));

				wds_xml_query l_grid_query     = new wds_xml_query( l_sp1_query); 
				
				String   l_grid_query_doc1 = l_grid_query.getString();				
				
				wds_xml_doc   l_grid_query_doc = l_grid_query.get_wds_xml_doc();
				
				//=================================================================
				// Load the grid
				//=================================================================
				Element  l_root				=	l_grid_query_doc.getDocumentElement();				
			
				/*String lstrViewURL		=	"action_custom_ssm_search_request_p.jsp?MODE=VIEW&SSM_NOM_ID=";
				String lstrEditURL		=	"action_custom_ssm_search_request_p.jsp?MODE=EDIT&SSM_NOM_ID=";
				String lstrCloneURL		=	"action_custom_ssm_search_request_p.jsp?MODE=CLONE&SSM_NOM_ID=";
				
				l_root.setAttribute( "view_url", lstrViewURL);
				l_root.setAttribute( "edit_url", lstrEditURL);
				l_root.setAttribute( "clone_url", lstrCloneURL);
				*/				
				NodeList l_root_children	=	l_root.getChildNodes();
				Element  l_columns     		=	(Element)l_root_children.item(0);
				
				NodeList l_columns_list		=	l_columns.getChildNodes();

				Element l_column			=	(Element)l_columns_list.item(0); 					
				Node l_text					=	l_column.getFirstChild(); 
				l_text.setNodeValue("SKU#");				

				l_column = (Element)l_columns_list.item(1);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("SKU Description");

				l_column = (Element)l_columns_list.item(2);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("SSM Status");

				l_column = (Element)l_columns_list.item(3);  				
				l_text = l_column.getFirstChild();				
				l_text.setNodeValue("SKU Status");

				l_column = (Element)l_columns_list.item(4);  				
				l_text = l_column.getFirstChild();				
				l_text.setNodeValue("Open Date");

				l_column = (Element)l_columns_list.item(5);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Opened By");

				l_column = (Element)l_columns_list.item(6);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Sent Date");

				l_column = (Element)l_columns_list.item(7);  
				l_text = l_column.getFirstChild(); 
				l_text.setNodeValue("Sent By");
				
				l_column = (Element)l_columns_list.item(8);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Reject Date");

				l_column = (Element)l_columns_list.item(9);  				
				l_text = l_column.getFirstChild(); 				
				//l_text.setNodeValue("Approval Date");
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(10);  				
				l_text = l_column.getFirstChild(); 				
//				l_text.setNodeValue("Approved By");
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(11); 				
				l_text = l_column.getFirstChild(); 
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(12); 				
				l_text = l_column.getFirstChild(); 
				l_column.setAttribute("hidden","true");
				
											
			

				String lstrCount			=	"200";
				Element l_rows				=	(Element)l_root_children.item(1);
				
				
				if(l_sp1_query.num_rows() < 200)
					  lstrCount = String.valueOf(l_sp1_query.num_rows());
				
				l_rows.setAttribute("count", lstrCount);
				l_rows.setAttribute("startrow", String.valueOf(l_start_row));
				l_rows.setAttribute("endbefore", String.valueOf(l_sp1_query.num_rows() + l_start_row));
				l_rows.setAttribute( "more", "true" );				
				
				if( curPage.isDebug()) l_grid_query_doc.htmlXmlOut( output);

				String l_tx_xlt = curPage.properties().http_base() + "/xlt/action_custom_ssm_item_setup_request.xlt";
				if( curPage.isDebug())
				{
						output.println( "<h4>Grid Transformation Stylesheet</h4>");
						output.println( "<pre>" + l_tx_xlt + "</pre><br/>");
				}
				l_grid_query_doc.transform( l_tx_xlt, output.getWriter());
			} //end else
		}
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
