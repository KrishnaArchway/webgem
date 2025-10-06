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
	mde_custom_page custPage = null;
		
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		
		custPage					=		new mde_custom_page (curPage, output);
		String	strClient			=		"";
		String	strMode				=		"";
		String	strSKUNo			=		"";		
		String	strSKUDesc			=		"";		
		String	strNewSkuNo			=		"";		

		String	strURL				=		"";
		String	errorMsg			=		"";
		String	l_SQLMsg			=		"";

		int		strSSM_Nom_Id;		

		strClient			=		curPage.getParameter("CLIENT");
		strMode				=		curPage.getParameter("MODE");

		strSKUNo			=		curPage.getParameter("OP_RAND_2");	
		strSKUDesc			=		curPage.getParameter("OP_RAND_3");	
		strNewSkuNo			=		curPage.getParameter("OP_RAND_4");	

		/*System.out.println("*********************************");
		System.out.println("Client		: "+strClient);
		System.out.println("Mode		: "+strMode);

		System.out.println("StkNo		: "+strSKUNo);
		System.out.println("StkSkuDesc  : "+strSKUDesc);
		System.out.println("StkNewSkuNo : "+strNewSkuNo);
		System.out.println("*********************************");
*/
		
		sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_CLONE.load_Clone",6,false);
		sp.setString(strClient);		//1   	
		sp.setString(strSKUNo);			//2
		sp.setString(strNewSkuNo);			//3
		sp.setOutInt();					//4
		sp.setOutInt();					//5 error code
		sp.setOutString();				//6 error msg
		sp.execute();		
		
		strSSM_Nom_Id	=	sp.getOutInt(4);
		//System.out.println("strSSM_Nom_Id============================ >> : " +strSSM_Nom_Id );
		int errorCode	=	sp.getOutInt(5);
		errorMsg		=	sp.getOutString(6);
		
		if(errorCode == 0)
		{
			strURL="action_custom_ssm_item_setup_request.jsp?MODE="+strMode+"&SSM_NOM_ID="+strSSM_Nom_Id+"&STOCK_NUMBER="+strNewSkuNo;
		}
		sp.closeStmt();
		
		if(!strURL.equals(""))
		{
	%>
			<jsp:forward page="<%=strURL%>"/>
	<%
		}
		else
		{
			if(errorMsg.equals("") || errorMsg == null)
				errorMsg = " Contact Your System Administrator";

			output.println("<div class=\"screen-description\">Clone Existing SKU</div>"); 
			output.println("<div class=\"known-exception-text\"> "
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
		output.println("<div class=\"screen-description\">SKU Setup and Maintenance</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
		
	} 
	catch(Exception e) 
	{ 
	
		output.println("<div class=\"screen-description\">SKU Setup and Maintenance</div>");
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
 