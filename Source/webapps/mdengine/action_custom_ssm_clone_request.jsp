<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*	
,java.util.*
,java.text.*
,java.io.*
,org.w3c.dom.*
,org.apache.log4j.*" 
%>

<%
	mde_custom_page		l_db		=	null;
	wds_oracle_sp		l_sp1		=	null;
	wds_oracle_sp		l_sp2		=	null;	
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");

	try 
	{	
		session.removeAttribute("SKU");	
		session.removeAttribute("CLIENTNAME");	
		
		m_log = Logger.getLogger(wds_logging.class);	
		
		String pattern =  "Date in ISO8601 format: %d{ISO8601} %n";
        pattern += "Location of log event: %l %n";
        pattern += "Message: %m %n %n"; 
        
        PatternLayout layout = new PatternLayout(pattern);
        FileAppender appender = null;
        appender = new FileAppender(layout,"webgem05.app.log",false);
        m_log.addAppender(appender);
        m_log.setLevel((Level) Level.DEBUG);
        
	
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.

		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");

		output.println("function validateForm(str) {");						
		output.println(" if(str=='clonesku')");
		output.println(" {");
			output.println("document.pstmain1.action = 'action_custom_ssm_clone_request_p.jsp';");	
			output.println(" processmain1(this);");
		output.println("  }");	
		output.println("}");	

		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		

		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
		
		
		//==============================================================================

	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">Clone Existing SKU</div><br><br>");	
	    // create form
		
		wds_form l_form1 = new wds_form( output, "main1", "");
	    
		l_form1.setM_form_width("550");
//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		String user_id			= "";
		String l_client			= "";

		String strMode			= "";
		String strStkNo			= "";
		String[] lstrArrOperands = new String[3]; 
				
		
		user_id			=	curPage.session().getValue("USER_ID");			
		l_client		=	curPage.getParameterString( "CLIENT");		
		strMode			=	request.getParameter( "MODE");
		strStkNo		=	request.getParameter( "STOCK_NUMBER");
	
//*********************************************************************************************
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_CLONE.LOAD_FORM",5,false);
		l_sp2.setString(l_client);				//1    	Client
		l_sp2.setString(strStkNo);				//2    	Stock Number
		int l_iIdxCur2 = l_sp2.setOutCursor();	//3    	REF_CURSOR
		l_sp2.setOutString();					//4		ERROR_CODE
		l_sp2.setOutString();					//5		ERROR_MSG
		l_sp2.execute();

		String errorCode2	= l_sp2.getOutString(4);
		String errorMsg2	= l_sp2.getOutString(5);
			
		if(errorCode2 != null && !errorCode2.equals("0")) 
		{
			throw new Exception(errorMsg2);
		} 
		else 
		{
			wds_query l_sp1_query = l_sp2.getQuery();
			l_sp2.closeStmt();
			
			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			if(l_sp1_query.num_rows() > 0)
			{
				for( int i = 0; i < l_sp1_query.num_cols(); ++i)
				{								
						lstrArrOperands[i]	=	l_sp1_query.col( 0, i).getString();					
				}				
			}			
		} 
//*********************************************************************************************
	
		wds_element lobjElement		=	null;			
		wds_element l_e1			=	null;
	
		l_form1.add(lobjElement =  new wds_text(l_form1, true, "Client", "OP_RAND_1", lstrArrOperands[0], false, 44, 40));
		lobjElement.setNet47Compatible(false);

		l_form1.add(lobjElement =   new wds_text(l_form1, true, "Existing SKU#", "OP_RAND_2", lstrArrOperands[1], false, 44, 40));
		lobjElement.setNet47Compatible(false);

		l_form1.add(lobjElement =   new wds_text(l_form1, true, "SKU Description", "OP_RAND_3", lstrArrOperands[2], false, 44, 40));
		lobjElement.setNet47Compatible(false);

		l_form1.add( new wds_text(l_form1, false, "New SKU#", "OP_RAND_4", "", false, 44, 40));
	
		if( curPage.parameterExists( "self"))
			l_form1.load_request( request);
		
		l_form1.add( new wds_hidden(l_form1, "MODE", strMode));
		l_form1.add( new wds_hidden(l_form1, "CLIENT", l_client));

		l_form1.addExtraButtons();		 
		l_form1.addButton("clonesku", "Clone New SKU", "", "", "validateForm(this.name);");
		
		l_form1.render_all();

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
	} catch(Exception e) {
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
	} 
	finally
	{
    	if( l_db != null)
        	l_db.close();
        if( l_sp2 != null)
        	l_sp2.closeStmt();
    	if( l_sp1 != null)
        	l_sp1.closeStmt();
	}
%>
