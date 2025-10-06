<%@ page import="com.wds.html.*
,com.wds.utils.*,
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,org.apache.log4j.Logger
" %> 

<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	wds_oracle_sp sp = null;
	mde_custom_page custPage = null;
	wds_xml_vect_page curPage = null;	

	

	try 
	{
		wds_xml_page    l_page = new wds_xml_parm_page (session, request, output, "Show Data");
	    l_page.isDebug();
	    if( l_page.isDebug()) l_page.dump( output);
	    
		curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		
				
		String l_SQLMsg   = "";
		//Create oracle stored procedure object
		
		sp = new wds_oracle_sp(custPage.get_base_connection(), "frmMFInvReplenish.WG_SUBMIT",13,true);
		sp.setOutString(); //1 		
 		sp.setString(curPage.session().getValue("CLIENT" ));	//2
		sp.setString(curPage.getParameterString("ITEMNUMBER")); //3	
		sp.setString(curPage.getParameterString("ITEMDESC")); //4	item desc
		sp.setString(curPage.getParameterString("UNITCOST")); //5
		sp.setString(curPage.getParameterString("COMMENT")); //6
		sp.setString(curPage.getParameterString("UNITMEASURE")); //7
		sp.setString(curPage.getParameterString("UNITMEASUREQTY")); //8
		sp.setString(curPage.getParameterString("SHIPPINGVENDOR")); //9
		sp.setString(curPage.getParameterString("MATERIALARRIVALDATE")); //10
		sp.setString(curPage.getParameterString("QUANTITY")); //11
		sp.setString(curPage.getParameterString("UPLOADIMAGE")); //12
		sp.setOutInt(); //13 error code
		sp.setOutString(); //14 error msg
		sp.execute();

		int errorCode = sp.getOutInt(13);
		String errorMsg = sp.getOutString(14);
		if(errorCode != 0)
		{
			session.setAttribute("WG_ITEMNUMBER",curPage.getParameterString("ITEMNUMBER")); //3
			session.setAttribute("WG_ITEMDESC",curPage.getParameterString("ITEMDESC")); //4
			session.setAttribute("WG_UNITCOST",curPage.getParameterString("UNITCOST")); //5
			session.setAttribute("WG_COMMENT",curPage.getParameterString("COMMENT")); //6
			session.setAttribute("WG_UNITMEASURE",curPage.getParameterString("UNITMEASURE")); //7
			session.setAttribute("WG_UNITMEASUREQTY",curPage.getParameterString("UNITMEASUREQTY")); //8
			session.setAttribute("WG_SHIPPINGVENDOR",curPage.getParameterString("SHIPPINGVENDOR")); //9
			session.setAttribute("WG_MATERIALARRIVALDATE",curPage.getParameterString("MATERIALARRIVALDATE")); //10
			session.setAttribute("WG_QUANTITY",curPage.getParameterString("QUANTITY")); //11
			session.setAttribute("WG_UPLOADIMAGE",curPage.getParameterString("UPLOADIMAGE")); //12
		}
		else
		{
			session.removeAttribute("WG_ITEMNUMBER"); //3
			session.removeAttribute("WG_ITEMDESC"); //4
			session.removeAttribute("WG_UNITCOST"); //5
			session.removeAttribute("WG_COMMENT"); //6
			session.removeAttribute("WG_UNITMEASURE"); //7
			session.removeAttribute("WG_UNITMEASUREQTY"); //8
			session.removeAttribute("WG_SHIPPINGVENDOR"); //9
			session.removeAttribute("WG_MATERIALARRIVALDATE"); //10
			session.removeAttribute("WG_QUANTITY"); //11
			session.removeAttribute("WG_UPLOADIMAGE"); //12
		}
		
		if(curPage.getParameterString("UPLOADIMAGE").equals("Y")) 
		{		
			response.sendRedirect(sp.getOutString(1));
 		} 
 		else 
 		{	 
			// print header
		    output.println("<div class=\"screen-description\">Item Replenishment Notification </div>"); 		
	 		output.println("<div class=\"known-exception-text\">"
                 + (errorMsg == null ? "Contact Your System Administrator1" : errorMsg)
                 + "</div>");
            output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"javascript:window.location.href='action_custom_item_replenishment_request.jsp?source=back'\">");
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
	        output.println("<h4>Cause1: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
		output.println("<div class=\"screen-description\">Item Replenishment Notification </div>");
 		//output.println(errorMsg);
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
	} 
	catch(Exception e) 
	{ 
		session.setAttribute("WG_ITEMNUMBER",curPage.getParameterString("ITEMNUMBER")); //3
		session.setAttribute("WG_ITEMDESC",curPage.getParameterString("ITEMDESC")); //4
		session.setAttribute("WG_UNITCOST",curPage.getParameterString("UNITCOST")); //5
		session.setAttribute("WG_COMMENT",curPage.getParameterString("COMMENT")); //6
		session.setAttribute("WG_UNITMEASURE",curPage.getParameterString("UNITMEASURE")); //7
		session.setAttribute("WG_UNITMEASUREQTY",curPage.getParameterString("UNITMEASUREQTY")); //8
		session.setAttribute("WG_SHIPPINGVENDOR",curPage.getParameterString("SHIPPINGVENDOR")); //9
		session.setAttribute("WG_MATERIALARRIVALDATE",curPage.getParameterString("MATERIALARRIVALDATE")); //10
		session.setAttribute("WG_QUANTITY",curPage.getParameterString("QUANTITY")); //11
		session.setAttribute("WG_UPLOADIMAGE",curPage.getParameterString("UPLOADIMAGE")); //12
		output.println("<div class=\"screen-description\">Item Replenishment Notification </div>");
 		//output.println(errorMsg);
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_item_replenishment_request.jsp?source=back'\">");
		e.printStackTrace();
	    output.println("<h2>System Error</h2>");
	    output.println("<div class=\"known-exception-text\">"
                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                 + "</div>");
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h4>Cause2: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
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