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
		
		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};	
		
		String strAction				=	"";
		
		String strMode					=	"";
		String strURL					=	"";
		String errorMsg					=	"";
		String user_id					=	"";
		String clinetSelected			=	"";
		String lastName					=	"";
		String firstName				=	"";
		String phoneNo					=	"";
		String faxNo					=	"";
		String email					=	"";
		String defaultClient			=	"";
		String activeFlag				=	"";
		String responsibilitySelected	=	"";
		String reportingLeveltSelected	=	"";
		String strPass					=	"";

		int errorCode					=	-1;
		
		if(curPage.parameterExists( "ACTION"))
			strAction = curPage.getParameterString("ACTION");
		System.out.println("Action : " + strAction);

		if(!strAction.equals("RESET"))
		{
			if(curPage.parameterExists( "MODE"))
				strMode = curPage.getParameterString("MODE");

			if(curPage.parameterExists( "USER_ID"))
				user_id = curPage.getParameterString("USER_ID");

			if(curPage.parameterExists("CLIENTS"))
				clinetSelected = curPage.getParameterString("CLIENTS") + "|";
			
			if(curPage.parameterExists("LASTNAME"))
				lastName = curPage.getParameterString("LASTNAME");

			if(curPage.parameterExists("FIRSTNAME"))
				firstName = curPage.getParameterString("FIRSTNAME");

			if(curPage.parameterExists("PHONENO"))
				phoneNo = curPage.getParameterString("PHONENO");

			if(curPage.parameterExists("FAXNO"))
				faxNo = curPage.getParameterString("FAXNO");
			
			if(curPage.parameterExists("EMAIL"))
				email = curPage.getParameterString("EMAIL");

			if(curPage.parameterExists("DEFAULTCLIENT"))
			{
				if(curPage.getParameterString("DEFAULTCLIENT").equalsIgnoreCase("-null-"))
					defaultClient="";
				else
					defaultClient = curPage.getParameterString("DEFAULTCLIENT");
			}

			if(curPage.parameterExists("ACTIVEFALG"))
			{
				if(curPage.getParameterString("ACTIVEFALG").equalsIgnoreCase("-null-"))
					activeFlag="";
				else
					activeFlag = curPage.getParameterString("ACTIVEFALG");
			}

			if(curPage.parameterExists("FUNCRESP"))
				responsibilitySelected = curPage.getParameterString("FUNCRESP")+"|";

			if(curPage.parameterExists("SECREPLEVEL"))
				reportingLeveltSelected = curPage.getParameterString("SECREPLEVEL")+"|";

			
			

			String[]	a_ClientList		=	clinetSelected.replace('|',',').split(",");
			String[]	a_Responsibility	=	responsibilitySelected.replace('|',',').split(",");
			String[]	a_ReportingLevel	=	reportingLeveltSelected.replace('|',',').split(",");
			
			ArrayList	l_Client_List		=	new ArrayList();
			ArrayList	l_Responsibility	=	new ArrayList();
			ArrayList	l_ReportingLevel	=	new ArrayList();
			
			for( int i = 0; i < a_ClientList.length; ++i)
			{
			   Vector	v_Client_List	=	new Vector();
			   v_Client_List.add(a_ClientList[i]);
			  
			   for(int i1=1;i1<50;i1++)
				{
					v_Client_List.add("null");
				}
				
				l_Client_List.add(v_Client_List);			
			}

			for( int i = 0; i < a_Responsibility.length; ++i)
			{
			   Vector	v_responsibility	=	new Vector();
			   v_responsibility.add(a_Responsibility[i]);
			  
			   for(int i1=1;i1<50;i1++)
				{
					v_responsibility.add("null");
				}
				
				l_Responsibility.add(v_responsibility);			
			}

			for( int i = 0; i < a_ReportingLevel.length; ++i)
			{
			   Vector	v_reportingLevel	=	new Vector();
			   v_reportingLevel.add(a_ReportingLevel[i]);
			  
			   for(int i1=1;i1<50;i1++)
				{
					v_reportingLevel.add("null");
				}
				
				l_ReportingLevel.add(v_reportingLevel);			
			}
				
			/*
			System.out.println("======================================================");
			System.out.println("Parameter List 1  : " + user_id);
			System.out.println("Parameter List 2  : " + l_Client_List);
			System.out.println("Parameter List 3  : " + lastName);
			System.out.println("Parameter List 4  : " + firstName);
			System.out.println("Parameter List 5  : " + phoneNo);
			System.out.println("Parameter List 6  : " + faxNo);
			System.out.println("Parameter List 7  : " + email);
			System.out.println("Parameter List 8  : " + defaultClient);
			System.out.println("Parameter List 9  : " + activeFlag);
			System.out.println("Parameter List 10 : " + l_Responsibility);
			System.out.println("Parameter List 11 : " + l_ReportingLevel);
			System.out.println("======================================================");
			*/
			

			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMUSERIDMAINT.WG_SAVE",14,false);
			sp.setString(user_id);							//1  USER_ID
			sp.setArray(l_Client_List,strDiscriptorParam);	//2	 CLIENT ARRAY
			sp.setString(lastName);							//3 Last Name
			sp.setString(firstName);						//4 First Name
			sp.setString(phoneNo);							//5 Phone No.
			sp.setString(faxNo);							//6 Fax No.
			sp.setString(email);							//7 Email
			sp.setString(defaultClient);					//8 Default Client
			sp.setString(activeFlag);						//9 Active Flag
			sp.setArray(l_Responsibility,strDiscriptorParam);//10 Responsibility 
			sp.setArray(l_ReportingLevel,strDiscriptorParam);//11 Reporting Level
			sp.setOutString();								 //12 Password
			sp.setOutInt();									 //13 error code
			sp.setOutString();								 //14 error msg		
			sp.execute();		
			
			
			strPass		=	"Your Password : " + sp.getOutString(12);
			errorCode	=	sp.getOutInt(13);
			errorMsg	=	sp.getOutString(14);
			
			sp.closeStmt();

			if(errorCode == 0)
			{
				strURL = "action_custom_user_maintenance_request.jsp";				
			}
			else
			{
				if(errorMsg.equals("") || errorMsg == null)
					errorMsg = " Contact Your System Administrator";

				output.println("<div class=\"screen-description\">User ID Setup and Maintenance</div>"); 
				output.println("<div class=\"known-exception-text\">"
						 + "Error : "+errorMsg
						 + "</div>");
				output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
			}			
		
		}
		else if(strAction.equals("RESET"))
		{
			if(curPage.parameterExists( "USER_ID"))
				user_id = curPage.getParameterString("USER_ID");

			if(curPage.parameterExists("DEFAULTCLIENT"))
				defaultClient = curPage.getParameterString("DEFAULTCLIENT");


			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMUSERIDMAINT.reset_password_lov",5,false);
			sp.setString(user_id);							//1  USER_ID			
			sp.setString(defaultClient);					//2 Default Client
			sp.setOutString();								//3 Password
			sp.setOutInt();									//4 error code
			sp.setOutString();								//5 error msg		
			sp.execute();		
			
			
			strPass		=	"Your Password is being reset to : " + sp.getOutString(3);
			errorCode	=	sp.getOutInt(4);
			errorMsg	=	sp.getOutString(5);			
			
			sp.closeStmt();

			if(errorCode == 0)
			{
				strURL		=	"action_custom_user_maintenance_request.jsp";	
				strMode		=	"NEW";
			}
			else
			{
				if(errorMsg.equals("") || errorMsg == null)
					errorMsg = " Contact Your System Administrator";

				output.println("<div class=\"screen-description\">User ID Setup and Maintenance</div>"); 
				output.println("<div class=\"known-exception-text\">"
						 + "Error : "+errorMsg
						 + "</div>");
				output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
			}
			
			
		}

		if(!strURL.equals(""))
			{
				output.println("<form name=\"f1\" action=\""+strURL+"\"");
				output.println("</form>");
				output.println("<script>"); 
				
				if(strMode.equals("NEW"))
				{
					output.println("alert('"+strPass+"');"); 
				}
					output.println("document.f1.submit();"); 
					output.println("</script>"); 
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
		output.println("<div class=\"screen-description\">User ID Setup and Maintenance</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
		
	} 
	catch(Exception e) 
	{ 
		output.println("<div class=\"screen-description\">User ID Setup and Maintenance</div>");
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
 