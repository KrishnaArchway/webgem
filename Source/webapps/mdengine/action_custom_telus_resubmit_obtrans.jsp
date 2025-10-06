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
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.

		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");

		output.println("function validateForm(str) {");						
		output.println(" if(str=='Search')");
		output.println(" {");			
			output.println("document.pstmain1.SEARCH_FLAG.value = 'Y';");	
			output.println("document.pstmain1.action = 'action_custom_telus_resubmit_obtrans.jsp?self=Y';");	
			output.println(" processmain1(this);");
		output.println(" }");			
		output.println("}");	
		
		output.println("function submitSelected() {");						
		output.println(" var myList='';");
		output.println("if(confirm('The selected rejected transaction(s) will be resubmitted to SAP.  Do you want to proceed?'))");
		output.println("{");
		output.println(" var checkboxes = document.getElementsByTagName('input');");
        output.println(" for (var i = 0; i < checkboxes.length; i++) {");
        output.println("     if (checkboxes[i].type == 'checkbox' && checkboxes[i].checked) ");
		output.println(" 	 {");
		output.println("       if(myList==''){ myList = checkboxes[i].value;} else {");
		output.println("       	myList=myList+'|'+checkboxes[i].value; }");
        output.println("     }");
        output.println("  }");	
		output.println("  if(myList == '') { alert('Please select atleast one record to resubmit.')}else{");	
		output.println("  document.pstmain2.SELECTED_WMS_ID.value=myList;");
		output.println("  document.pstmain2.SUBMIT_WMS_ID.value='Y';");		
		output.println("  document.pstmain2.action = 'action_custom_telus_resubmit_obtrans.jsp?self=Y';");	
		output.println(" processmain2(this);");		
		output.println("} }");
		output.println("}");

		output.println("function removeSelected() {");						
		output.println(" var myList='';");
		output.println("if(confirm('The selected rejected transaction(s) will be removed from the list of rejects and no longer accessible using this screen.  Do you want to proceed? '))");
		output.println("{");
		output.println(" var checkboxes = document.getElementsByTagName('input');");
        output.println(" for (var i = 0; i < checkboxes.length; i++) {");
        output.println("     if (checkboxes[i].type == 'checkbox' && checkboxes[i].checked) ");
		output.println(" 	 {");
		output.println("       if(myList==''){ myList = checkboxes[i].value;} else {");
		output.println("       	myList=myList+'|'+checkboxes[i].value; }");
        output.println("     }");
        output.println("  }");	
		output.println("  if(myList == '') { alert('Please select atleast one record to resubmit.')}else{");	
		output.println("  document.pstmain2.SELECTED_WMS_ID.value=myList;");
		output.println("  document.pstmain2.SUBMIT_WMS_ID.value='R';");		
		output.println("  document.pstmain2.action = 'action_custom_telus_resubmit_obtrans.jsp?self=Y';");	
		output.println(" processmain2(this);");
		output.println("} }");
		output.println("}");
		
		
		output.println("function checkAll() {");								
		output.println(" var checkboxes = document.getElementsByTagName('input');");
        output.println(" for (var i = 0; i < checkboxes.length; i++) {");
        output.println("     if (checkboxes[i].type == 'checkbox') ");
		output.println(" 	 {");
		output.println("       checkboxes[i].checked=true;");		
        output.println("     }");
        output.println("  }");				
		output.println("}");	
		
		output.println("function clearAll() {");								
		output.println(" var checkboxes = document.getElementsByTagName('input');");
        output.println(" for (var i = 0; i < checkboxes.length; i++) {");
        output.println("     if (checkboxes[i].type == 'checkbox') ");
		output.println(" 	 {");
		output.println("       checkboxes[i].checked=false;");		
        output.println("     }");
        output.println("  }");				
		output.println("}");	
		
		output.println("function resetAllElements() {");
		output.println("var clinetExists = document.getElementsByName(\"CLIENT\");");				
		output.println("if(clinetExists.length > 1) {");
		output.println(" document.main1.CLIENT.value='';");	
		output.println("}");
		output.println(" document.main1.INTERFACE_NO.value='';");			
		output.println(" document.main1.EXTERNAL_ID.value='';");			
		output.println(" document.main1.PROCESS_START.value='';");	
		output.println(" document.main1.PROCESS_END.value='';");	
		output.println(" document.main1.TRANS_START.value='';");	
		output.println(" document.main1.TRANS_END.value='';");			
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
	    output.println("<div class=\"screen-description\">RESUBMIT REJECTED OUTBOUND TRANSACTIONS</div><br><br>");	
	    		
		wds_form l_form1 = new wds_form( output, "main1", "action_custom_telus_resubmit_obtrans.jsp?self=Y");
		wds_form l_form2 = new wds_form( output, "main2", "");
		
		String l_onChange = " onChange=\"document.pst" + l_form1.form_name() + ".action = 'action_custom_telus_resubmit_obtrans.jsp?self=Y'; "
  					  + "process" + l_form1.form_name() + "(this.form, true); dalert('x3');\" "
					  ;
	    

//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		Vector l_client_lov				=	new Vector();
		Vector l_interface_lov			=	new Vector();		
		Vector l_externalId_lov			=	new Vector();		
		
		String	user_id					=	"";
		String	l_client				=	"";
		String	strSearch_flag			=	"";
		String	l_InterfaceNumber		=	"";
		String	l_ExternalId			=	"";
		
		String	lstrProcessStartDt		=	"";
		String	lstrProcessEndDt		=	"";
		String	lstrTransStartDt		=	"";
		String	lstrTransEndDt			=	"";
		String	strSubmitedId			=	"N";
		String	strSelectedId			=	"";
		int 	countResubmitted		=	0;
		
			
		wds_element l_e1		=	null;
				
		user_id					=	curPage.session().getValue("USER_ID");
		l_client				=	curPage.session().getValue("CLIENT");
				
		if( !curPage.parameterExists( "self"))
		{
			session.removeAttribute("SELECTEDCLIENT");
			session.removeAttribute("INTERFACE_NO");
			session.removeAttribute("EXTERNAL_ID");
			session.removeAttribute("PROCESS_START");
			session.removeAttribute("PROCESS_END");
			session.removeAttribute("TRANS_START");
			session.removeAttribute("TRANS_END");
			session.removeAttribute("SEARCH_FLAG");
		}
		
		if( curPage.parameterExists( "SEARCH_FLAG"))
		{
			strSearch_flag = curPage.getParameterString( "SEARCH_FLAG");
			session.setAttribute("SEARCH_FLAG",strSearch_flag);
		}
		else if(session.getAttribute("SEARCH_FLAG") != null)
		{
	        strSearch_flag 	= (String)session.getAttribute("SEARCH_FLAG"); 
		}  		
		
		if( curPage.parameterExists( "CLIENT"))
		{
			l_client = curPage.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		if( curPage.parameterExists( "INTERFACE_NO"))
		{
			l_InterfaceNumber = curPage.getParameterString( "INTERFACE_NO");
			session.setAttribute("INTERFACE_NO",l_InterfaceNumber);
		}
		else if(session.getAttribute("INTERFACE_NO") != null)
		{
	        l_InterfaceNumber = (String)session.getAttribute("INTERFACE_NO"); 
		}  
		
		if( curPage.parameterExists( "EXTERNAL_ID"))
		{
			l_ExternalId = curPage.getParameterString( "EXTERNAL_ID");
			session.setAttribute("EXTERNAL_ID",l_ExternalId);
		}
		else if(session.getAttribute("EXTERNAL_ID") != null)
		{
	        l_ExternalId = (String)session.getAttribute("EXTERNAL_ID"); 
		}  
		
		if( curPage.parameterExists( "PROCESS_START"))
		{
			lstrProcessStartDt = curPage.getParameterString( "PROCESS_START");
			session.setAttribute("PROCESS_START",lstrProcessStartDt);
		}
		else if(session.getAttribute("PROCESS_START") != null)
		{
	        lstrProcessStartDt = (String)session.getAttribute("PROCESS_START"); 
		} 
		
		if( curPage.parameterExists( "PROCESS_END"))
		{
			lstrProcessEndDt = curPage.getParameterString( "PROCESS_END");
			session.setAttribute("PROCESS_END",lstrProcessEndDt);
		}
		else if(session.getAttribute("PROCESS_END") != null)
		{
	        lstrProcessEndDt = (String)session.getAttribute("PROCESS_END"); 
		} 
		
		if( curPage.parameterExists( "TRANS_START"))
		{
			lstrTransStartDt = curPage.getParameterString( "TRANS_START");
			session.setAttribute("TRANS_START",lstrTransStartDt);
		}
		else if(session.getAttribute("TRANS_START") != null)
		{
	        lstrTransStartDt = (String)session.getAttribute("TRANS_START"); 
		} 
		
		if( curPage.parameterExists( "TRANS_END"))
		{
			lstrTransEndDt = curPage.getParameterString( "TRANS_END");
			session.setAttribute("TRANS_END",lstrTransEndDt);
		}
		else if(session.getAttribute("TRANS_END") != null)
		{
	        lstrTransEndDt = (String)session.getAttribute("TRANS_END"); 
		} 
		
		
		
		
		if(curPage.parameterExists("SUBMIT_WMS_ID"))
			strSubmitedId	=	curPage.getParameter("SUBMIT_WMS_ID");
		
		if(strSearch_flag == null || strSearch_flag.equals(""))		
		{
			strSearch_flag = "N";
		}
				
//=====================================================================================
// Submit selected WMS Id
		if(strSubmitedId.equals("Y"))
		{
			strSelectedId = curPage.getParameter("SELECTED_WMS_ID");
			
			l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "TELUS_RESUBMIT_OBTRANS.RESUBMIT_OBTRANS",5);
			l_sp1.setString(l_client);			//1    	Client Id
			l_sp1.setString(strSelectedId);		//2    	Selected WMS Id
			l_sp1.setOutInt();					//3		Count Resumitted
			l_sp1.setOutInt();					//4		SQL Code
			l_sp1.setOutString();       		//5		SQL Message
			l_sp1.execute();
			
			
			int 	errorCode	= 	l_sp1.getOutInt(4);
			String  errorMsg	= 	l_sp1.getOutString(5);
			
			if(errorCode > 0 ) 
			{				
				throw new Exception(errorMsg);
			} 
			else 
			{
				countResubmitted	= 	l_sp1.getOutInt(3);						
			}
			l_sp1.closeStmt();
		}
		
		if(strSubmitedId.equals("R"))
		{
			strSelectedId = curPage.getParameter("SELECTED_WMS_ID");
			
			l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "TELUS_RESUBMIT_OBTRANS.REMOVE_OBTRANS",4);
			l_sp1.setString(l_client);			//1    	Client Id
			l_sp1.setString(strSelectedId);		//2    	Selected WMS Id			
			l_sp1.setOutInt();					//3		SQL Code
			l_sp1.setOutString();       		//4		SQL Message
			l_sp1.execute();
			
			
			int 	errorCode	= 	l_sp1.getOutInt(3);
			String  errorMsg	= 	l_sp1.getOutString(4);
			
			if(errorCode != 0 ) 
			{	
				throw new Exception(errorMsg);
			} 			
			l_sp1.closeStmt();
		}
		
//=================== End of Submit Selected Id ============================================

		
//=====================================================================================
		// Creating Client LOV

		wds_query     l_sp1_query1      = 	l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);
		
//=================== End of Getting Client ============================================		

//======================================================================================
		//Creating Interface LOV		
		l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "TELUS_RESUBMIT_OBTRANS.INTERFACE_LOV",4);
		l_sp1.setString(l_client);				//1    	Client Id
		int l_iIdxCur1 = l_sp1.setOutCursor(); 	//2		Out Cursor
		l_sp1.setOutInt();						//3		SQL Code
		l_sp1.setOutString();       			//4		SQL Message
		l_sp1.execute();
		
		int 	errorCode1	= l_sp1.getOutInt(3);
		String errorMsg1	= l_sp1.getOutString(4);
		
		if(errorCode1 > 0) 
		{
			throw new Exception(errorMsg1);
		} 
		else 
		{
			wds_query l_sp1_query = l_sp1.getQuery();			
			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
			{
				l_interface_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
			}			
		}
		l_sp1.closeStmt();
		
//=================== End of Getting Interface ============================================		


		
		
		//l_form1.add( l_e1 = new wds_sel_query(l_form1, false,"Client", "CLIENT",l_client, true, l_client_lov));
				
		wds_element l_e = null;
		l_e = new wds_sel_query( l_form1, false, "Client", "CLIENT", l_client, true, l_client_lov);
		l_e.setMoreAttrib( l_onChange );		
		l_form1.add(l_e);
	
		l_form1.add( l_e1 = new wds_sel_query(l_form1, false,"Interface #", "INTERFACE_NO",l_InterfaceNumber, false, l_interface_lov));
		
		l_form1.add( l_e1 = new wds_text(l_form1, false, "External ID", "EXTERNAL_ID",l_ExternalId, false, 45, 40));
		
		wds_element l_e_TransStartDate = null;
		l_e_TransStartDate = new wds_date(l_form1, false, "Trans Start", "TRANS_START", lstrTransStartDt, false);			
	   	l_form1.add(l_e_TransStartDate);
		
		wds_element l_e_TransEndDate = null;
		l_e_TransEndDate = new wds_date(l_form1, false, "&nbsp;&nbsp;&nbsp;Trans End", "TRANS_END", lstrTransEndDt, false);		
		l_e_TransEndDate.setAppend();
	   	l_form1.add(l_e_TransEndDate);
		
		wds_element l_e_ProcessStartDate = null;
		l_e_ProcessStartDate = new wds_date(l_form1, false, "Process Start", "PROCESS_START", lstrProcessStartDt, false);				
	   	l_form1.add(l_e_ProcessStartDate);
		
		wds_element l_e_ProcessEndDate = null;
		l_e_ProcessEndDate = new wds_date(l_form1, false, "Process End", "PROCESS_END", lstrProcessEndDt, false);		
		l_e_ProcessEndDate.setAppend();
	   	l_form1.add(l_e_ProcessEndDate);
		
		
		
		if( curPage.parameterExists( "self"))
			l_form1.load_request( request);
		
		l_form1.add( new wds_hidden(l_form1, "SEARCH_FLAG", strSearch_flag));
		
	 	l_form1.addExtraBackURL("action_menu_request.jsp?x=x&PRES_ID=0");				
		l_form1.addButton("Reset", "Reset", "", "", "resetAllElements();");			
		l_form1.addButton("Search", "Search", "", "", "validateForm(this.name);");
		
		
		l_form1.render_all();
		
		
		if(strSearch_flag.equals("Y"))
		{			
			int 	errorCode2 	= 0;
			String 	errorMsg2 	= "";
			if(countResubmitted > 0)
			{				
				output.println("<div class=\"savemsg-text\" style=\"width: 750px;\"> Successfully resubmitted "+countResubmitted+" record(s).</div>");
			}
						
			//Create oracle stored procedure object to perform search
			l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "TELUS_RESUBMIT_OBTRANS.GET_REJ_TRANS",10,false);
			l_sp1.setString(l_client);				//1		Client Id		
			if(l_InterfaceNumber.equals("-null-"))	
				l_InterfaceNumber = "";
			l_sp1.setString(l_InterfaceNumber);		//2		Interface#				
			l_sp1.setString(l_ExternalId);			//3		External Id		
						
			l_sp1.setString(lstrTransStartDt);		//4 	Trans Start Date		
			l_sp1.setString(lstrTransEndDt);		//5		Trans End Date					
			
			l_sp1.setString(lstrProcessStartDt);	//6 	Process Start Date		
			l_sp1.setString(lstrProcessEndDt);		//7 	Process End Date		
			
			l_sp1.setOutCursor();					//8		Out Cursor		
			l_sp1.setOutInt();						//9		SQL Code		
			l_sp1.setOutString();					//10	SQL Message		
			l_sp1.execute();
			
			errorCode2 	= 	l_sp1.getOutInt(9);
			errorMsg2 	= 	l_sp1.getOutString(10);
			
			
			
			
			if(errorCode2 > 0) 
			{
				throw new Exception(errorMsg2);
			} 
			else 
			{
				
				int l_start_row = ( (curPage.getParameter( "br") == null || curPage.getParameter( "br").trim().length() == 0)? 0 : Integer.parseInt( curPage.getParameter( "br")));
				l_start_row = ( l_start_row < 0 ) ? 0 : l_start_row;
				
				wds_query l_sp1_query = l_sp1.getQuery(l_start_row,l_start_row + 20,8);

				//if( curPage.isDebug()) l_sp1_query.dump( output);
				
				if( l_sp1_query.num_rows() == 0)
				{  
				   output.println( "<h2>No Records Found</h2>"); 
				}
				else
				{
					wds_xml_query l_grid_query     	= 	new wds_xml_query( l_sp1_query); 					
					String   l_grid_query_doc1 		= 	l_grid_query.getString();									
					wds_xml_doc   l_grid_query_doc 	= 	l_grid_query.get_wds_xml_doc();
					//=================================================================
					// Load the grid
					//=================================================================
					Element  l_root				=	l_grid_query_doc.getDocumentElement();				
				
					NodeList l_root_children	=	l_root.getChildNodes();
					Element  l_columns     		=	(Element)l_root_children.item(0);
					
					NodeList l_columns_list		=	l_columns.getChildNodes();

					Element l_column			=	(Element)l_columns_list.item(0); 					
					Node l_text					=	l_column.getFirstChild(); 
					l_column.setAttribute("hidden","true");
				
					l_column = (Element)l_columns_list.item(1);  				
					l_text = l_column.getFirstChild(); 				
					l_text.setNodeValue("Interface#");

					l_column = (Element)l_columns_list.item(2);  				
					l_text = l_column.getFirstChild(); 				
					l_text.setNodeValue("External ID");

					l_column = (Element)l_columns_list.item(3);  				
					l_text = l_column.getFirstChild();				
					l_text.setNodeValue("Client Order#");

					l_column = (Element)l_columns_list.item(4);  				
					l_text = l_column.getFirstChild();				
					l_text.setNodeValue("Trans Date");

					l_column = (Element)l_columns_list.item(5);  				
					l_text = l_column.getFirstChild(); 				
					l_text.setNodeValue("Process Date");
					
					String lstrCount			=	"20";
					Element l_rows				=	(Element)l_root_children.item(1);
					
					if(l_sp1_query.num_rows() < 20)
						  lstrCount = String.valueOf(l_sp1_query.num_rows());
					
					l_rows.setAttribute("count", lstrCount);
					l_rows.setAttribute("startrow", String.valueOf(l_start_row));
					l_rows.setAttribute("endbefore", String.valueOf(l_sp1_query.num_rows() + l_start_row));
					l_rows.setAttribute("more", "true" );				
					
					if( curPage.isDebug()) l_grid_query_doc.htmlXmlOut( output);

					String l_tx_xlt = curPage.properties().http_base() + "/xlt/action_custom_telus_resubmit_obtrans.xlt";
					if( curPage.isDebug())
					{
							output.println( "<h4>Grid Transformation Stylesheet</h4>");
							output.println( "<pre>" + l_tx_xlt + "</pre><br/>");
					}
					l_grid_query_doc.transform( l_tx_xlt, output.getWriter());
					//output.println("</td></tr></table>");
					
					//wds_form l_form2 = new wds_form( output, "main2", "action_custom_telus_resubmit_obtrans.jsp");
					l_form2.add( new wds_hidden(l_form2, "SELECTED_WMS_ID", ""));
					l_form2.add( new wds_hidden(l_form2, "SUBMIT_WMS_ID", "N"));
					
					l_form2.add( new wds_hidden(l_form2, "SEARCH_FLAG", strSearch_flag));
					l_form2.add( new wds_hidden(l_form2, "INTERFACE_NO", l_InterfaceNumber));
					l_form2.add( new wds_hidden(l_form2, "EXTERNAL_ID", l_ExternalId));
					l_form2.add( new wds_hidden(l_form2, "PROCESS_START", lstrProcessStartDt));
					l_form2.add( new wds_hidden(l_form2, "PROCESS_END", lstrProcessEndDt));
					l_form2.add( new wds_hidden(l_form2, "TRANS_START", lstrTransStartDt));
					l_form2.add( new wds_hidden(l_form2, "TRANS_END", lstrTransEndDt));
								
					l_form2.m_table_class = "";			
					l_form2.addButton("ClearAll", "Clear All", "", "", "clearAll();");
					l_form2.addButton("CheckAll", "Check All", "", "", "checkAll();");
					l_form2.addButton("Resubmit", "Resubmit", "", "", "submitSelected();");
					l_form2.addButton("Remove", "Remove", "", "", "removeSelected();");
					l_form2.render_all();
					
				}
				l_sp1.closeStmt();
					
			}	
		}
		 
		curPage.bottom();
		output.add_skin(curPage.session());		 
		
	} catch(wds_xml_session_exception e) {
		e.printStackTrace();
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
		e.printStackTrace();
		output.println("<h2>System Error</h2>");		
	    output.println("<div class=\"known-exception-text\">"
	                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
	                 + "</div>");
		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go(-1);'\">");			 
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
