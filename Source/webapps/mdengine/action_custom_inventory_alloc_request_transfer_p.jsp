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
	wds_oracle_sp sp1 = null;
	mde_custom_page custPage = null;
	
	
	
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		
		custPage						=		new mde_custom_page (curPage, output);

		
		String	errorMsg					=	"";
		String	strURL					=	""; 
		String	user_id					=	"";
		String	l_client				=	"";
		String	l_DC					=	""; 
		String	l_JobNo					=	""; 
		String	l_StockNo				=	"";
		String	strSearch_flag			=	"";

		String	l_InvId					=	"";
		String	l_InvallocationId		=	"";
		String	l_AllocationType		=	"";
		String	l_AllocationTypeName	=	"";
		String	l_AllocationValue		=	"";
		String	l_AllocationValueName	=	"";
		String	l_QTYNetAllocated		=	"";

		String	l_toAllocationType		=	"";
		String	l_toAllocationValueName	=	"";
		String	l_toQTYNetAllocated		=	"";
		
		user_id					=	curPage.session().getValue("USER_ID");			
		l_client				=	curPage.session().getValue( "CLIENT");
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

		l_toAllocationType		=	curPage.getParameter("TOALLOCATIONTYPE");
		l_toAllocationValueName	=	curPage.getParameter("TOALLOCATIONVALUENAME");
		l_toQTYNetAllocated		=	curPage.getParameter("TOQTYNETALLOCATED");

//		System.out.println("=======================================");
//		System.out.println("user_id : "+			user_id	);		
//		System.out.println("l_client : "+			l_client);				
//		System.out.println("l_DC : "+			l_DC);		
//		System.out.println("l_JobNo : "+			l_JobNo);
//		System.out.println("l_StockNo : "+			l_StockNo);		
//		System.out.println("strSearch_flag : "+		strSearch_flag);          
//		System.out.println("l_InvId : "+			l_InvId);			
//		System.out.println("l_InvallocationId : "+		l_InvallocationId);	
//		System.out.println("l_AllocationType : "+		l_AllocationType);	
//		System.out.println("l_AllocationTypeName : "+	l_AllocationTypeName);	
//		System.out.println("l_AllocationValue : "+		l_AllocationValue);	
//		System.out.println("l_AllocationValueName : "+	l_AllocationValueName);	
//		System.out.println("l_QTYNetAllocated : "+		l_QTYNetAllocated);	
//		System.out.println("l_toAllocationType : "+		l_toAllocationType);	
//		System.out.println("l_toAllocationValueName : "+	l_toAllocationValueName);	
//		System.out.println("l_toQTYNetAllocated : "+		l_toQTYNetAllocated);	
//		System.out.println("=======================================");
		


		/*sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMVIS_INV_ALLOC.inv_alloc_transfer",5);
		sp1.setInt(Integer.parseInt(l_InvallocationId));							//1   						
		sp1.setInt(Integer.parseInt(l_toAllocationValueName));	//2		
		sp1.setString(l_toQTYNetAllocated);								//3
		sp1.setString(l_toAllocationType);								//4 error code
		sp1.setInt(Integer.parseInt(l_toQTYNetAllocated));	//5 error msg
		sp1.execute(); */
		
		
		sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMVIS_INV_ALLOC.inv_alloc_transfer",7);
		sp1.setInt(Integer.parseInt(l_InvallocationId));							//1   						
		sp1.setInt(Integer.parseInt(l_toAllocationValueName));						//2		
		sp1.setString(l_toQTYNetAllocated);											//3
		sp1.setString(l_toAllocationType);											//4 
		sp1.setInt(Integer.parseInt(l_toQTYNetAllocated));							//5 
		sp1.setOutInt();															//6	error code
		sp1.setOutString();															//7	error msg	
		sp1.execute();
		
		int 	errorCode	= 	sp1.getOutInt(6);
				errorMsg	= 	sp1.getOutString(7);
		
		/*System.out.println("=======================================");
		System.out.println(errorCode + "=======================================" + errorMsg);
		System.out.println("=======================================");*/
		
		if(errorCode > 0 || errorCode < 0) 
		{				
			throw new Exception(errorMsg);
		} 
		else 
		{
			strURL = "action_custom_inventory_alloc_request.jsp";					
		}
		
		sp1.closeStmt();

		
		if(!strURL.equals(""))
		{
			//strURL = strURL+"?CLIENT_ID="+strClient+"&SSM_NOM_ID="+strSSM_NOM_ID+"&MODULEID="+strModuleId;
	%>
			<jsp:forward page="<%=strURL%>"/>
	<%
		}
		else
		{
			if(errorMsg.equals("") || errorMsg == null)
				errorMsg = " Contact Your System Administrator";

			output.println("<div class=\"screen-description\">Inventory Allocation Transfer</div>"); 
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
		output.println("<div class=\"screen-description\">Inventory Allocation Transfer</div>");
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
	    if(sp1 != null) {
	        sp1.closeStmt();
		}
	   if(custPage != null) {
	        custPage.close();
		}		
	}
%>
 