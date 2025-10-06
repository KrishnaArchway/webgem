<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,java.io.FileInputStream
,java.io.FileOutputStream
,java.io.*" %> 



<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out);
	wds_oracle_sp sp = null;
	wds_oracle_sp sp1 = null;
	wds_oracle_sp sp2 = null;
	mde_custom_page custPage = null;
	
	
	
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		
		custPage						=		new mde_custom_page (curPage, output);

		

		String		strClient			=		curPage.getParameterString("CLIENT_ID");
		String		strSSM_NOM_ID		=		curPage.getParameterString("SSM_NOM_ID");	
		String		strAction			=		curPage.getParameterString("ACTION");
		String		strModuleId			=		curPage.getParameterString("MODULEID");
		String		strSsmStatus		=		(String)session.getAttribute("SSM_STATUS");

		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};	
		
		String		strURL				=		"";	
		String		errorMsg			=		"";
		
		ArrayList	a_list				=		new ArrayList();
		Vector		lstrArrOperands		=		new Vector();
		Vector		l_screen_lov			=	new Vector ();
		Vector		l_screenAction_lov		=	new Vector ();

		String		srtClinetName		=		"";
		String		srtSKU				=		"";

		srtClinetName					=		curPage.getParameterString("CLIENT");
		srtSKU							=		curPage.getParameterString("OPERAND_1");

		lstrArrOperands.add(curPage.getParameterString("CLIENT_ID" ));			
		lstrArrOperands.add(curPage.getParameterString("OPERAND_1"));
	
		lstrArrOperands.add(curPage.getParameterString("OPERAND_2"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_3"));
		
		if(curPage.getParameterString("OPERAND_4").equals("-null-"))
			lstrArrOperands.add("");
		else
			lstrArrOperands.add(curPage.getParameterString("OPERAND_4"));
		
		if(curPage.getParameterString("OPERAND_5").equals("-null-"))
			lstrArrOperands.add("");
		else
			lstrArrOperands.add(curPage.getParameterString("OPERAND_5"));
		
		if(curPage.getParameterString("OPERAND_6").equals("-null-"))
			lstrArrOperands.add("");
		else
			lstrArrOperands.add(curPage.getParameterString("OPERAND_6"));

		if(curPage.getParameterString("OPERAND_7").equals("-null-"))
			lstrArrOperands.add("");
		else
			lstrArrOperands.add(curPage.getParameterString("OPERAND_7"));		
		
		lstrArrOperands.add(curPage.getParameterString("OPERAND_8"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_9"));
		
		if(curPage.parameterExists("OPERAND_10"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_10"));
		else
			lstrArrOperands.add("N");

		if(curPage.parameterExists("OPERAND_11"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_11"));
		else
			lstrArrOperands.add("N");
		
		lstrArrOperands.add(curPage.getParameterString("OPERAND_12"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_13"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_14"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_15"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_16"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_17"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_18"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_19"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_20"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_22"));
		
/***************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 06/30/2011
   PDS		:	97176
*/
		if(curPage.parameterExists("OPERAND_23"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_23"));
		else
			lstrArrOperands.add("N");		
		
		lstrArrOperands.add(curPage.getParameterString("OPERAND_24"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_25"));
		//for(int j=22;j<50;j++)
		for(int j=25;j<50;j++)
		{
			lstrArrOperands.add("null");
		}
/* Ends
*/
/***************************************************************************/
  	
		
		a_list.add(lstrArrOperands);	

/*************************************************************************************************/			
	if(a_list.size() > 0)
		{
			if(!strSsmStatus.equals("Approved"))
			{
				if(strAction.equals("SAVE_EXIT") || strAction.equals("SENDSSM") || strAction.equals("REJECTSSM") || strAction.equals("APPROVESSM") || strAction.equals("PREVIOUS") || strAction.equals("NEXT") || strAction.equals("GOTOPAGE") || strAction.equals("SENDTOCLIENT"))
				{
					//Create oracle stored procedure object
					sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_MAIN.WG_SAVE",5,false);
					sp.setString(strClient);				//1   		
					sp.setInt(Integer.parseInt(strSSM_NOM_ID));			//2
					sp.setArray(a_list,strDiscriptorParam); //3	
					sp.setOutInt();							//4 error code
					sp.setOutString();						//5 error msg
					sp.execute();		

					int errorCode = sp.getOutInt(4);
					errorMsg = sp.getOutString(5);
					sp.closeStmt();
					if(errorCode == 0)
					{
						strURL = "action_custom_ssm_search_request.jsp"; 
						sp2 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.GET_SCREEN_LOV",4);
						sp2.setString(strSSM_NOM_ID);			//1
						int l_iIdxCur2 = sp2.setOutCursor();	//2
						sp2.setOutInt();						//3
						sp2.setOutString();					//4
						sp2.execute();

						String errorCode2	= sp2.getOutString(3);
						String errorMsg2	= sp2.getOutString(4);
						
						if(errorCode2 != null && !errorCode2.equals("0")) 
						{
							throw new Exception(errorMsg2);
						} 
						else 
						{
							wds_query l_sp1_query2 = sp2.getQuery();
							sp2.closeStmt();

							for( int i = 0; i < l_sp1_query2.num_rows(); ++i)
							{
								l_screen_lov.add( new wds_ro_pair(l_sp1_query2.col( i, 0).getString(),l_sp1_query2.col( i, 1).getString()));
							  
								l_screenAction_lov.add( new wds_ro_pair(l_sp1_query2.col( i, 0).getString(),l_sp1_query2.col( i, 2).getString()));
							}
						}
						
						session.removeAttribute("ACTIONLOV");
						session.removeAttribute("SCREENLOV");
						session.setAttribute("ACTIONLOV",l_screenAction_lov);
						session.setAttribute("SCREENLOV",l_screen_lov);
					}
					else
					{
						strAction = "";
						strURL = "";	
					}
				}
			}
		}
		
		
		if(strAction.equals("SENDSSM"))
		{
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.SEND_FOR_AUTHORIZATION",5);
			sp1.setString(strClient);						//1   						
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));	//2		
			sp1.setOutString();								//3
			sp1.setOutInt();								//4 error code
			sp1.setOutString();								//5 error msg
			sp1.execute();
			
			int errorCode1		=	sp1.getOutInt(4);
			errorMsg			=	sp1.getOutString(5);
			
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";
			}	
			else
			{					
				String strErrorList  = sp1.getOutString(3);	
				if(strErrorList == null)
					errorMsg = sp1.getOutString(5);
				else
					errorMsg = strErrorList;
				
				strURL = "";	
			}	
			sp1.closeStmt();
		}
		else if(strAction.equals("REJECTSSM"))
		{
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.REJECT_REQUEST ",4,false);
			sp1.setString(strClient);		//1   		
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));			//2		
			sp1.setOutInt();					//3 error code
			sp1.setOutString();				//4 error msg
			sp1.execute();
			int errorCode1		=	sp1.getOutInt(3);
			errorMsg			=	sp1.getOutString(4);
			sp1.closeStmt();
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";		
			}	
			else
			{					
				strURL = "";			
			}								
		}
		else if(strAction.equals("APPROVESSM"))
		{
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.APPROVED",5,false);
			sp1.setString(strClient);						//1   						
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));	//2		
			sp1.setOutString();								//3
			sp1.setOutInt();								//4 error code
			sp1.setOutString();								//5 error msg
			sp1.execute();
			
			int errorCode1		=	sp1.getOutInt(4);
			errorMsg			=	sp1.getOutString(5); 
			
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";
			}	
			else
			{					
				String strErrorList  = sp1.getOutString(3);	
				if(strErrorList == null)
					errorMsg = sp1.getOutString(5);
				else
					errorMsg = strErrorList;

				strURL = "";	
			}	
			sp1.closeStmt();						
		}		
		else if(strAction.equals("DELETESSM"))
		{
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.CANCEL_REQUEST",4,false);
			sp1.setString(strClient);							//1   		
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));		//2		
			sp1.setOutInt();									//3 error code
			sp1.setOutString();									//4 error msg
			sp1.execute();
			int errorCode1		=	sp1.getOutInt(3);
			errorMsg			=	sp1.getOutString(4);
			sp1.closeStmt();
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";
			}	
			else
			{					
				strURL = "";	
			}			
		
		}
		else if(strAction.equals("NEXT"))
		{
			session.removeAttribute("v_cat_label");
			session.removeAttribute("v_cat_value");

			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.GET_NEXT_SCREEN",6,false);
			sp1.setString(strModuleId);
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));		//2	
			sp1.setOutString();									//3 Action to Go
			sp1.setOutString();									//4 Action to Go
			sp1.setOutInt();									//5 error code
			sp1.setOutString();									//6 error msg
			sp1.execute();
			int errorCode1		=	sp1.getOutInt(5);
			errorMsg			=	sp1.getOutString(6);
			
			if(errorCode1 == 0)
			{					
				strModuleId = sp1.getOutString(3);
				strURL = sp1.getOutString(4)+".jsp";
			}	
			else
			{					
				strURL = "";	
			}	
			sp1.closeStmt();
		
		}
		else if(strAction.equals("PREVIOUS"))
		{
			session.removeAttribute("v_cat_label");
			session.removeAttribute("v_cat_value");

			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.GET_PREVIOUS_SCREEN",6,false);
			sp1.setString(strModuleId);							//1   		
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));		//2	
			sp1.setOutString();									//3 Module Id
			sp1.setOutString();									//4 Action to Go
			sp1.setOutInt();									//5 error code
			sp1.setOutString();									//6 error msg
			sp1.execute();
			int errorCode1		=	sp1.getOutInt(5);
			errorMsg			=	sp1.getOutString(6);			
			if(errorCode1 == 0)
			{	
				strModuleId = sp1.getOutString(3);
				strURL = sp1.getOutString(4)+".jsp";
			}	
			else
			{					
				strURL = "";	
			}			
			sp1.closeStmt();
		}
		else if(strAction.equals("GOTOPAGE"))
		{	
			session.removeAttribute("v_cat_label");
			session.removeAttribute("v_cat_value");
			Vector		v_screenAction_lov	=	(Vector)session.getAttribute("ACTIONLOV");
			for(int i=0;i<v_screenAction_lov.size();i++)
			{
				wds_ro_pair objRowPair	=	(wds_ro_pair)v_screenAction_lov.get(i);
				if((objRowPair.first()).equals(strModuleId))
					strURL = objRowPair.second()+".jsp";
			}	
					
		
		}
/********************************************************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/19/2011
   PDS		:	Vendor to client email (second SSM)
*/
		else if(strAction.equals("SENDTOCLIENT"))
		{
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_INIT.SEND_TO_CLIENT",5,false);
			sp1.setString(strClient);						//1   						
			sp1.setInt(Integer.parseInt(strSSM_NOM_ID));	//2		
			sp1.setOutString();								//3
			sp1.setOutInt();								//4 error code
			sp1.setOutString();								//5 error msg
			sp1.execute();
			
			int errorCode1		=	sp1.getOutInt(4);
			errorMsg			=	sp1.getOutString(5); 
			
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";
			}	
			else
			{					
				String strErrorList  = sp1.getOutString(3);	
				if(strErrorList == null)
					errorMsg = sp1.getOutString(5);
				else
					errorMsg = strErrorList;

				strURL = "";	
			}	
			sp1.closeStmt();	
		}
/* Ends
*/
/********************************************************************************************************************/				
/************************************************************************************************/	
		
		if(!strURL.equals(""))
		{
			session.setAttribute("CLIENTNAME",srtClinetName);
			session.setAttribute("SKU",srtSKU);
			
		strURL = strURL+"?CLIENT_ID="+strClient+"&SSM_NOM_ID="+strSSM_NOM_ID+"&MODULEID="+strModuleId;
	%>
			<jsp:forward page="<%=strURL%>"/>
		<!-- 
			<form name="f1" action="<%=strURL%>">
				<input type="hidden" name="CLIENT_ID" value="<%=strClient%>">
				<input type="hidden" name="SSM_NOM_ID" value="<%=strSSM_NOM_ID%>">
				<input type="hidden" name="MODULEID" value="<%=strModuleId%>">
			</form>
			<script>
				document.f1.submit();
			</script>
			-->
	<%
		}
		else
		{
			if(errorMsg.equals("") || errorMsg == null)
				errorMsg = " Contact Your System Administrator";

			output.println("<div class=\"screen-description\">Main SKU Attributes</div>"); 
			output.println("<div class=\"known-exception-text\">"
					 + "Error : "+errorMsg
					 + "</div>");
			output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
				
		}
		curPage.bottom();
	    output.add_skin(curPage.session());
 
	} 
	catch(wds_xml_session_exception e) 
	{
		output.println("<h2>Session Terminated</h2>");
	    wds_html_page.clientSideTimedRedirect(output, mde_action_base.m_logon_page, 2);
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h2>wds_xml_session_exception</h2>");
	        output.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
		output.println("<div class=\"screen-description\">Main SKU Attributes</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
		
	} 
	catch(Exception e) 
	{ 
		output.println("<div class=\"screen-description\">Main SKU Attributes</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
		e.printStackTrace();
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
		
	} finally {
	    if(sp != null) {
	        sp.closeStmt();
		}
		if(sp1 != null) {
	        sp1.closeStmt();
		}
	    if(custPage != null) {
	        custPage.close();
		}		
	}
%>
 