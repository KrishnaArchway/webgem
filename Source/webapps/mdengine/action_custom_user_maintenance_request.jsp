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
		output.println("<script src=\"csjs/ajax_UserIdSetup.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.

		output.println("<script type='text/javascript'>");
			output.println("window.onLoad = setupDynaRequest();");
			
			output.println("function validateForm(str) {");	
			output.println(" if(str=='Search')");
			output.println(" {");
				output.println("document.pstmain2.SEARCH_FLAG.value = 'Y';");	
				output.println("document.pstmain2.action = 'action_custom_user_maintenance_request.jsp';");	
				output.println(" processmain2(this);");
			output.println(" }");
			output.println(" else if(str=='NEW')");
			output.println(" {");
				output.println("document.pstmain1.MODE.value = 'NEW';");				
				output.println("document.pstmain1.SELECTED_USER_ID.value = document.main1.USERID.value;");
				output.println("document.pstmain1.action = 'action_custom_user_maintenance_edit_new_request.jsp';");	
				output.println(" processmain1(this);");
				output.println(" }");	
			output.println("}");

			output.println("function editUser(mode,userid) {");	
				output.println("document.pstmain1.MODE.value = mode;");		
				output.println("document.pstmain1.SELECTED_USER_ID.value = userid;");	
				output.println("document.pstmain1.action = 'action_custom_user_maintenance_edit_new_request.jsp';");	
				output.println(" processmain1(this);");
			output.println("");
			output.println("}");

			output.println(" function userCheck()");
			output.println(" {");
			output.println("	if(document.main1.USERID.value =='')");
			output.println("	{");
			output.println("		alert('Please enter User ID')");
			output.println("	}");
			output.println("	else");
			output.println("	{");
					output.println("document.pstmain1.SELECTED_USER_ID.value = document.main1.USERID.value;");
					output.println("checkUserId(document.pstmain1.SELECTED_USER_ID.value);");	
			output.println("	}");
			output.println(" }");	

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
	    output.println("<div class=\"screen-description\">User ID Setup and Maintenance</div><br><br>");	
	    // create form
		
		wds_form l_form1 = new wds_form( output, "main1", "");
		wds_form l_form2 = new wds_form( output, "main2", "");
	    

//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		Vector l_client_lov				=	new Vector();
		Vector l_ActiveFlag_lov			=	new Vector();		

		String	lstrArrCols[]			=	new String[] {
															"USER_ID", 
															"CLIENT",
															"LAST_NAME",
															"E_MAIL",
															"RESPONSIBILITY",
															"ACTIVE_USER",
															"CREATION_DATE",
														};
		String	user_id					=	"";
		String	l_client				=	"";
		String	strSearch_flag			=	"";

		String	lstrLastName			=	"";
		String	lstrEmail				=	"";
		String	lstrResponsibility		=	"";
		String	lstrActiveFlag			=	"";
		String	lstrCreationDt			=	"";


		String[]	lstrArrOperators	=	new String[]{
													"EQ",
													"EQ",
													"EQ",
													"GE",
													"GE",
													"GE",
													"GE",
												};
		
		String[]	lstrArrOperands		=	new String[7];
		for(int i=0;i<7;i++)
			lstrArrOperands[i] = "";

				
		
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
		
		/*
			orderByOptions.add(new wds_ro_pair("n.stock_number", "Stock Number"));
			sortByOptions.add(new wds_ro_pair("ASC", "Ascending"));
			previewOptions.add(new wds_ro_pair("SCR", "On Screen"));
		*/
//****************************************************************************************

	if(curPage.parameterExists( "OP_RATOR_1"))
			lstrArrOperators[0] = curPage.getParameterString("OP_RATOR_1");
	if(curPage.parameterExists( "OP_RAND_1"))
			lstrArrOperands[0] = curPage.getParameterString("OP_RAND_1");

	if(curPage.parameterExists( "OP_RATOR_2"))
			lstrArrOperators[1] = curPage.getParameterString("OP_RATOR_2");
	if(curPage.parameterExists( "OP_RAND_2"))
			lstrArrOperands[1] = curPage.getParameterString("OP_RAND_2");

	if(curPage.parameterExists( "OP_RATOR_3"))
			lstrArrOperators[2] = curPage.getParameterString("OP_RATOR_3");
	if(curPage.parameterExists( "OP_RAND_3"))
			lstrArrOperands[2] = curPage.getParameterString("OP_RAND_3");

	if(curPage.parameterExists( "OP_RATOR_4"))
			lstrArrOperators[3] = curPage.getParameterString("OP_RATOR_4");
	if(curPage.parameterExists( "OP_RAND_4"))
			lstrArrOperands[3] = curPage.getParameterString("OP_RAND_4");
	
	if(curPage.parameterExists( "OP_RATOR_5"))
			lstrArrOperators[4] = curPage.getParameterString("OP_RATOR_5");
	if(curPage.parameterExists( "OP_RAND_5"))
			lstrArrOperands[4] = curPage.getParameterString("OP_RAND_5");
	
	if(curPage.parameterExists( "OP_RATOR_6"))
			lstrArrOperators[5] = curPage.getParameterString("OP_RATOR_6");
	if(curPage.parameterExists( "OP_RAND_6"))
			lstrArrOperands[5] = curPage.getParameterString("OP_RAND_6");

	if(curPage.parameterExists( "OP_RATOR_7"))
			lstrArrOperators[6] = curPage.getParameterString("OP_RATOR_7");
	if(curPage.parameterExists( "OP_RAND_7"))
			lstrArrOperands[6] = curPage.getParameterString("OP_RAND_7");
	


//****************************************************************************************

//=====================================================================================
// Creating Client LOV

		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);
		   
//=================== End of Getting Client =============================================	

//=====================================================================================		
//Creating Status LOV
		l_ActiveFlag_lov.add(new wds_ro_pair ("Y", "Yes"));
		l_ActiveFlag_lov.add(new wds_ro_pair ("N", "No"));
//=================== End of Status ================================
	
	
	/**
	 * Begin Form1
	**/
		
//========================================================================================//		
	wds_element lobjElement		=	null;			
	wds_element l_e1			=	null;
		
	output.println("<div>Create New User ID</div><br>");	

	l_form1.add( new wds_text(l_form1, false, "User ID", "USERID", "", false, 44, 40));
		
	if( curPage.parameterExists( "self"))
		l_form1.load_request( request);
		
	l_form1.addExtraButtons();		 
	//l_form1.addButton("newusersetup", "New User Setup", "", "", "validateForm('NEW');");
	l_form1.addButton("newusersetup", "New User Setup", "", "", "userCheck();");
	l_form1.add( new wds_hidden(l_form1, "MODE", ""));		
	l_form1.add( new wds_hidden(l_form1, "SELECTED_USER_ID", ""));		
	l_form1.render_all();
		

	output.println("<div>Search for Exisiting User ID</div><br>");	

//User ID	
	wds_element l_e2		=	null;
	l_form2.add( new wds_sel_operator( l_form2, false, "User ID", "OP_RATOR_1",lstrArrOperators[0],false , "STR"));
	wds_text lobjUserId		=	new wds_text(l_form2, false, "", "OP_RAND_1", lstrArrOperands[0], false, 40, 40); 	
	lobjUserId.setAppend();
	l_form2.add(lobjUserId);

//Client
	l_form2.add( new wds_sel_operator( l_form2, false, "Client", "OP_RATOR_2",lstrArrOperators[1], false, "STR"));
	wds_sel_query l_Client = new wds_sel_query(  l_form2, false, "", "OP_RAND_2",lstrArrOperands[1], false, l_client_lov);
	l_Client.setM_text_hidden("Client1");
	l_e2 = l_Client;
	l_e2.setAppend();
	l_form2.add(l_e2);

//Last Name

		l_form2.add( new wds_sel_operator( l_form2, false, "Last Name", "OP_RATOR_3",lstrArrOperators[2], false, "STR"));
		wds_text lobjLastName = new wds_text(l_form2, false, "", "OP_RAND_3", lstrArrOperands[2], false, 40, 40); 
		lobjLastName.setAppend();
		l_form2.add(lobjLastName);

//Email
		l_form2.add( new wds_sel_operator( l_form2, false, "Email", "OP_RATOR_4",lstrArrOperators[3], false, "STR"));
		wds_text lobjEmail = new wds_text(l_form2, false, "", "OP_RAND_4", lstrArrOperands[3], false, 40, 40); 
		lobjEmail.setAppend();
		l_form2.add(lobjEmail);
		
//Responsibility

		l_form2.add( new wds_sel_operator( l_form2, false, "Responsibility", "OP_RATOR_5",lstrArrOperators[4], false, "STR"));
		wds_text lobjRes = new wds_text(l_form2, false, "", "OP_RAND_5", lstrArrOperands[4], false, 40, 40); 
		lobjRes.setAppend();
		l_form2.add(lobjRes);

//Active User Flag

		l_form2.add( new wds_sel_operator( l_form2, false, "Active User", "OP_RATOR_6",lstrArrOperators[5], false, "LOVM"));
		wds_sel_query l_ActiveUser = new wds_sel_query(  l_form2, false, "", "OP_RAND_6",lstrArrOperands[5], false, l_ActiveFlag_lov);
		l_ActiveUser.setM_text_hidden("ActiveUser");
		l_e2 = l_ActiveUser;
		l_e2.setAppend();
		l_form2.add(l_e2);		
//Creation Date
   		l_form2.add( new wds_sel_operator( l_form2, false, "Creation Date", "OP_RATOR_7", lstrArrOperators[6], false, "DATE"));
		wds_element l_e_Date = null;
		l_e_Date = new wds_date(l_form2, false, "", "OP_RAND_7", lstrArrOperands[6], false);
		l_e_Date.setM_text_hidden("Creation Date");
		l_e_Date.setAppend();
	   	l_form2.add(l_e_Date);


		
//========================================================================================//
		if( curPage.parameterExists( "self"))
			l_form2.load_request( request);
		
		l_form2.add( new wds_hidden(l_form2, "SEARCH_FLAG", strSearch_flag));
		
		
		l_form2.addExtraButtons();		 
		l_form2.addButton("Search", "Search", "", "", "validateForm(this.name);");

		l_form2.render_all();

//========================================================================================//		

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
				String[]  searchConditonsType	=	new String[]{"STR","STR","STR","STR","STR","STR","STR","DATE"};
									
				// Build search criteria arraylist
				for(int i=1; i<8; i++)
				{
					String lstrVal = (curPage.getParameter("OP_RAND_"+i).trim().toUpperCase()).equalsIgnoreCase("-null-")?"":curPage.getParameter("OP_RAND_"+i).trim().toUpperCase();
					//System.out.println("lstrVal " + i + " :" + lstrVal);
					String lstrOperatorVal = curPage.getParameter("OP_RATOR_"+i);
					String lstrDesc = lstrVal;
					
				
					if(lstrOperatorVal.trim().equalsIgnoreCase("SE") || lstrOperatorVal.trim().equalsIgnoreCase("SN"))
					{
						lstrVal = "";
						lstrDesc = "";
					}
					
					if( (lstrVal != null && lstrVal.trim().length() > 0 && !lstrVal.trim().equalsIgnoreCase("-null-")) || (lstrOperatorVal != null && (lstrOperatorVal.trim().equalsIgnoreCase("SE") || lstrOperatorVal.trim().equalsIgnoreCase("SN"))))
					{
						String lstrCondition = wds_sel_operator.getOperatorValueStmt(lstrOperatorVal,lstrVal,searchConditonsType[i]);
						searchConditions.add(lstrCondition);
						paramDesc.add(lstrArrCols[i-1]);
						operatorDesc.add(wds_sel_operator.getOperatorDescription(lstrOperatorVal));
						operandVals.add(lstrVal);
						operandDescs.add(lstrDesc);
						
					} //end if
				}   //end for 
  			    
  			/*System.out.println("==========================================");
			System.out.println("searchConditions : "+searchConditions);
			System.out.println("paramDesc : "+paramDesc);
			System.out.println("operatorDesc : "+operatorDesc);
			System.out.println("operandVals : "+operandVals);
			System.out.println("operandDescs : "+operandDescs);
  			System.out.println("==========================================");
  			*/

			// Create Report Instance Id
			l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "awc_report_pkg.createReportInstance",11,false);
			l_sp2.setString("USERID_SEARCH");				//1 Report Definition
			l_sp2.setArray(paramDesc);						// 2 Parameter Desc
			l_sp2.setArray(operatorDesc);					// 3 Operator Desc
			l_sp2.setArray(operandVals);					// 4 Operand Value
			l_sp2.setArray(operandDescs);					// 5 Operand Value Description
			l_sp2.setArray(searchConditions);				// 6 Condition array (criteria in db format)
			l_sp2.setString("USER_ID"+" "+"ASC");			//7 sort column (order by) and sort order
			l_sp2.setString("");							//8 sort order desc 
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

		System.out.println("==========================================");
		System.out.println("Instance Id : " +llonReportInstanceId );
		System.out.println("==========================================");
		
		//Create oracle stored procedure object to perform search
		l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMUSERIDMAINT.get_USER_List",6,false);
		l_sp1.setLong(llonReportInstanceId);	// 1 Report Instance Id
		String lstrPreviewType = "SCR";			//l_page.getParameter("PREVIEW");
		l_sp1.setString(lstrPreviewType);		//3 preview type
		l_sp1.setOutCursor();					// 4 Cursor
		l_sp1.setOutString();					// 5 Redirect URL (Used if preview type is not screen)
		l_sp1.setOutInt();						//6 error code
		l_sp1.setOutString();					//7 error msg

		if( curPage.isDebug()) l_sp1.dump( output);
		
		l_sp1.execute();
		
		int errorCode = l_sp1.getOutInt(5);
		String errorMsg = l_sp1.getOutString(6);
		
		if( curPage.isDebug()) 
		output.println(" Error Code "+errorCode+" Error Message: "+errorMsg);
		
		System.out.println("========================================== 1");  
		if(errorCode != 0) 
		{
			throw new Exception(errorMsg);
		} 		
		else if(lstrPreviewType == null || lstrPreviewType.trim().length() == 0 || lstrPreviewType.equalsIgnoreCase("SCR"))
		{
			System.out.println("========================================== 2");  
			int l_start_row = ( (curPage.getParameter( "br") == null || curPage.getParameter( "br").trim().length() == 0)? 0 : Integer.parseInt( curPage.getParameter( "br")));
			l_start_row = ( l_start_row < 0 ) ? 0 : l_start_row;
			
			System.out.println("========================================== 2.1");  
			wds_query l_sp1_query = l_sp1.getQuery(l_start_row,l_start_row + 200,3);
			

			System.out.println("========================================== 3" + l_sp1_query.num_rows());  
			if( curPage.isDebug()) l_sp1_query.dump( output);
			if( l_sp1_query.num_rows() == 0)
			{  
			   output.println( "<h2>No Records Found</h2>"); 
			}
			else
			{    	
				
				// Store search criteria in form of report instance id in session
				session.setAttribute("REPORTINSTANCEID",String.valueOf(llonReportInstanceId));
				
				wds_xml_query l_grid_query			=	new wds_xml_query( l_sp1_query); 
				
				String			l_grid_query_doc1	=	l_grid_query.getString();							
				wds_xml_doc		l_grid_query_doc	=	l_grid_query.get_wds_xml_doc();

				//String lstrViewURL		=	"javaScript:alert('Test');";
				//=================================================================
				// Load the grid
				//=================================================================
				Element  l_root				=	l_grid_query_doc.getDocumentElement();							
				
				//l_root.setAttribute( "editURL", lstrViewURL);
				NodeList l_root_children	=	l_root.getChildNodes();
				Element  l_columns     		=	(Element)l_root_children.item(0);
				
				NodeList l_columns_list		=	l_columns.getChildNodes();
				Element l_column			=	(Element)l_columns_list.item(0); 					
				Node l_text					=	l_column.getFirstChild(); 
				l_text.setNodeValue("User");				
				l_column = (Element)l_columns_list.item(1);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Default Client");

				l_column = (Element)l_columns_list.item(2);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("First Name");
				
				l_column = (Element)l_columns_list.item(3);  				
				l_text = l_column.getFirstChild();				
				l_text.setNodeValue("Last Name");
				
				l_column = (Element)l_columns_list.item(4);  				
				l_text = l_column.getFirstChild();				
				l_text.setNodeValue("Creation Date");
				
				l_column = (Element)l_columns_list.item(5);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Email");
				
				l_column = (Element)l_columns_list.item(6);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Active");
				
				String lstrCount			=	"200";
				Element l_rows				=	(Element)l_root_children.item(1);
				NodeList l_columns_list1	=	l_rows.getChildNodes();
				
				if(l_sp1_query.num_rows() < 200)
					  lstrCount = String.valueOf(l_sp1_query.num_rows());

				l_rows.setAttribute("count", lstrCount);

				l_rows.setAttribute("startrow", String.valueOf(l_start_row));

				l_rows.setAttribute("endbefore", String.valueOf(l_sp1_query.num_rows() + l_start_row));

				l_rows.setAttribute( "more", "true" );				

				if( curPage.isDebug()) l_grid_query_doc.htmlXmlOut( output);

				String l_tx_xlt = curPage.properties().http_base() + "/xlt/action_custom_user_maintenance_request.xlt";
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
