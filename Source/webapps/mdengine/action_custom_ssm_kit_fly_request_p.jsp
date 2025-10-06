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
		String		strSsmStatus		=		(String)session.getAttribute("SSM_STATUS");

		int			num_rows			=		Integer.parseInt(curPage.getParameterString("NOOFROWS"));
		
		String		strURL				=		"";
		int			errorCode;
		String		errorMsg			=		"";

		for(int i = 0; i < num_rows; i++) 
		{
			Vector	v_list		=	new Vector();
			String strSsmKitId	=	(String)curPage.getParameterString("SSM_KIT_ID_"+i);
			//System.out.println(strSsmKitId + "==================" + (String)curPage.getParameterString("STOCKNUMBER_"+i));
			if(((String)curPage.getParameterString("STOCKNUMBER_"+i)).length() > 0)	
			{
				if(strSsmKitId.equals(""))
					strSsmKitId = "null";
				
				v_list.add(strSsmKitId);		//SMM Kit Id#
				v_list.add(curPage.getParameterString("STOCKNUMBER_"+i));	//Stock Number
				v_list.add(curPage.getParameterString("DESC_"+i));	//Description
				v_list.add(curPage.getParameterString("QTY_"+i)); //Quantity

				String strShipWithout  = curPage.getParameterString("SHIPWITHOUT_"+i);
				if(strShipWithout.equals("-null-"))
					strShipWithout = "";
				v_list.add(strShipWithout);		//Ship Without
				
				String strStatus = curPage.getParameterString("STATUS_"+i);
				v_list.add(strStatus);	
				
/******************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/04/2011
   PDS		:	97176
*/			
			String strUnitCost = curPage.getParameterString("UNITCOST_"+i);
			v_list.add(strUnitCost);

			String strUnitPrice = curPage.getParameterString("UNITPRICE_"+i);
			v_list.add(strUnitPrice);

/* Ends
*/
/************************************************************************************************/	

				for(int k = 8; k < 50; k++)
				{
					v_list.add("null");
				}	
				System.out.println("Vlist : " + v_list);
			a_list.add(v_list);				
			}
			
		}  
		if(a_list.size() > 0)
		{
			if(!strSsmStatus.equals("Approved"))
			{
				if(strAction.equals("SAVE_EXIT") || strAction.equals("SENDSSM") || strAction.equals("REJECTSSM") || strAction.equals("APPROVESSM") || strAction.equals("PREVIOUS") || strAction.equals("NEXT") || strAction.equals("GOTOPAGE") || strAction.equals("MOREVALUES")|| strAction.equals("REMOVE")||strAction.equals("SENDTOCLIENT"))
				{
					sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_KIT.WG_SAVE" ,4,false);
					sp.setString(strSSM_NOM_ID);					//1								
					sp.setArray(a_list,strDiscriptorParam); 	//2
					sp.setOutInt();							//3
					sp.setOutString();							//4 	
					sp.execute();
					
					errorCode = sp.getOutInt(3);
					errorMsg = sp.getOutString(4);
					
					if(errorCode ==0)
					{
						if(strAction.equals("SAVE_EXIT"))
							strURL	=	"action_custom_ssm_search_request.jsp";
						else if(strAction.equals("MOREVALUES"))
							strURL	=	"action_custom_ssm_kit_fly_request.jsp";				
					}	
					else
					{		
						strURL	=	"";	
						strAction = "";
					}
					sp.closeStmt();
				}
			}
		}
		else
		{
			if(strAction.equals("SAVE_EXIT")) strURL	=	"action_custom_ssm_search_request.jsp";	
			if(strAction.equals("MOREVALUES")) strURL	=	"action_custom_ssm_kit_fly_request.jsp";			
		}
		if(strAction.equals("REMOVE"))
		{
			String deleteId			=	curPage.getParameterString("DELETEID");
			String strSsmKitId	=	(String)curPage.getParameterString("SSM_KIT_ID_"+deleteId);	
			sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_KIT.REMOVE_DATA",3);
			sp1.setInt(Integer.parseInt(strSsmKitId));	//1		
			sp1.setOutInt();								//2 error code
			sp1.setOutString();								//3 error msg
			sp1.execute();
			
			int errorCode1		=	sp1.getOutInt(2);
			errorMsg			=	sp1.getOutString(3);
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_kit_fly_request.jsp";
			}	
			else
			{					
				strURL = "";	
			}	
			sp1.closeStmt();
		}
		else if(strAction.equals("SENDSSM"))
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
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";		
			}	
			else
			{					
				strURL = "";			
			}
			sp1.closeStmt();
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
			if(errorCode1 == 0)
			{					
				strURL = "action_custom_ssm_search_request.jsp";
			}	
			else
			{					
				strURL = "";	
			}
			sp1.closeStmt();			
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
			strURL = strURL+"?CLIENT_ID="+strClient+"&SSM_NOM_ID="+strSSM_NOM_ID+"&MODULEID="+strModuleId;
	%>
		<jsp:forward page="<%=strURL%>"/>
		<!-- 	<form name="f1" action="<%=strURL%>">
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

			output.println("<div class=\"screen-description\">Kit on the Fly</div>"); 		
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
	    output.println("<div class=\"screen-description\">Kit on the Fly</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
	} 
	catch(Exception e) 
	{ 
		output.println("<div class=\"screen-description\">Kit on the Fly</div>");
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
