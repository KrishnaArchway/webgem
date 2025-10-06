<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %> 

<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	wds_oracle_sp sp = null;
	mde_custom_page custPage = null;
	wds_xml_vect_page curPage = null;
	
	try 
	{
		curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		String l_SQLMsg   = "";

		//Create oracle stored procedure object
		sp = new wds_oracle_sp(custPage.get_base_connection(), "frmNFSStockDetail.WG_SUBMIT",30,true);
		sp.setOutString(); //1 		
 		
 		sp.setString(curPage.getParameterString("CLIENT" ));	//2
		sp.setString(curPage.getParameterString("SKUNUMBER")); //3	
		sp.setString(curPage.getParameterString("SKUDESC")); //4
		sp.setString(curPage.getParameterString("ESTORESKUDESC")); //5
		sp.setString(curPage.getParameterString("INVENTORYOWNER")); //6
		sp.setString(curPage.getParameterString("COSTCENTER")); //7
		sp.setString(curPage.getParameterString("BRAND")); //8
		sp.setString(curPage.getParameterString("DEPARTMENT")); //9
		sp.setString(curPage.getParameterString("UNITMEASURE")); //10
		sp.setString(curPage.getParameterString("UOMDESC")); //11
		sp.setString(curPage.getParameterString("MAXORDERQTY")); //12
		sp.setString(curPage.getParameterString("UNITCOST")); //13
		sp.setString(curPage.getParameterString("SHIPPINGVENDOR")); //14
		sp.setString(curPage.getParameterString("MATERIALARRIVALDATE")); //15
		sp.setString(curPage.getParameterString("WILLREORDER")); //16
		sp.setString(curPage.getParameterString("REORDERQTYREACHES")); //17
		sp.setString(curPage.getParameterString("LEADTIMES")); //18
		sp.setString(curPage.getParameterString("LEADDESC")); //19
		sp.setString(curPage.getParameterString("OVERLIMITNOTIFICATION")); //20
		sp.setString(curPage.getParameterString("RECEIVINGNOTIFICATION")); //21
		sp.setString(curPage.getParameterString("LOWWATERNOTIFICATION")); //22
		sp.setString(curPage.getParameterString("DISPLAYESTORE")); //23
		sp.setString(curPage.getParameterString("ESOTRVIEWONLY")); //24
		sp.setString(curPage.getParameterString("BACKORDERALLOWED")); //25
		sp.setString(curPage.getParameterString("PROTECTED")); //26
		sp.setString(curPage.getParameterString("UPLOADIMAGE")); //27
		sp.setString(curPage.getParameterString("COMMENT")); //28
		sp.setString(curPage.getParameterString("EMAILID")); //29
		sp.setOutInt(); //30 error code
		sp.setOutString(); //31 error msg
		sp.execute();
		
 		
		int errorCode = sp.getOutInt(30);
		String errorMsg = sp.getOutString(31);
		if(errorCode != 0)
		{
			session.setAttribute("WG_CLIENT",curPage.getParameterString("CLIENT" ));	//2
			session.setAttribute("WG_SKUNUMBER",curPage.getParameterString("SKUNUMBER")); //3	
			session.setAttribute("WG_SKUDESC",curPage.getParameterString("SKUDESC")); //4
			session.setAttribute("WG_ESTORESKUDESC",curPage.getParameterString("ESTORESKUDESC")); //5
			session.setAttribute("WG_INVENTORYOWNER",curPage.getParameterString("INVENTORYOWNER")); //6
			session.setAttribute("WG_COSTCENTER",curPage.getParameterString("COSTCENTER")); //7
			session.setAttribute("WG_BRAND",curPage.getParameterString("BRAND")); //8
			session.setAttribute("WG_DEPARTMENT",curPage.getParameterString("DEPARTMENT")); //9
			session.setAttribute("WG_UNITMEASURE",curPage.getParameterString("UNITMEASURE")); //10
			session.setAttribute("WG_UOMDESC",curPage.getParameterString("UOMDESC")); //11
			session.setAttribute("WG_MAXORDERQTY",curPage.getParameterString("MAXORDERQTY")); //12
			session.setAttribute("WG_UNITCOST",curPage.getParameterString("UNITCOST")); //13
			session.setAttribute("WG_SHIPPINGVENDOR",curPage.getParameterString("SHIPPINGVENDOR")); //14
			session.setAttribute("WG_MATERIALARRIVALDATE",curPage.getParameterString("MATERIALARRIVALDATE")); //15
			session.setAttribute("WG_WILLREORDER",curPage.getParameterString("WILLREORDER")); //16
			session.setAttribute("WG_REORDERQTYREACHES",curPage.getParameterString("REORDERQTYREACHES")); //17
			session.setAttribute("WG_LEADTIMES",curPage.getParameterString("LEADTIMES")); //18
			session.setAttribute("WG_LEADDESC",curPage.getParameterString("LEADDESC")); //19
			session.setAttribute("WG_OVERLIMITNOTIFICATION",curPage.getParameterString("OVERLIMITNOTIFICATION")); //20
			session.setAttribute("WG_RECEIVINGNOTIFICATION",curPage.getParameterString("RECEIVINGNOTIFICATION")); //21
			session.setAttribute("WG_LOWWATERNOTIFICATION",curPage.getParameterString("LOWWATERNOTIFICATION")); //22
			session.setAttribute("WG_DISPLAYESTORE",curPage.getParameterString("DISPLAYESTORE")); //23
			session.setAttribute("WG_ESOTRVIEWONLY",curPage.getParameterString("ESOTRVIEWONLY")); //24
			session.setAttribute("WG_BACKORDERALLOWED",curPage.getParameterString("BACKORDERALLOWED")); //25
			session.setAttribute("WG_PROTECTED",curPage.getParameterString("PROTECTED")); //26
			session.setAttribute("WG_UPLOADIMAGE",curPage.getParameterString("UPLOADIMAGE")); //27
			session.setAttribute("WG_COMMENT",curPage.getParameterString("COMMENT")); //28
			session.setAttribute("WG_EMAILID",curPage.getParameterString("EMAILID")); //29
		}
		else
		{
			session.removeAttribute("WG_CLIENT");				//2
			session.removeAttribute("WG_SKUNUMBER");			//3	
			session.removeAttribute("WG_SKUDESC");				//4
			session.removeAttribute("WG_ESTORESKUDESC");		//5
			session.removeAttribute("WG_INVENTORYOWNER");		//6
			session.removeAttribute("WG_COSTCENTER");			//7
			session.removeAttribute("WG_BRAND");				//8
			session.removeAttribute("WG_DEPARTMENT");			//9
			session.removeAttribute("WG_UNITMEASURE");			//10
			session.removeAttribute("WG_UOMDESC");				//11
			session.removeAttribute("WG_MAXORDERQTY");			//12
			session.removeAttribute("WG_UNITCOST");				//13		
			session.removeAttribute("WG_SHIPPINGVENDOR");		//14
			session.removeAttribute("WG_MATERIALARRIVALDATE");	//15
			session.removeAttribute("WG_WILLREORDER");			//16
			session.removeAttribute("WG_REORDERQTYREACHES");	//17
			session.removeAttribute("WG_LEADTIMES");			//18
			session.removeAttribute("WG_LEADDESC");				//19
			session.removeAttribute("WG_OVERLIMITNOTIFICATION");//20
			session.removeAttribute("WG_RECEIVINGNOTIFICATION");//21
			session.removeAttribute("WG_LOWWATERNOTIFICATION");	//22
			session.removeAttribute("WG_DISPLAYESTORE");		//23
			session.removeAttribute("WG_ESOTRVIEWONLY");		//24
			session.removeAttribute("WG_BACKORDERALLOWED");		//25
			session.removeAttribute("WG_PROTECTED");			//26
			session.removeAttribute("WG_UPLOADIMAGE");			//27
			session.removeAttribute("WG_COMMENT");				//28
			session.removeAttribute("WG_EMAILID");				//29

		}
		
		if(curPage.getParameterString("UPLOADIMAGE").equals("Y")) 
		{
			response.sendRedirect(sp.getOutString(1));
 		} 
 		else 
 		{	 
			// print header
		    output.println("<div class=\"screen-description\">ARN</div>"); 		
	 		output.println("<div class=\"known-exception-text\">"
                 + (errorMsg == null ? "Contact Your System Administrator" : errorMsg)
                 + "</div>");
            output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"javascript:window.location.href='action_custom_arn_request.jsp?self=Y&source=back'\">");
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
		output.println("<div class=\"screen-description\">ARN</div>");
 		//output.println(errorMsg);
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
	} 
	catch(Exception e) 
	{ 
		session.setAttribute("WG_CLIENT",curPage.getParameterString("CLIENT" ));	//2
		session.setAttribute("WG_SKUNUMBER",curPage.getParameterString("SKUNUMBER")); //3	
		session.setAttribute("WG_SKUDESC",curPage.getParameterString("SKUDESC")); //4
		session.setAttribute("WG_ESTORESKUDESC",curPage.getParameterString("ESTORESKUDESC")); //5
		session.setAttribute("WG_INVENTORYOWNER",curPage.getParameterString("INVENTORYOWNER")); //6
		session.setAttribute("WG_COSTCENTER",curPage.getParameterString("COSTCENTER")); //7
		session.setAttribute("WG_BRAND",curPage.getParameterString("BRAND")); //8
		session.setAttribute("WG_DEPARTMENT",curPage.getParameterString("DEPARTMENT")); //9
		session.setAttribute("WG_UNITMEASURE",curPage.getParameterString("UNITMEASURE")); //10
		session.setAttribute("WG_UOMDESC",curPage.getParameterString("UOMDESC")); //11
		session.setAttribute("WG_MAXORDERQTY",curPage.getParameterString("MAXORDERQTY")); //12
		session.setAttribute("WG_UNITCOST",curPage.getParameterString("UNITCOST")); //13
		session.setAttribute("WG_SHIPPINGVENDOR",curPage.getParameterString("SHIPPINGVENDOR")); //14
		session.setAttribute("WG_MATERIALARRIVALDATE",curPage.getParameterString("MATERIALARRIVALDATE")); //15
		session.setAttribute("WG_WILLREORDER",curPage.getParameterString("WILLREORDER")); //16
		session.setAttribute("WG_REORDERQTYREACHES",curPage.getParameterString("REORDERQTYREACHES")); //17
		session.setAttribute("WG_LEADTIMES",curPage.getParameterString("LEADTIMES")); //18
		session.setAttribute("WG_LEADDESC",curPage.getParameterString("LEADDESC")); //19
		session.setAttribute("WG_OVERLIMITNOTIFICATION",curPage.getParameterString("OVERLIMITNOTIFICATION")); //20
		session.setAttribute("WG_RECEIVINGNOTIFICATION",curPage.getParameterString("RECEIVINGNOTIFICATION")); //21
		session.setAttribute("WG_LOWWATERNOTIFICATION",curPage.getParameterString("LOWWATERNOTIFICATION")); //22
		session.setAttribute("WG_DISPLAYESTORE",curPage.getParameterString("DISPLAYESTORE")); //23
		session.setAttribute("WG_ESOTRVIEWONLY",curPage.getParameterString("ESOTRVIEWONLY")); //24
		session.setAttribute("WG_BACKORDERALLOWED",curPage.getParameterString("BACKORDERALLOWED")); //25
		session.setAttribute("WG_PROTECTED",curPage.getParameterString("PROTECTED")); //26
		session.setAttribute("WG_UPLOADIMAGE",curPage.getParameterString("UPLOADIMAGE")); //27
		session.setAttribute("WG_COMMENT",curPage.getParameterString("COMMENT")); //28
		session.setAttribute("WG_EMAILID",curPage.getParameterString("EMAILID")); //29


		output.println("<div class=\"screen-description\">ARN</div>");
 		//output.println(errorMsg);
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_arn_request.jsp?self=Y&source=back'\">");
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
		curPage = null;
	}
%>
 