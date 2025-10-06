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
		sp = new wds_oracle_sp(custPage.get_base_connection(), "frmMFStockDetail.WG_SUBMIT",30,true);
		sp.setOutString(); //1 		
 		sp.setString(curPage.session().getValue("CLIENT" ));	//2
		sp.setString(curPage.getParameterString("INVENTORYOWNERGROUP")); //3
		sp.setString(curPage.getParameterString("ITEMNUMBER")); //4	
		sp.setString(""); //5	item desc
		sp.setString(curPage.getParameterString("UNITCOST")); //6
		sp.setString(curPage.getParameterString("LEADTIMES")); //7
		sp.setString(curPage.getParameterString("COMMENT")); //8
		sp.setString(curPage.getParameterString("UNITMEASURE")); //9
		sp.setString(curPage.getParameterString("ITEMDESC")); //10
		sp.setString(curPage.getParameterString("COSTCENTER")); //11
		sp.setString(curPage.getParameterString("UNITMEASUREQTY")); //12
		sp.setString(curPage.getParameterString("MAXORDERQTY")); //13
		sp.setString(curPage.getParameterString("SHIPPINGVENDOR")); //14
		sp.setString(curPage.getParameterString("MATERIALARRIVALDATE")); //15
		sp.setString(curPage.getParameterString("QUANTITY")); //16
		sp.setString(curPage.getParameterString("WILLREORDER")); //17
		sp.setString(curPage.getParameterString("BEFORE_PUSH")); //18
		sp.setString(curPage.getParameterString("ITEMDISTRIBUTION")); //19
		sp.setString(curPage.getParameterString("AFTER_PUSH")); //20
		sp.setString(curPage.getParameterString("PROMOTIONCODE")); //21
		sp.setString(curPage.getParameterString("LEADDESC")); //22
		sp.setString(curPage.getParameterString("UPLOADIMAGE")); //23
		sp.setString(curPage.getParameterString("BRAND")); //24
		sp.setString(curPage.getParameterString("MATERIALTYPE")); //25
		sp.setString(curPage.getParameterString("REORDERQTYREACHES")); //26
		sp.setString(curPage.getParameterString("EMAILID")); //27
		
		sp.setString(curPage.getParameter("DEPARTMENT")); //28
		sp.setString(curPage.getParameterString("DEPARTMENT")); //29
		
		sp.setOutInt(); //30 error code
		sp.setOutString(); //31 error msg
		sp.execute();
		
 		
		int errorCode = sp.getOutInt(30);
		String errorMsg = sp.getOutString(31);
		if(errorCode != 0)
		{
			session.setAttribute("WG_ITEMNUMBER",curPage.getParameterString("ITEMNUMBER"));
			session.setAttribute("WG_INVENTORYOWNERGROUP",curPage.getParameterString("INVENTORYOWNERGROUP")); //3
			session.setAttribute("WG_UNITCOST",curPage.getParameterString("UNITCOST")); //6
			session.setAttribute("WG_LEADTIMES",curPage.getParameterString("LEADTIMES")); //7
			session.setAttribute("WG_COMMENT",curPage.getParameterString("COMMENT")); //8
			session.setAttribute("WG_UNITMEASURE",curPage.getParameterString("UNITMEASURE")); //9
			session.setAttribute("WG_ITEMDESC",curPage.getParameterString("ITEMDESC")); //10
			session.setAttribute("WG_COSTCENTER",curPage.getParameterString("COSTCENTER")); //11
			session.setAttribute("WG_UNITMEASUREQTY",curPage.getParameterString("UNITMEASUREQTY")); //12
			session.setAttribute("WG_MAXORDERQTY",curPage.getParameterString("MAXORDERQTY")); //13
			session.setAttribute("WG_SHIPPINGVENDOR",curPage.getParameterString("SHIPPINGVENDOR")); //14
			session.setAttribute("WG_MATERIALARRIVALDATE",curPage.getParameterString("MATERIALARRIVALDATE")); //15
			session.setAttribute("WG_QUANTITY",curPage.getParameterString("QUANTITY")); //16
			session.setAttribute("WG_WILLREORDER",curPage.getParameterString("WILLREORDER")); //17
			session.setAttribute("WG_BEFORE_PUSH",curPage.getParameterString("BEFORE_PUSH")); //18
			session.setAttribute("WG_ITEMDISTRIBUTION",curPage.getParameterString("ITEMDISTRIBUTION")); //19
			session.setAttribute("WG_AFTER_PUSH",curPage.getParameterString("AFTER_PUSH")); //20
			session.setAttribute("WG_PROMOTIONCODE",curPage.getParameterString("PROMOTIONCODE")); //21
			session.setAttribute("WG_LEADDESC",curPage.getParameterString("LEADDESC")); //22
			session.setAttribute("WG_UPLOADIMAGE",curPage.getParameterString("UPLOADIMAGE")); //23
			session.setAttribute("WG_BRAND",curPage.getParameterString("BRAND")); //24
			session.setAttribute("WG_MATERIALTYPE",curPage.getParameterString("MATERIALTYPE")); //25
			session.setAttribute("WG_REORDERQTYREACHES",curPage.getParameterString("REORDERQTYREACHES")); //26
			session.setAttribute("WG_EMAILID",curPage.getParameterString("EMAILID")); //27
			session.setAttribute("WG_DEPARTMENT",curPage.getParameterString("DEPARTMENT")); 
		}
		else
		{
			session.removeAttribute("WG_ITEMNUMBER");
			session.removeAttribute("WG_INVENTORYOWNERGROUP"); //3
			session.removeAttribute("WG_UNITCOST"); //6
			session.removeAttribute("WG_LEADTIMES"); //7
			session.removeAttribute("WG_COMMENT"); //8
			session.removeAttribute("WG_UNITMEASURE"); //9
			session.removeAttribute("WG_ITEMDESC"); //10
			session.removeAttribute("WG_COSTCENTER"); //11
			session.removeAttribute("WG_UNITMEASUREQTY"); //12
			session.removeAttribute("WG_MAXORDERQTY"); //13
			session.removeAttribute("WG_SHIPPINGVENDOR"); //14
			session.removeAttribute("WG_MATERIALARRIVALDATE"); //15
			session.removeAttribute("WG_QUANTITY"); //16
			session.removeAttribute("WG_WILLREORDER"); //17
			session.removeAttribute("WG_BEFORE_PUSH"); //18
			session.removeAttribute("WG_ITEMDISTRIBUTION"); //19
			session.removeAttribute("WG_AFTER_PUSH"); //20
			session.removeAttribute("WG_PROMOTIONCODE"); //21
			session.removeAttribute("WG_LEADDESC"); //22
			session.removeAttribute("WG_UPLOADIMAGE"); //23
			session.removeAttribute("WG_BRAND"); //24
			session.removeAttribute("WG_MATERIALTYPE"); //25
			session.removeAttribute("WG_REORDERQTYREACHES"); //26
			session.removeAttribute("WG_EMAILID"); //27
			session.removeAttribute("WG_DEPARTMENT");
		}
		
		if(curPage.getParameterString("UPLOADIMAGE").equals("Y")) 
		{
			response.sendRedirect(sp.getOutString(1));
 		} 
 		else 
 		{	 
			// print header
		    output.println("<div class=\"screen-description\">Incoming Item Notification</div>"); 		
	 		output.println("<div class=\"known-exception-text\">"
                 + (errorMsg == null ? "Contact Your System Administrator" : errorMsg)
                 + "</div>");
            output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"javascript:window.location.href='action_custom_item_notification_request.jsp?source=back'\">");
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
		output.println("<div class=\"screen-description\">Incoming Item Notification</div>");
 		//output.println(errorMsg);
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
	} 
	catch(Exception e) 
	{ 
		session.setAttribute("WG_ITEMNUMBER",curPage.getParameterString("ITEMNUMBER"));
		session.setAttribute("WG_INVENTORYOWNERGROUP",curPage.getParameterString("INVENTORYOWNERGROUP")); //3
		session.setAttribute("WG_UNITCOST",curPage.getParameterString("UNITCOST")); //6
		session.setAttribute("WG_LEADTIMES",curPage.getParameterString("LEADTIMES")); //7
		session.setAttribute("WG_COMMENT",curPage.getParameterString("COMMENT")); //8
		session.setAttribute("WG_UNITMEASURE",curPage.getParameterString("UNITMEASURE")); //9
		session.setAttribute("WG_ITEMDESC",curPage.getParameterString("ITEMDESC")); //10
		session.setAttribute("WG_COSTCENTER",curPage.getParameterString("COSTCENTER")); //11
		session.setAttribute("WG_UNITMEASUREQTY",curPage.getParameterString("UNITMEASUREQTY")); //12
		session.setAttribute("WG_MAXORDERQTY",curPage.getParameterString("MAXORDERQTY")); //13
		session.setAttribute("WG_SHIPPINGVENDOR",curPage.getParameterString("SHIPPINGVENDOR")); //14
		session.setAttribute("WG_MATERIALARRIVALDATE",curPage.getParameterString("MATERIALARRIVALDATE")); //15
		session.setAttribute("WG_QUANTITY",curPage.getParameterString("QUANTITY")); //16
		session.setAttribute("WG_WILLREORDER",curPage.getParameterString("WILLREORDER")); //17
		session.setAttribute("WG_BEFORE_PUSH",curPage.getParameterString("BEFORE_PUSH")); //18
		session.setAttribute("WG_ITEMDISTRIBUTION",curPage.getParameterString("ITEMDISTRIBUTION")); //19
		session.setAttribute("WG_AFTER_PUSH",curPage.getParameterString("AFTER_PUSH")); //20
		session.setAttribute("WG_PROMOTIONCODE",curPage.getParameterString("PROMOTIONCODE")); //21
		session.setAttribute("WG_LEADDESC",curPage.getParameterString("LEADDESC")); //22
		session.setAttribute("WG_UPLOADIMAGE",curPage.getParameterString("UPLOADIMAGE")); //23
		session.setAttribute("WG_BRAND",curPage.getParameterString("BRAND")); //24
		session.setAttribute("WG_MATERIALTYPE",curPage.getParameterString("MATERIALTYPE")); //25
		session.setAttribute("WG_REORDERQTYREACHES",curPage.getParameterString("REORDERQTYREACHES")); //26
		session.setAttribute("WG_EMAILID",curPage.getParameterString("EMAILID")); //27
		session.setAttribute("WG_DEPARTMENT",curPage.getParameterString("DEPARTMENT")); //27

		output.println("<div class=\"screen-description\">Incoming Item Notification</div>");
 		//output.println(errorMsg);
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_item_notification_request.jsp?source=back'\">");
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
 