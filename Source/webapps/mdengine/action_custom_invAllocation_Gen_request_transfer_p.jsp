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
		
		custPage						=		new mde_custom_page (curPage, output);

		ArrayList	a_list				=		new ArrayList();
		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};
						
		String	strURL					=	""; 
		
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
		int	i_NumberOfRows			=	0;
		
		String errorType	=	"";
		String errorKey		=	"";
		String errorMsg		=	"";
		
		l_client				=	curPage.getParameter(( "CLIENT_LOV"));
		l_DC					=	curPage.getParameter( "DC");
		l_JobNo					=	curPage.getParameter( "JOBNUMBER");
		l_StockNo				=	curPage.getParameter( "STOCK_NUMBER_LOV");
		
		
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
		i_NumberOfRows			=	Integer.parseInt(curPage.getParameter( "NUMBEROFROWS"));
		
		for(int i=0;i<i_NumberOfRows;i++)
		{
			if(!((String)curPage.getParameterString("BP_CAT_VALUE_"+i)).equals("") || !((String)curPage.getParameterString("BP_CAT_"+i)).equals("-null-") )
			{
				Vector	v_list	=	new Vector();
				
				v_list.add(l_InvallocationId);										//lvc_from_Inv_alloc_id
				v_list.add(curPage.getParameter("INVALLOCATIONID_"+i));				//lvc_to_Inv_alloc_id
				v_list.add((curPage.getParameter("BP_CAT_VALUE_"+i)).trim());		//lvc_exception_value
				v_list.add(curPage.getParameter("TRANSFERALLOCATEDQTY_"+i));		//lvc_qty_transfer
				v_list.add(l_InvId);												//lvc_inventory_id
				v_list.add(curPage.getParameter("BP_CAT_"+i));						//lvc_exception_name
				v_list.add(curPage.getParameter("VALID_FLAG_"+i));					//lvc_valid_flag
								
				for(int k = 7; k < 50; k++)
				{
					v_list.add("null");
				}
				System.out.println(v_list);
				a_list.add(v_list);				
			}
		}
		
		if(a_list.size() > 0)
		{
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRM_INVENTORY_ALLOCATION.inv_alloc_transfer" ,5,false);
			sp.setString(l_client);						//1								
			sp.setArray(a_list,strDiscriptorParam); 	//2
			sp.setOutString();							//3  Error Type	
			sp.setOutString();							//4  Error Key	
			sp.setOutString();							//5  Error Arguments 	
			sp.execute();
			
			errorType	=	sp.getOutString(3);
			errorKey	=	sp.getOutString(4);
			errorMsg	=	sp.getOutString(5);
			sp.closeStmt();
			
			if(errorType.equals("S")) 
			{
				strURL = "action_custom_invAllocation_Gen_request.jsp"; 
			}
			else
			{
				strURL = "";				
			}
				
		}
		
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
		output.println("<div class=\"screen-description\">Inventory Allocation Transfer</div>");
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
		
	} finally {
	    if(sp != null) {
	        sp.closeStmt();
		}
	   if(custPage != null) {
	        custPage.close();
		}		
	}
%>
 