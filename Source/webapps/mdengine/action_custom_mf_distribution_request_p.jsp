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
	
		//Create oracle stored procedure object
		sp = new wds_oracle_sp(custPage.get_base_connection()
    	                         , "FRMMFInvDistributeSpc.Wg_Submit"
    	                         , 19);
 
		Vector itemNumbers = new Vector();
		Vector dispositionMats = new Vector();
		Vector busSegs = new Vector();
		Vector profileTypes = new Vector();
		Vector profileQtys = new Vector();
		Vector fixedQtys = new Vector();
		Vector busPartners = new Vector();
		
		//Store item info in arrays
		for(int i = 0; i < 20; i++) {
			String itemNumber = curPage.getParameterString("ITEMNUMBER_" + i);
			//output.println("Item Number "+itemNumber);
			if(itemNumber != null && itemNumber.trim().length() > 0) {
				itemNumbers.add(itemNumber);
				dispositionMats.add(curPage.getParameterString("DISPOSITION_" + i));
				busSegs.add(curPage.getParameterString("BUSSEGMENT_" + i));
				profileQtys.add(curPage.getParameterString("USEQTY_" + i));
				//output.println("Use Qty"+curPage.getParameterString("USEQTY_" + i));
				fixedQtys.add(curPage.getParameterString("FIXEDQTY_" + i));
				//output.println("Fixed Qty"+curPage.getParameterString("FIXEDQTY_" + i));
				profileTypes.add(curPage.getParameterString("PROFILETYPE_" + i));
			}
		}

		//Store bp
		for(int i = 0; i < 100; i++)
		{ 
			String busPartner = curPage.getParameterString("BUSINESSPARTNER_" + i);
			if(busPartner != null && busPartner.trim().length() > 0) 
			{
				busPartners.add(busPartner);
			}
		}
		
  		//Parameters 
  		sp.setString(curPage.session().getValue("CLIENT" ));	//1	
  		sp.setString(curPage.getParameterString("CONTACTNAME")); //2
  		sp.setString(curPage.getParameterString("CONTACTPHONE")); //3
  		sp.setString(curPage.getParameterString("CONTACTEMAIL")); //4
  		sp.setString(curPage.getParameterString("OWNERGROUP")); //5
  		sp.setString(curPage.getParameterString("COSTCENTER")); //6		
  		sp.setString(curPage.getParameterString("PROGRAMNAME")); //7
  		sp.setString(curPage.getParameterString("DISTRIBUTIONDATE"));	 //8			
		sp.setArray(itemNumbers); 		//9
		sp.setArray(dispositionMats);	//10
		sp.setArray(busSegs);		//11
		sp.setArray(profileTypes);	//12 
		sp.setArray(profileQtys);	  //13
		sp.setArray(fixedQtys); //14
		sp.setArray(busPartners);  //15
		String lstrExcludeBP = curPage.getParameterString("EXCLUDELIST");
		lstrExcludeBP = lstrExcludeBP.replaceAll("\n",",");
		lstrExcludeBP = lstrExcludeBP.replaceAll("\t",",");
		sp.setString(lstrExcludeBP); //16		
  		sp.setString(curPage.getParameterString("INSTRUCTION")); //17
		sp.setOutString();			//18
		sp.setOutString();			//19
 	
 		sp.execute();
 		
		String errorCode = sp.getOutString(18);
	 	String errorMsg = sp.getOutString(19);
	 	//output.println("Error Code"+errorCode);
	 	//output.println("Error Msg"+errorMsg);
		if(errorCode != null && !errorCode.equals("0")) 
		{
			curPage.process_error(output, new Integer(errorCode).intValue(), errorMsg);
 		} 
 		else 
 		{	 	
		 	// print header
		    output.println("<div class=\"screen-description\">Distribution Request</div>");
	 		output.println(errorMsg);
	 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick=\"window.location.href='action_custom_mf_distribution_request.jsp'\">");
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
	    output.add_skin();
	} 
	catch(Exception e) 
	{ 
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
