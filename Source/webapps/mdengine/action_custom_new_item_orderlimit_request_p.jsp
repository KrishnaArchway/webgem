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
	mde_custom_page	custPage			=		null;
	
	try 
	{
		wds_xml_vect_page curPage		=		new wds_xml_vect_page (session, request, output, "Show Data");
		custPage						=		new mde_custom_page (curPage, output);	
		

		ArrayList	a_list				=		new ArrayList();
		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};
		
		String		strMode				=		curPage.getParameterString("MODE"); 
		String		strAsnNomId			=		curPage.getParameterString("ASN_NOM_ID"); 
		String		strClient			=		curPage.getParameterString( "CLIENT");
		String		strSku				=		curPage.getParameterString("OPERAND_1");
		String		strSkuDesc			=		curPage.getParameterString("OPERAND_2");
		String		strStatus			=		curPage.getParameterString("STATUS");
		
		int			num_rows			=		Integer.parseInt(curPage.getParameterString("NOOFROWS"));
		
		for(int i = 0; i < num_rows; i++) 
		{

			if(((String)curPage.getParameterString("PERORDERLIMIT_"+i)).length() > 0 ||		    
			   ((String)curPage.getParameterString("MONTHLYLIMIT_"+i)).length() > 0
			  )

			//if((!((String)curPage.getParameterString("BUSINESSPARTNER_"+i)).equals("") || ((String)curPage.getParameterString("BUSINESSPARTNER_"+i)) != null ) && ((String)curPage.getParameterString("BUSINESSPARTNER_"+i)).length() > 0)
			{
				Vector	v_list	=	new Vector();
				String strOrderLimitId	=	(String)curPage.getParameterString("ORDERLIMITID_"+i);

				if(strOrderLimitId.equals(""))
					strOrderLimitId = "null";

				v_list.add(strOrderLimitId);		//Oder Limit Id#
				v_list.add(curPage.getParameterString("BUSINESSPARTNER_"+i));	//business partener#
				
				String strBusinesscategory = curPage.getParameterString("BUSINESSCATEGORY_"+i);
				if(strBusinesscategory.equals("-null-"))
					strBusinesscategory = "";
				
				v_list.add(strBusinesscategory);	//business partener category
				v_list.add(curPage.getParameterString("PERORDERLIMIT_"+i));		//pre order limit
				System.out.println("curPage.getParameterString() == " + curPage.getParameterString("MONTHLYLIMIT_"+i));
				v_list.add(curPage.getParameterString("MONTHLYLIMIT_"+i));		//monthly order limit
				for(int k = 5; k < 50; k++)
				{
					v_list.add("null");
				}
				
				a_list.add(v_list);
			}

		}  
		
		if(a_list.size() > 0)
		{
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.ORDER_LIMITS" ,4,false);
			sp.setString(strAsnNomId);					//1								
			sp.setArray(a_list,strDiscriptorParam); 	//2
		//	sp.setString(strMode);						//3		
			sp.setOutString();							//4
			sp.setOutString();							//5 	
			sp.execute();
			
			String errorCode = sp.getOutString(3);
			String errorMsg = sp.getOutString(4);

			if(errorCode != null && !errorCode.equals("0")) 
			{
				output.println("<div class=\"screen-description\">New SKU Order Limit Setup</div>"); 		
				output.println("<div class=\"known-exception-text\"> "+errorMsg+" </div>");
				output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"javascript:history.go( -1);\">");
			} 
			else 
			{	
				session.setAttribute("CLIENT",strClient);
				session.setAttribute("ASN_NOM_ID",strAsnNomId);
				session.setAttribute("SKUNO",strSku);
				session.setAttribute("SKUDESC",strSkuDesc);		
				session.setAttribute("STATUS",strStatus);		

				session.removeAttribute("OLMODE");
				session.setAttribute("OLMODE","EDIT");
			
%>
			<jsp:forward page="action_custom_new_item_orderlimit_request.jsp"/>
<%
			}
		}
		else
		{
			output.println("<div class=\"screen-description\">New SKU Order Limit Setup</div>"); 		
	 		output.println("<div class=\"known-exception-text\"> At least one record should be entered </div>");
            output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"javascript:history.go( -1);\">");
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
	} catch(Exception e) { e.printStackTrace();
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
