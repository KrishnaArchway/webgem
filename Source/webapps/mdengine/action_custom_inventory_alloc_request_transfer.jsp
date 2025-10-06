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
	wds_oracle_sp		l_sp3		=	null;
	wds_oracle_sp		l_sp4		=	null;
	wds_oracle_sp		l_sp5		=	null;
	
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");

	try
	{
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
		output.println("var validationErrors = '';		");
		output.println("var select = document.main1.elements[\"TOALLOCATIONVALUENAME\"];");
		
		output.println(" if(str=='refresh')");
		output.println(" {");
			output.println("document.pstmain1.REFRESH_FLAG.value = 'Y';");	
			output.println("document.pstmain1.TOALLOCATIONTYPE.value = document.main1.TOALLOCATIONTYPE.value;");	
			output.println("document.pstmain1.action = 'action_custom_inventory_alloc_request_transfer.jsp';");	
			output.println(" processmain1(this);");
		output.println(" }");
		output.println(" else if(str=='Transfer')");
		output.println(" {");	
		output.println("	document.pstmain1.TOALLOCATIONVALUENAME.value = document.main1.TOALLOCATIONVALUENAME.value;");


		output.println("	if(document.pstmain1.TOALLOCATIONTYPE.value == '' || document.pstmain1.TOALLOCATIONTYPE.value == '-null-')");
		output.println("	{");
		output.println("		validationErrors += 'To Allocation Type is required.';");
		output.println("	}");
		output.println("	else if(document.pstmain1.TOALLOCATIONVALUENAME.value == '' || document.pstmain1.TOALLOCATIONVALUENAME.value=='-null-')");
		output.println("	{");
		output.println("		validationErrors += 'To Allocation Value is required.';");
		output.println("	}");
		output.println("	else ");
		output.println("	{");
		output.println("		if(select.selectedIndex == undefined) ");
		output.println("		{");
		output.println("			if(document.pstmain1.ALLOCATIONVALUE.value +\" - \"+ document.pstmain1.ALLOCATIONVALUENAME.value == select.value)");
		output.println("				validationErrors += 'Cannot transfer because From Allocation Value is the same as To Allocation Value.';");
		output.println("		} ");
		output.println("		else ");
		output.println("		{");
		output.println("			if(document.pstmain1.ALLOCATIONVALUE.value +\" - \"+ document.pstmain1.ALLOCATIONVALUENAME.value == select.options[select.selectedIndex].text)");
		output.println("			validationErrors += 'Cannot transfer because From Allocation Value is the same as To Allocation Value.';");
		output.println("		}");
		output.println("}");
		output.println("if (validationErrors) {");
        output.println("alert(validationErrors);");
        output.println("return false;");
		output.println("}");

		output.println("document.pstmain1.action = 'action_custom_inventory_alloc_request_transfer_p.jsp';");	
		output.println(" processmain1(this);");
		output.println(" }");	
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
	    output.println("<div class=\"screen-description\">Inventory Allocation</div><br><br>");	
	    // create form
		
		wds_form l_form1 = new wds_form( output, "main1", "action_custom_inventory_alloc_request_transfer_p.jsp");
	    

//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		Vector l_client_lov				=	new Vector();
		Vector l_DC_lov					=	new Vector();		
		Vector l_job_lov				=	new Vector();		

		Vector l_to_all_type_lov		=	new Vector();		
		Vector l_to_all_type_val_lov	=	new Vector();		

		String	user_id					=	"";
		String	l_client				=	"";
		String	l_DC					=	""; 
		String	l_JobNo					=	""; 
		String	l_StockNo				=	"";

		String	l_InvId					=	"";
		String	l_InvallocationId		=	"";
		String	l_AllocationType		=	"";
		String	l_AllocationTypeName	=	"";
		String	l_AllocationValue		=	"";
		String	l_AllocationValueName	=	"";
		String	l_QTYNetAllocated		=	"";
		String	l_toAllocationType		=	"";
		
		String	strSearch_flag			=	"";
		String	strRefresh_flag			=	"";

		
		String[]	lstrArrOperands		=	new String[4];
		

				
		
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


		if(curPage.getParameter("TOALLOCATIONTYPE") == null)
			l_toAllocationType			=	"";		
		else
			l_toAllocationType			=	curPage.getParameter("TOALLOCATIONTYPE");	
		
		if(curPage.getParameter("REFRESH_FLAG") == null)
			strRefresh_flag			=	"N";		
		else
			strRefresh_flag			=	curPage.getParameter("REFRESH_FLAG");	
		
		l_client = curPage.session().getValue( "CLIENT");


		System.out.println(l_InvId);
		System.out.println(l_InvallocationId);
		System.out.println(l_AllocationType);
		System.out.println("To : " + l_toAllocationType);
		System.out.println("strRefresh_flag : " + strRefresh_flag);
		
//=====================================================================================
	// Creating Client LOV

		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);

	// DC LOV ========================================================================================================
		
		if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMVIS_INV_ALLOC.DC_LOV",4);
    	
		l_sp1.setString(l_client);								//1    	Client ID
    	int l_iIdxCur1			= l_sp1.setOutCursor(); 	//2		
    	l_sp1.setOutInt();									//3
    	l_sp1.setOutString();								//4	
    	l_sp1.execute();

        wds_query l_sp1_query	= l_sp1.getQuery(0,0,l_iIdxCur1);
        l_sp1.closeStmt();

		if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
        {
           l_DC_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
        }


	//Job# ========================================================================================================
		
		if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "JOB_NUMBER_API_PKG.GetJobNbrDescriptions",5);
    	
		l_sp2.setString(l_client);								//1    	Client ID
    	int l_iIdxCur2			= l_sp2.setOutCursor(); 	//2		
    	l_sp2.setOutInt();									//3
    	l_sp2.setOutString();								//4
		l_sp2.setOutString();								//5
    	l_sp2.execute();

        wds_query l_sp2_query	= l_sp2.getQuery(0,0,l_iIdxCur2);
        l_sp2.closeStmt();

		if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
        for( int i = 0; i < l_sp2_query.num_rows(); ++i)
        {
           l_job_lov.add( new wds_ro_pair(l_sp2_query.col( i, 0).getString(),l_sp2_query.col( i, 1).getString()));
        }
	//To allocation Type  ==============================================================================================
		if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMVIS_INV_ALLOC.inv_alloc_exceptions",3);
    	
		l_sp3.setString(l_client);							//1    	Client ID
		l_sp3.setString(l_DC);								//2    	Client ID
    	int l_iIdxCur3			= l_sp3.setOutCursor(); 	//3		
    	l_sp3.execute();

        wds_query l_sp3_query	= l_sp3.getQuery(0,0,l_iIdxCur3);
        l_sp3.closeStmt();
		
		for( int i = 0; i < l_sp3_query.num_rows(); ++i)
        {
           l_to_all_type_lov.add( new wds_ro_pair(l_sp3_query.col( i, 0).getString(),l_sp3_query.col( i, 1).getString()));
        }
	

	//To allocation List  ==============================================================================================
		
		if(strRefresh_flag.equals("N") || strRefresh_flag.equals(""))
		{
			if(l_to_all_type_lov.size() == 1)
			{
				wds_ro_pair obj1 = (wds_ro_pair)l_to_all_type_lov.get(0);
				l_toAllocationType = obj1.first();
			}
		}
		if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	l_sp4 = new wds_oracle_sp(l_db.get_base_connection(), "FRMVIS_INV_ALLOC.inv_alloc_exception_value",4);
    	
		l_sp4.setString(l_client);							//1    	Client ID
		l_sp4.setString(l_toAllocationType);							//2    	Client ID
		l_sp4.setString(user_id);								//3    	Client ID
    	int l_iIdxCur4			= l_sp4.setOutCursor(); 	//4		
    	l_sp4.execute();

        wds_query l_sp4_query	= l_sp4.getQuery(0,0,l_iIdxCur4);
        l_sp4.closeStmt();

        for( int i = 0; i < l_sp4_query.num_rows(); ++i)
        {
           l_to_all_type_val_lov.add( new wds_ro_pair(l_sp4_query.col( i, 1).getString(), l_sp4_query.col( i, 0).getString()+" - "+l_sp4_query.col( i, 2).getString()));
        }

//=================== End of Getting Client =============================================

		wds_element lobjElement		=	null;			
		wds_element l_e1			=	null;
				

		wds_element l_e2 = null;
		wds_sel_query l_Client = new wds_sel_query(l_form1, true, "Client", "CLIENT_LOV",l_client, false, l_client_lov);
		l_Client.setM_text_hidden("Client1");
		l_e2 = l_Client;
		l_e2.setAppend();
		l_form1.add(l_e2);

		l_form1.add( l_e2= new wds_sel_query(l_form1, true, "DC", "DC", l_DC, false, l_DC_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		
		l_form1.add( l_e2= new wds_sel_query(l_form1, true, "Job Number", "JOBNUMBER", l_JobNo, false, l_job_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		l_form1.add(new wds_text( l_form1, true, "SKU Number", "STOCK_NUMBER_LOV",l_StockNo, false, 40, 40));

		l_form1.add(new wds_frm_txt( l_form1, ""));
		l_form1.add(new wds_frm_txt( l_form1, ""));
		l_form1.add(new wds_frm_txt( l_form1, ""));

		
		l_form1.add( new wds_hidden(l_form1, "INVID",l_InvId));
		l_form1.add( new wds_hidden(l_form1, "INVALLOCATIONID",l_InvallocationId));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONTYPE",l_AllocationType));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONTYPENAME",l_AllocationTypeName));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONVALUE",l_AllocationValue));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONVALUENAME",l_AllocationValueName));
		l_form1.add( new wds_hidden(l_form1, "QTYNETALLOCATED",l_QTYNetAllocated));
		l_form1.add( new wds_hidden(l_form1, "SEARCH_FLAG", strSearch_flag));

		l_form1.add(new wds_text( l_form1, true, "From Allocation Type", "",l_AllocationTypeName, false, 40, 40));
		l_form1.add(new wds_text( l_form1, true, "From Allocation Value", "fromAllocValue",l_AllocationValue+"-"+ l_AllocationValueName, false, 40, 40));
		l_form1.add(new wds_text( l_form1, true, "From Allocation Qty", "",l_QTYNetAllocated, false, 40, 40));
		
		l_form1.add(new wds_frm_txt( l_form1, ""));
		l_form1.add(new wds_frm_txt( l_form1, ""));
		l_form1.add(new wds_frm_txt( l_form1, ""));

		
		l_form1.add( l_e2= new wds_sel_query(l_form1, true, "To Allocation Type", "TOALLOCATIONTYPE", l_toAllocationType, false, l_to_all_type_lov));
		l_e2.setMoreAttrib("onchange=\"validateForm('refresh');\" style=\"width: 140px\"");
	

		l_form1.add( l_e2= new wds_sel_query(l_form1, false, "To Allocation Value", "TOALLOCATIONVALUENAME","", true, l_to_all_type_val_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");

		l_form1.add(new wds_text( l_form1, false, "To Allocation Qty", "TOQTYNETALLOCATED","", true, 10, 20));
		

		


		l_form1.add( new wds_hidden(l_form1, "REFRESH_FLAG", "N"));

		l_form1.addButton("Transfer", "Transfer", "", "", "validateForm(this.name);");
		l_form1.addButton("Back", "Back", "", "", "history.go( -1);");

		l_form1.render_all();
		
		curPage.bottom();
		output.add_skin(curPage.session());
	}
	 catch(wds_xml_session_exception e) {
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
