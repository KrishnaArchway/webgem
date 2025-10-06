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

	
	String show = "";
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	try 
	{	
		session.removeAttribute("MODE");
		session.removeAttribute("ASN_NOM_ID");		
		for(int i=1; i<26; i++)
		{
			session.removeAttribute("OPERAND_"+i);	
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
			output.println("document.pstmain.SEARCH_FLAG.value = 'Y';");	
			output.println("document.pstmain.action = 'action_custom_new_item_search_request.jsp';");	
		output.println(" }");
		output.println(" else if(str=='newskusetup')");
		output.println(" {");
			output.println("document.pstmain.MODE.value = 'NEW';");		
			output.println("document.pstmain.action = 'action_custom_new_item_setup_request.jsp';");	
		output.println(" }");		
		output.println(" processmain(this);");
		
		output.println("}");
		
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		
		session.removeAttribute("OLMODE");

		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
		
		
		//==============================================================================
		// Security Check
		//	DISPLAY_NEWSKU_BTN				Y - Display the button  N - Do not display the button
		//	DISPLAY_EDITSAVE_BTN			Y - Display the button	N - Do not display the button
		//	DISPLAY_APPROVE_BTN				Y - Display the button	N - Do not display the button
		//	DISPLAY_REJECT_BUTTON			Y - Display the button	N - Do not display the button
		//	DISPLAY_CANCEL_BUTTON			Y - Display the button	N - Do not display the button
		//	DISPLAY_ORDERLIMIT_BTN			Y - Display the button	N - Do not display the button
		//	DISPLAY_ORDERLIMIT_SAVE_BTN		Y - Display the button	N - Do not display the button
		//	DISPLAY_REPLEVEL_BTN			Y - Display the button	N - Do not display the button
		//	DISPLAY_REPLEVEL_SAVE_BTN		Y - Display the button	N - Do not display the button
		//	DISPLAY_CATEGORY_BTN			Y - Display the button	N - Do not display the button
		//	DISPLAY_CATEGORY_SAVE_BTN		Y - Display the button	N - Do not display the button
		//	DISPLAY_PRICE_BTN				Y - Display the button	N - Do not display the button
		//	DISPLAY_PRICE_SAVE_BTN			Y - Display the button	N - Do not display the button

		//	@Depneding on the Condtions the above following buttons will displayed.	
		//==============================================================================
		Map v_Security_Checks	=	new HashMap();

		if( curPage.isDebug()) output.println( "<h3>Getting Security Checks</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMITEMSETUP.GET_SECURITY_DATA",1);
    	int l_iIdxCur1 = l_sp1.setOutCursor(); //2
    	l_sp1.execute();

		wds_query l_sp_query = l_sp1.getQuery();
	    l_sp1.closeStmt();
       	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	    for( int i = 0; i < l_sp_query.num_rows(); ++i)
	    {
	      v_Security_Checks.put(l_sp_query.col(i, 0).getString(),l_sp_query.col( i, 1).getString());
	    }
		
		session.setAttribute("SECURITYCHECKS",v_Security_Checks);
		
		//==============================================================================

	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">New SKU Setup</div>");	
	    // create form
	    wds_form multiForm = new wds_form (output, "main", "");
	   // wds_form mainForm = multiForm.main_form();

		String l_onChange = " onChange=\"document.pst"+multiForm.form_name()+".action = 'action_custom_new_item_search_request.jsp?self=Y'; "+ "process"+multiForm.form_name()+"(this.form,true); dalert('x3');\" ";


	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector l_client_lov				=	new Vector ();
		Vector l_Status_lov				=	new Vector ();
		
		Vector orderByOptions = new Vector();
		orderByOptions.add(new wds_ro_pair("n.stock_number", "Stock Number"));
	
		//Sort By Options
		Vector sortByOptions = new Vector(2);
		sortByOptions.add(new wds_ro_pair("ASC", "Ascending"));
	

		//Preview options
		Vector previewOptions = new Vector(2);
		previewOptions.add(new wds_ro_pair("SCR", "On Screen"));
/*		previewOptions.add(new wds_ro_pair("PDF", "PDF Output"));
		previewOptions.add(new wds_ro_pair("XLS", "Excel Output"));
*/
		String	lstrArrCols[]	=	new String[] {
													"ASN_STOCK_NUMBER", 
													"ASN_STOCK_DESCRIPTION",
													"ASN_STATUS",
													"ASN_OPEN_DATE",
													"ASN_APPROVAL_REQUEST_DATE",
													"ASN_APPROVED_DATE",
													"ASN_REJECT_DATE",
													"ASN_CANCEL_DATE"
													};
		
		//=================== Getting Client =============================
		
		String	user_id			=	"";
		String	l_client		=	"";
		String	strSearch_flag	=	curPage.getParameter("SEARCH_FLAG");
		
		user_id					=	curPage.session().getValue("USER_ID");			
		l_client				=	curPage.session().getValue( "CLIENT");

		if( curPage.parameterExists( "CLIENT_LOV"))
		{
			l_client = curPage.getParameterString( "CLIENT_LOV");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		
		session.removeAttribute("MODE");
		
		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);
		   
		//=================== End of Getting Client ======================
	
		
		//=================== Status =======================================
		l_Status_lov.add(new wds_ro_pair ("O", "Open"));
		l_Status_lov.add(new wds_ro_pair ("S", "Sent for Approval"));
		l_Status_lov.add(new wds_ro_pair ("A", "Approved"));
		l_Status_lov.add(new wds_ro_pair ("R", "Rejected"));
		l_Status_lov.add(new wds_ro_pair ("C", "Deleted"));
		//=================== End of Status ================================

		
		/**
		 * Begin Form1
		 */
	 //   wds_form form1 = multiForm.push_form("f1");

		String	lstrClientOpt		=		"";
		String	lstrSkuNum			=		"";
		String	lstrSkuDesc			=		"";
		String	lstrStatus			=		"";
		String	lstrOpenDt			=		"";
		String	lstrRejectDt		=		"";
		String	lstrAppReqDt		=		"";
		String	lstrApprovedDt		=		"";
		String	lstrCancelDt		=		"";
		
		if(lstrStatus=="")
			lstrStatus="O";


		String[]	lstrArrOperators	=	new String[]{
													"EQ",
													"EQ",
													"EQ",
													"GE",
													"GE",
													"GE",
													"GE",
													"GE",
												};
		
		String[]	lstrArrOperands		=	new String[8];
		
		for(int i=0; i<8; i++)
		{
			if(i == 2)
			  lstrArrOperands[i] = "O";  //Status
			else
			  lstrArrOperands[i] = "";
			  
			if(curPage.parameterExists("OPERAND_"+(i+1)))
				lstrArrOperands[i] = curPage.getParameter("OPERAND_"+(i+1));
			if(curPage.parameterExists("OPERATOR_"+(i+1)))
				lstrArrOperators[i] = curPage.getParameter("OPERATOR_"+(i+1));
		}


		wds_element lobjElement = null;			
		
		multiForm.add( new wds_sel_operator( multiForm, false, "Client", "CLIENT_OPERATOR","EQ", true, "LOVM"));

		wds_element l_e = null;
		wds_sel_query l_Client = new wds_sel_query( multiForm, false, "", "CLIENT_LOV",l_client, true, l_client_lov);
		l_Client.setM_text_hidden("Client");
		l_e = l_Client;
		l_e.setMoreAttrib( l_onChange );
		l_e.setAppend();
		multiForm.add(l_e);

		multiForm.add( new wds_sel_operator( multiForm, false, "SKU #", "OPERATOR_1", lstrArrOperators[0], false, "LOVM"));
		wds_text lobjSkuNumber = new wds_text(multiForm, false, "", "OPERAND_1", lstrArrOperands[0], false, 40, 40); 
		lobjSkuNumber.setAppend();
		multiForm.add(lobjSkuNumber);

		multiForm.add( new wds_sel_operator( multiForm, false, "SKU Description", "OPERATOR_2", lstrArrOperators[1], false, "LOVM"));
		wds_text lobjSkuDesc = new wds_text(multiForm, false, "", "OPERAND_2", lstrArrOperands[1], false, 40, 40); 
		lobjSkuDesc.setAppend();
		multiForm.add(lobjSkuDesc);


		multiForm.add( new wds_sel_operator( multiForm, false, "Status", "OPERATOR_3", lstrArrOperators[2], true, "LOVM"));
		
		wds_sel_query l_Status = new wds_sel_query(multiForm, false, "", "OPERAND_3", lstrArrOperands[2], true,l_Status_lov); 
		l_Status.setM_text_hidden("Status");

		wds_element l_e_Status = null;			
		l_e_Status = l_Status;		
		l_e_Status.setAppend();
		multiForm.add(l_e_Status);


   		multiForm.add( new wds_sel_operator( multiForm, false, "Open Date", "OPERATOR_4", lstrArrOperators[3], false, "DATE"));
		wds_element l_e_Date = null;
		l_e_Date = new wds_date(multiForm, false, "", "OPERAND_4", lstrArrOperands[3], false);
		l_e_Date.setM_text_hidden("Open Date");
		l_e_Date.setAppend();
	   	multiForm.add(l_e_Date);

		multiForm.add( new wds_sel_operator( multiForm, false, "Approval Request Date", "OPERATOR_5", lstrArrOperators[4], false, "DATE"));
		wds_element l_e_AppReqDate = null;
		l_e_AppReqDate = new wds_date(multiForm, false, "", "OPERAND_5", lstrArrOperands[4], false);
		l_e_AppReqDate.setM_text_hidden("Approval Request Date");
		l_e_AppReqDate.setAppend();
	   	multiForm.add(l_e_AppReqDate);
		
		multiForm.add( new wds_sel_operator( multiForm, false, "Approved Date", "OPERATOR_6", lstrArrOperators[5], false, "DATE"));
		wds_element l_e_ApprovedDate = null;
		l_e_ApprovedDate = new wds_date(multiForm, false, "", "OPERAND_6", lstrArrOperands[5], false);
		l_e_ApprovedDate.setM_text_hidden("Approved Date");
		l_e_ApprovedDate.setAppend();
	   	multiForm.add(l_e_ApprovedDate);

		multiForm.add( new wds_sel_operator( multiForm, false, "Reject Date", "OPERATOR_7", lstrArrOperators[6], false, "DATE"));
		wds_element l_e_RejectDate = null;
		l_e_RejectDate = new wds_date(multiForm, false, "", "OPERAND_7", lstrArrOperands[6], false);
		l_e_RejectDate.setM_text_hidden("Reject Date");
		l_e_RejectDate.setAppend();
	   	multiForm.add(l_e_RejectDate);
	
		multiForm.add( new wds_sel_operator( multiForm, false, "Deletion Date", "OPERATOR_8", lstrArrOperators[7], false, "DATE"));
		wds_date l_e_CancelDate = null;
		l_e_CancelDate = new wds_date(multiForm, false, "", "OPERAND_8", lstrArrOperands[7], false);
		l_e_CancelDate.setM_text_hidden("Deletion Date");
		l_e_CancelDate.setAppend();
	   	multiForm.add(l_e_CancelDate);

		

		if( curPage.parameterExists( "self"))
			multiForm.load_request( request);
		
		multiForm.add( new wds_hidden(multiForm, "SEARCH_FLAG", strSearch_flag));
		multiForm.add( new wds_hidden(multiForm, "MODE", "NEW"));


//=====================Added the Buttons ===================================		
		multiForm.addExtraButtons();		 
		multiForm.addButton("Search", "Search", "", "", "validateForm(this.name);");
	
		if(v_Security_Checks.get("DISPLAY_NEWSKU_BTN").equals("Y"))
			multiForm.addButton("newskusetup", "New SKU Setup", "", "", "validateForm(this.name);");

//=====================End of Buttons Section ===============================		

		multiForm.render_all();

		output.println("<script language=\"JavaScript\"> document.main.CLIENT_OPERATOR.disabled = true;</script>"); 
	   
	   if(curPage.getParameter("br") == null || curPage.getParameter("br").trim().length() == 0)
		  {
			session.removeAttribute("REPORTINSTANCEID");
		  }

		
		if(curPage.getParameter("SEARCH_FLAG").equals("Y"))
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
					String lstrVal = curPage.getParameter("OPERAND_"+i).trim().toUpperCase();
					String lstrOperatorVal = curPage.getParameter("OPERATOR_"+i);
					String lstrDesc = lstrVal;
					
				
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

		//Create oracle stored procedure object to perform search
		l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMITEMSETUP.get_SKU_List",7,false);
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
				String lstrViewEditURL		=	"action_custom_new_item_setup_request.jsp?MODE=EDIT&ASN_NOM_ID=";
				
				l_root.setAttribute( "view_edit_url", lstrViewEditURL);
								
				NodeList l_root_children	=	l_root.getChildNodes();
				Element  l_columns     		=	(Element)l_root_children.item(0);
				NodeList l_columns_list		=	l_columns.getChildNodes();
				Element l_column			=	(Element)l_columns_list.item(0); 
				Node l_text					=	l_column.getFirstChild(); 
				l_text.setNodeValue("SKU#");
				
				l_column = (Element)l_columns_list.item(1);  l_text = l_column.getFirstChild(); l_text.setNodeValue("SKU Description");
				l_column = (Element)l_columns_list.item(2);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Open Date");
				l_column = (Element)l_columns_list.item(3);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Opened By");
				l_column = (Element)l_columns_list.item(4);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Approval Request Date");
				l_column = (Element)l_columns_list.item(5);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Approval Date");
				l_column = (Element)l_columns_list.item(6);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Approved By");
				l_column = (Element)l_columns_list.item(7);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Reject Date");
				l_column = (Element)l_columns_list.item(8);  l_text = l_column.getFirstChild(); l_text.setNodeValue("Rejected By");
				l_column = (Element)l_columns_list.item(9); l_text = l_column.getFirstChild(); l_text.setNodeValue("Deletion Date");
				l_column = (Element)l_columns_list.item(10); l_text = l_column.getFirstChild(); l_text.setNodeValue("Deleted By");				
	
				l_column = (Element)l_columns_list.item(11);
				l_column.setAttribute("hidden","true");

				String lstrCount			=	"1";
				Element l_rows				=	(Element)l_root_children.item(1);
				NodeList l_columns_list1	=	l_rows.getChildNodes();
				
				if(l_sp1_query.num_rows() < 1)
					  lstrCount = String.valueOf(l_sp1_query.num_rows());
				
				l_rows.setAttribute("count", lstrCount);
				l_rows.setAttribute("startrow", String.valueOf(l_start_row));
				l_rows.setAttribute("endbefore", String.valueOf(l_sp1_query.num_rows() + l_start_row));
				l_rows.setAttribute( "more", "true" );				
				
				if( curPage.isDebug()) l_grid_query_doc.htmlXmlOut( output);

				String l_tx_xlt = curPage.properties().http_base() + "/xlt/action_custom_new_item_setup_request.xlt";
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
