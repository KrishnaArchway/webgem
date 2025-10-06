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
	Logger				m_log		=	null;

	
	wds_xml_properties.initialize(getServletConfig());

	mde_skinstream		output		=	new mde_skinstream (out, " multi_form=\"Y\" ");
	
	try 
	{
		m_log = Logger.getLogger(wds_logging.class);			

		String			pattern		=	"Date in ISO8601 format: %d{ISO8601} %n";
						pattern		+=	"Location of log event: %l %n";
						pattern		+=	"Message: %m %n %n"; 
        
        PatternLayout	layout		=	new PatternLayout(pattern);
        FileAppender	appender	=	null;

        appender					=	new FileAppender(layout,"webgem05.app.log",false);
       
		m_log.addAppender(appender);
        m_log.setLevel((Level) Level.DEBUG);
        
		output.println("<style>");
		output.println(".help-button {");
		output.println("background-color:           #c2d0d1;");
		output.println("border-left:                2px solid #e4f2f3;");
		output.println("border-top:                 2px solid #e4f2f3;");
		output.println("border-right:               2px solid #a0b0b0;");
		output.println("border-bottom:              2px solid #a0b0b0;");
		output.println("margin:                     0px 0px 0px 0px;");
		output.println("padding:                    0px 3px 0px 3px;");
    	output.println("font-family:                Arial, Verdana, courier;");
		output.println("font-size:                  7pt;");
		output.println("font-weight:                bold;");
		output.println("} </style>");

		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/ajax_UserIdSetup.js\" type=\"text/javascript\"></script>");
		
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");				
		
		/*output.println("function submit_Form() {");	
		output.println("if(document.main.ACTIVEFALG.value == 'N')");
			output.println("{");
				output.println("if(confirm('Deactivation will delete all Clients, Default Clients, Jobs, Responsibilities, and Reporting levels assigned to this user.  Do You want to procced?'))");
					output.println("{");
						output.println("  document.pstmain.action = \"action_custom_user_maintenance_edit_new_request_p.jsp\";");
						output.println("  processmain(); ");			
					output.println("}");
				output.println("}");
				output.println("else");
				output.println("{");
						output.println("  document.pstmain.action = \"action_custom_user_maintenance_edit_new_request_p.jsp\";");
						output.println("  processmain(); ");			
				output.println("}");
		output.println("}");
		
		output.println("function setSelectedValue(strObj) {");
		output.println("document.pstmain.DEFAULT_CLIENT_SELECTED.value = strObj.options[strObj.selectedIndex].value");
		output.println("alert(document.pstmain.DEFAULT_CLIENT_SELECTED.value);");;
		output.println("}");

		output.println("function getData() {");		
		output.println("var strValue = document.pstmain.RELOAD.value;");
		output.println("if(strValue == '')");
		output.println("{");
		output.println(" document.pstmain.action = \"action_custom_user_maintenance_edit_new_request.jsp?reload=\"+strValue;");
		output.println(" processmain(); ");		
		output.println("}");
		output.println("}");
*/
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================

		wds_xml_parm_page	curPage		=	new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    		l_db = new mde_custom_page (curPage, output);
	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>"); // print header	 	
			output.println("<div class=\"screen-description\">User ID Setup and Maintenance</div>");	

		wds_form l_form = new wds_form ( output, "main", "");		
		
		//l_form.setM_form_width("650");
		
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector		l_client_before_push_lov	=	new Vector();
		Vector		l_default_client_lov		=	new Vector();
		Vector		l_func_resp_lov				=	new Vector();
		Vector		l_report_level_lov			=	new Vector();
		Vector		l_ActiveFlag_lov			=	new Vector();

		Vector		blankArray					=	new Vector();

		String[]	lstrArrOperands				=	new String[9];			
		
		String		user_id						=	"";
		String		l_client					=	"";
		String		strMode						=	"";
		int			iClientCount				=	0; 
		
		String		clinetSelected				=	"";
		String		responsibilitySelected		=	"";
		String		reportingLeveltSelected		=	"";
		String		strReload					=	"";

		Vector		v_clientSelected			=	new Vector();

		String[]	strDiscriptorParam			=	new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};	

		ArrayList	a_Client_List				=	new ArrayList();
		

		ArrayList	a_Responsibility			=	new ArrayList();
		

		ArrayList	a_ReportingLevel			=	new ArrayList();
		
		
		l_client								=	curPage.session().getValue( "CLIENT");
		user_id									=	request.getParameter("SELECTED_USER_ID");
		strMode									=	request.getParameter( "MODE");

		System.out.println("strMode : " + strMode);
//		strReload								=	request.getParameter( "RELOAD");

	/*	if(strReload == null)
			strReload = "";
			*/
//=================== Getting Client =============================
		if( curPage.parameterExists( "CLIENT"))
		{
			l_client = curPage.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		if(curPage.parameterExists( "CLIENT_ID"))
		{
			l_client						=	curPage.getParameterString( "CLIENT_ID");
		}		

		
/**********************************************************************************************/
/*
* Initialize lstrArrOperands
*/
		for( int i = 0; i < 9; ++i)
		{
		   lstrArrOperands[i] = "";
		}
/**********************************************************************************************/

/*
* Getting parameters from curpage
*/
		if(curPage.parameterExists( "USER_ID"))
			user_id = curPage.getParameterString("USER_ID");

		if(curPage.parameterExists("CLIENTS"))
			clinetSelected = curPage.getParameterString("CLIENTS") + "|";

		if(curPage.parameterExists("LASTNAME"))
			lstrArrOperands[0] = curPage.getParameterString("LASTNAME");

		if(curPage.parameterExists("FIRSTNAME"))
			lstrArrOperands[1] = curPage.getParameterString("FIRSTNAME");

		if(curPage.parameterExists("PHONENO"))
			lstrArrOperands[2] = curPage.getParameterString("PHONENO");

		if(curPage.parameterExists("FAXNO"))
			lstrArrOperands[3] = curPage.getParameterString("FAXNO");
		
		if(curPage.parameterExists("EMAIL"))
			lstrArrOperands[4] = curPage.getParameterString("EMAIL");

		if(curPage.parameterExists("DEFAULTCLIENT"))
			lstrArrOperands[5] = curPage.getParameterString("DEFAULTCLIENT");

		if(curPage.parameterExists("ACTIVEFALG"))
			lstrArrOperands[6] = curPage.getParameterString("ACTIVEFALG");

		if(curPage.parameterExists("DATECREATED"))
			lstrArrOperands[7] = curPage.getParameterString("DATECREATED");

		if(curPage.parameterExists("LASTLOGINDATE"))
			lstrArrOperands[8] = curPage.getParameterString("LASTLOGINDATE");

		if(curPage.parameterExists("FUNCRESP"))
			responsibilitySelected = curPage.getParameterString("FUNCRESP")+"|";

		if(curPage.parameterExists("SECREPLEVEL"))
			reportingLeveltSelected = curPage.getParameterString("SECREPLEVEL")+"|";

		
/**********************************************************************************************/


/*********************************************************************************************/
		if(!strMode.equals("NEW"))
		{

//----------------------------------Form Load------------------------------------------
			if( curPage.isDebug()) output.println( "<h3>Getting Department vector</h3>");
			l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMUSERIDMAINT.LOAD_FORM",7);
			l_sp2.setString(user_id);				//1 User ID
			int l_iIdxCur1 = l_sp2.setOutCursor();	//2 user Deartails Cusor
			int l_iIdxCur2 = l_sp2.setOutCursor();	//3 Client Cusor
			int l_iIdxCur3 = l_sp2.setOutCursor();	//4 Respponsiblity Cusor
			int l_iIdxCur4 = l_sp2.setOutCursor();	//5 Reproting Level Cusor
			l_sp2.setOutString();					//6	Error Code
			l_sp2.setOutString();					//7 Error Msg
			l_sp2.execute();

			String errorCode2	= l_sp2.getOutString(3);
			String errorMsg2	= l_sp2.getOutString(4);
			
			if(errorCode2 != null && !errorCode2.equals("0")) 
			{
				throw new Exception(errorMsg2);
			} 
			else 
			{
				wds_query l_sp1_query = l_sp2.getQuery(0,0,l_iIdxCur1);
				wds_query l_sp2_query = l_sp2.getQuery(0,0,l_iIdxCur2);
				wds_query l_sp3_query = l_sp2.getQuery(0,0,l_iIdxCur3);
				wds_query l_sp4_query = l_sp2.getQuery(0,0,l_iIdxCur4);
				
				l_sp2.closeStmt();
				
				if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			   
				for( int i = 0; i < l_sp1_query.num_cols(); ++i)
				{
				   if(lstrArrOperands[i]== null || lstrArrOperands[i].equals(""))
						lstrArrOperands[i] = l_sp1_query.col(0,i).getString();
				}
				
				if(clinetSelected == null || clinetSelected.equals(""))
				{
					for( int i = 0; i < l_sp2_query.num_rows(); ++i)
					{
						clinetSelected +=  l_sp2_query.col(i,0).getString()+"|";
					}			
				}
				if(responsibilitySelected == null || responsibilitySelected.equals(""))
				{
					for( int i = 0; i < l_sp3_query.num_rows(); ++i)
					{
						responsibilitySelected += l_sp3_query.col(i,0).getString()+"-"+l_sp3_query.col(i,1).getString()+"|";
					}
				}
				if(reportingLeveltSelected == null || reportingLeveltSelected.equals(""))
				{
					for( int i = 0; i < l_sp4_query.num_rows(); ++i)
					{
							reportingLeveltSelected += l_sp4_query.col(i,0).getString()+"|";
					}	
				}
			}
			System.out.println("clinetSelected : " + clinetSelected);
			System.out.println("reportingLeveltSelected : " + reportingLeveltSelected);
		}
		
		
		String		clientList			=	clinetSelected;
		String[]	a_ClientList		=	clientList.replace('|',',').split(",");
		
		for( int i = 0; i < a_ClientList.length; ++i)
		{
		   Vector	v_Client_List	=	new Vector();
		   v_Client_List.add(a_ClientList[i]);
		  
		   for(int i1=1;i1<50;i1++)
			{
				v_Client_List.add("null");
			}
			
			a_Client_List.add(v_Client_List);			
		}
//--------------------------------Active Flag----------------------------------------		
		l_ActiveFlag_lov.add(new wds_ro_pair ("Y", "Yes"));
		l_ActiveFlag_lov.add(new wds_ro_pair ("N", "No"));

//----------------------------------Client LOV------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Client vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMUSERIDMAINT.client_lov",3);
    	int l_iIdxCur0 = l_sp1.setOutCursor();	//1	REF_CURSOR
    	l_sp1.setOutString();					//2 ERROR_CODE
		l_sp1.setOutString();					//3 ERROR_MSG
    	l_sp1.execute();

		String errorCode1	= l_sp1.getOutString(2);
	 	String errorMsg1	= l_sp1.getOutString(3);
		
		if(errorCode1 != null && !errorCode1.equals("0")) 
		{
			throw new Exception(errorMsg1);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
			iClientCount = l_sp1_query.num_rows();
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_client_before_push_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Client", l_client_before_push_lov );
		}

//----------------------------Getting Default client List----------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Default client List</h3>");
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMUSERIDMAINT.default_client_lov",4,false);
		l_sp2.setArray(a_Client_List,strDiscriptorParam);	//1    	Array
		int l_iIdxCur5 = l_sp2.setOutCursor();		//2    	REF_CURSOR
		l_sp2.setOutString();						//3		ERROR_CODE
		l_sp2.setOutString();						//4		ERROR_MSG
		l_sp2.execute();

		String errorCode5	= l_sp2.getOutString(3);
		String errorMsg5	= l_sp2.getOutString(4);
			
		if(errorCode5 != null && !errorCode5.equals("0")) 
		{
			throw new Exception(errorMsg5);
		} 
		else 
		{
			wds_query l_sp1_query = l_sp2.getQuery();
			l_sp2.closeStmt();

			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_default_client_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }						
		}

//----------------------------------Function Responsibility----------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Function Responsibility</h3>");
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMUSERIDMAINT.client_responsibility_lov",4,false);
		l_sp2.setArray(a_Client_List,strDiscriptorParam);	//1 Array
		int funcResp_iIdxCur = l_sp2.setOutCursor();		//2 REF_CURSOR
		l_sp2.setOutString();								//3	ERROR_CODE
		l_sp2.setOutString();								//4	ERROR_MSG
		l_sp2.execute();

		String errorCode6	= l_sp2.getOutString(3);
		String errorMsg6	= l_sp2.getOutString(4);
			
		if(errorCode5 != null && !errorCode5.equals("0")) 
		{
			throw new Exception(errorMsg5);
		} 
		else 
		{
			wds_query l_sp1_query = l_sp2.getQuery();
			l_sp2.closeStmt();

			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_func_resp_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }						
		}
//----------------------------------Reporting Level ----------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Reporting Level</h3>");
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMUSERIDMAINT.reporting_level_lov",4,false);
		l_sp2.setArray(a_Client_List,strDiscriptorParam);	//1 Array		
		int reportLevel = l_sp2.setOutCursor();				//2 REF_CURSOR
		l_sp2.setOutString();								//3	ERROR_CODE
		l_sp2.setOutString();								//4	ERROR_MSG
		l_sp2.execute();

		String errorCode7	= l_sp2.getOutString(3);
		String errorMsg7	= l_sp2.getOutString(4);
			
		if(errorCode5 != null && !errorCode5.equals("0")) 
		{
			throw new Exception(errorMsg5);
		} 
		else 
		{
			wds_query l_sp1_query = l_sp2.getQuery();
			l_sp2.closeStmt();

			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_report_level_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }						
		}


		
/**************************************************************************************/



/**
 * Begin Form1
*/
		 
		wds_element lobjElement =	null;	

//Select User Id
		l_form.add(lobjElement = new wds_text(l_form, true, "User Id", "USER_ID",user_id, false, 45,40));
		//lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
		lobjElement.setNet47Compatible(false);

//Client
		l_form.add(lobjElement =new wds_cb_values(l_form, false, "Client","CLIENTS",clinetSelected, false,l_client_before_push_lov));
		lobjElement.setMoreAttrib(" onClick=\"javascript:setData();\"");


//Last Name		
		l_form.add(lobjElement = new wds_text(l_form, false, "Last Name", "LASTNAME",lstrArrOperands[0], false, 45,40));
		lobjElement.setMoreAttrib(" onFocus=\"javascript:getData();\"");
//First Name	
		l_form.add(lobjElement = new wds_text(l_form, false, "First Name", "FIRSTNAME",lstrArrOperands[1], false, 45,40));
		lobjElement.setMoreAttrib(" onFocus=\"javascript:getData();\"");

//Phone Number
		l_form.add(lobjElement = new wds_phone_num(l_form, false, "Phone Number", "PHONENO",lstrArrOperands[2], false));
		lobjElement.setMoreAttrib(" onFocus=\"javascript:getData();\"");

//Fax Number
		l_form.add(lobjElement = new wds_phone_num(l_form, false, "Fax Number", "FAXNO",lstrArrOperands[3], false));
		lobjElement.setMoreAttrib(" onFocus=\"javascript:getData();\"");

//Email
		l_form.add(lobjElement = new wds_email_addr(l_form, false, "Email", "EMAIL",lstrArrOperands[4], false, 40,40));
		lobjElement.setMoreAttrib(" onFocus=\"javascript:getData();\"");

//Default client		
		l_form.add(new wds_sel_query(l_form, false, "Default Client", "DEFAULTCLIENT", lstrArrOperands[5], false, l_default_client_lov)); 

//Active Flag
		l_form.add(new wds_sel_query(l_form, false, "Active Flag", "ACTIVEFALG",lstrArrOperands[6], false, l_ActiveFlag_lov)); 

//Date Created
		l_form.add(lobjElement = new wds_text(l_form, true, "Date Created", "DATECREATED",lstrArrOperands[7], false, 10,10));
		//lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
		lobjElement.setNet47Compatible(false);

//Last Login Date
		l_form.add(lobjElement = new wds_text(l_form, true, "Last Login Date", "LASTLOGINDATE",lstrArrOperands[8], false, 10,10));
		//lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
		lobjElement.setNet47Compatible(false);

//Function Responsibility
		l_form.add(new wds_cb_values(l_form, false, "Function Responsibility","FUNCRESP",responsibilitySelected, false,l_func_resp_lov));

//security Reporting Level
		l_form.add(new wds_cb_values(l_form, false, "Security Reporting Level","SECREPLEVEL",reportingLeveltSelected, false,l_report_level_lov));

		l_form.add(new wds_hidden(l_form, "CLIENT_ID", l_client));		
		l_form.add(new wds_hidden(l_form, "ACTION", ""));		
		l_form.add(new wds_hidden(l_form, "MODE", strMode));
		l_form.add(new wds_hidden(l_form, "CLIENTCOUNT", String.valueOf(iClientCount)));
		l_form.add(new wds_hidden(l_form, "RELOAD", ""));

		if( curPage.parameterExists( "self"))
			l_form.load_request( request);	

		
		l_form.addButton( "exit",	  "Exit", "", "", "location.href = 'action_custom_user_maintenance_request.jsp';");
		l_form.addButton( "Save", "Save", "", "", "javaScript:submit_Form();");
		l_form.addButton( "reset","Reset Password","", "", "javaScript:resetPass();");
		
//=====================Added the Buttons ===================================	
		
		l_form.render_all();	

		curPage.bottom();
		output.add_skin(curPage.session());

%>
	<script>
	/*var reload = '<%= strReload%>';
	if(reload == 'self')
	{
		//document.pstmain.RELOAD.value='';
		document.main.LASTNAME.focus();
	}
*/
		function processClient()
		{
			document.pstmain.CLIENTS.value = '';
			var l_ary_CLIENTS = new Array ();
<%
			for(int i=0;i<l_client_before_push_lov.size();i++)
			{
				wds_ro_pair objClientList = (wds_ro_pair)l_client_before_push_lov.get(i);
%>
				if( document.main.cb_CLIENTS_<%= i%>.checked)
				l_ary_CLIENTS.push('<%= objClientList.first()%>');
<%
			}
%>
			document.pstmain.CLIENTS.value = l_ary_CLIENTS.join('|');
		}
	</script>

<%
	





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
		session.removeAttribute("SSM_NOM_ID");    	
		for(int i=1; i<26; i++)
		{
			session.removeAttribute("OPERAND_"+i);	
		}

		if( l_db != null)
        	l_db.close();
		 if( l_sp2 != null)
        	l_sp2.closeStmt();
    	if( l_sp1 != null)
        	l_sp1.closeStmt();
	}

%>