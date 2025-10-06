<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>

<%
	wds_xml_properties.initialize(getServletConfig());

	mde_skinstream	output				=		new mde_skinstream (out, " multi_form=\"Y\" ");
	wds_oracle_sp	sp					=		null;
	wds_oracle_sp	sp1					=		null;
	mde_custom_page	custPage			=		null;
	
	try 
	{
		wds_xml_vect_page curPage		=		new wds_xml_vect_page (session, request, output, "Show Data");
		custPage						=		new mde_custom_page (curPage, output);	
		
		ArrayList	a_list				=		new ArrayList();
		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};
		
		String		strSSM_NOM_ID		=		curPage.getParameterString("SSM_NOM_ID"); 
		String		strClient			=		curPage.getParameterString( "CLIENT_ID");
		String		strAction			=		curPage.getParameterString("ACTION");		
		String		strModuleId			=		curPage.getParameterString("MODULEID");		
		String		strMode				=		curPage.getParameterString("MODE");		
		String		strSsmStatus		=		(String)session.getAttribute("SSM_STATUS");		

		String		strURL				=		"";
		int			errorCode;
		String		errorMsg			=		"";
		Vector		v_Cat_group_id_lov	=	(Vector)session.getAttribute("CATGRPID");
		
		
		for(int i=0;i<v_Cat_group_id_lov.size();i++)
		{
			wds_ro_pair		objCatId	=	(wds_ro_pair)v_Cat_group_id_lov.get(i);
			int noOfRows	= Integer.parseInt(curPage.getParameterString("NOROWS_"+objCatId.first()));
			String catGroupId = objCatId.first();
			for(int j=0;j<noOfRows;j++)
			{
				Vector	v_list		=	new Vector();
				String strSsmCatId	=	(String)curPage.getParameterString("SSM_CAT_ID_"+catGroupId+"_"+j);
				String strCatId		=	"";
				String strCatValue	=	"";
				String strVlaidFlag	=	"";

				if(!((String)curPage.getParameterString("CAT_ID_"+catGroupId+"_"+j)).equals("-null-"))	
				{
					strCatId		= (String)curPage.getParameterString("CAT_ID_"+catGroupId+"_"+j);
					strCatValue		= (String)curPage.getParameterString("CAT_VAL_"+catGroupId+"_"+j);
					strVlaidFlag	= (String)curPage.getParameterString("VALID_FLAG_"+catGroupId+"_"+j);

				
					if(strSsmCatId.equals(""))
						strSsmCatId = "null";
					
					v_list.add(strSsmCatId);
					v_list.add(strCatId);
					v_list.add(strCatValue);
					v_list.add(strVlaidFlag);
					for(int k = 4; k < 50; k++)
					{
						v_list.add("null");
					}	
					a_list.add(v_list);
				}
			}
		}
		
		if(a_list.size() > 0)
		{
			if(!strSsmStatus.equals("Approved"))
			{
				if(strAction.equals("SAVE_EXIT") || strAction.equals("SENDSSM") || strAction.equals("REJECTSSM") || strAction.equals("APPROVESSM") || strAction.equals("PREVIOUS") || strAction.equals("NEXT") || strAction.equals("GOTOPAGE") || strAction.equals("MOREVALUES") || strAction.equals("REMOVE")|| strAction.equals("SENDTOCLIENT"))
				{
					session.removeAttribute("v_cat_label");
					session.removeAttribute("v_cat_value");

					sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_CATEGORY.WG_SAVE" ,4,false);
					sp.setInt(Integer.parseInt(strSSM_NOM_ID));					//1							
					sp.setArray(a_list,strDiscriptorParam); 	//2
					sp.setOutInt();							//3
					sp.setOutString();							//4 	
					sp.execute();
					
					errorCode = sp.getOutInt(3);
					errorMsg = sp.getOutString(4);
					sp.closeStmt();
					if(errorCode == 0)
					{
						if(strAction.equals("SAVE_EXIT"))
							strURL	=	"action_custom_ssm_search_request.jsp";
						else if(strAction.equals("MOREVALUES"))
							strURL	=	"action_custom_ssm_categories_request.jsp";				
					}	
					else
					{		
						strURL	=	"";
						strAction = "";
					
					}
				}
			}
		}
		else
		{
			if(strAction.equals("SAVE_EXIT")) strURL	=	"action_custom_ssm_search_request.jsp";			
			if(strAction.equals("MOREVALUES")) strURL	=	"action_custom_ssm_categories_request.jsp";	
		}

	/*	if(strAction.equals("REMOVE"))
		{
			String strSsmCatId			=	curPage.getParameterString("DELETEID");
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_CATEGORY.REMOVE_DATA",3);
			sp1.setInt(Integer.parseInt(strSsmCatId));	//1		
			sp1.setOutInt();								//2 error code
			sp1.setOutString();								//3 error msg
			sp1.execute();
			
			int errorCode1		=	sp1.getOutInt(2);
			errorMsg			=	sp1.getOutString(3);
			sp1.closeStmt();
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_categories_request.jsp";
			}	
			else
			{					
				strURL = "";	
			}	
		}	
		else 
		*/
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
			sp1.setString(strModuleId);	//strModuleId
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
		if(!strURL.equals(""))
		{

			strURL = strURL+"?CLIENT_ID="+strClient+"&SSM_NOM_ID="+strSSM_NOM_ID+"&MODULEID="+strModuleId+"&MODE="+strMode;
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

			output.println("<div class=\"screen-description\">Categories</div>"); 		
			output.println("<div class=\"known-exception-text\">"
					 + "Error : "+errorMsg
					 + "</div>");
			output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
				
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
	    output.println("<div class=\"screen-description\">Categories</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
	} 
	catch(Exception e) 
	{ 
		output.println("<div class=\"screen-description\">Categories</div>");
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
	    if(custPage != null) {
	        custPage.close();
		}		
	}
%>
