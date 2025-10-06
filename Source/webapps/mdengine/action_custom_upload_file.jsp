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
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream l_out = new mde_skinstream (out, " multi_form=\"Y\" ");
	
	String errorFileName =  "";
	String errorMsg 	 =  "";	
	String msg 			 = 	"";
	
	if(request.getParameter("msg") != null)
		msg = request.getParameter("msg");
	

	if(request.getParameter("errorFileName") != null)
		errorFileName = request.getParameter("errorFileName");
	

	if(request.getParameter("errorMsg") != null)
		errorMsg = request.getParameter("errorMsg");
	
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
        
	
        l_out.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
        l_out.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");		
		
        l_out.println("<script type='text/javascript'>");
        l_out.println("window.onLoad = setupDynaRequest();");

        l_out.println("function validateAndUploadFile()");						
        l_out.println(" {");
        l_out.println("		if(document.main.CSV_FILE_NAME.value != '')");
        l_out.println("		{");
        l_out.println("			processmain(this);");
        l_out.println("		}");
        l_out.println("		else");
        l_out.println("		{");
        l_out.println("			alert('Please choose a file to upload.'); return false;");
        l_out.println("		}");        
        l_out.println("}");	
        
        
        l_out.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		

		wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
		l_page.isDebug();
		 
		if( l_page.isDebug()) l_page.dump( l_out);
		l_db = new mde_custom_page (l_page, l_out);
		
		
		//==============================================================================

	 	
		if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");
	 	// print header
	    l_out.println("<div class=\"screen-description\">Microsoft Ghost Inventory Upload</div><br><br></div>");	
		
	 	if(msg.equalsIgnoreCase("Y"))
	 	{	 		
	 		l_out.println("<div class=\"successmsg-text\">Successfully Uploaded the file...</div>");		    
	 	}
	 	else if(msg.equalsIgnoreCase("N"))
	 	{	 		
	 		l_out.println("<div class=\"known-exception-text\">Error while Uploading file...</div>");		    
	 	}
	 	
	 	wds_form l_form = new wds_form ( l_out, "main", "action_custom_upload_file_p.jsp");
	 	
	 	//=============================================================================
		// Declaration and Initialize of parameters 
		//=============================================================================
	    
		Vector l_client_lov		=	new Vector();		
		String	user_id			=	"";
		String	l_client		=	"";
		
		user_id					=	l_page.session().getValue("USER_ID");			
		l_client				=	l_page.session().getValue( "CLIENT");
		
		if( l_page.parameterExists( "CLIENT"))
		{
			l_client = l_page.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		//=====================================================================================
		// Creating Client LOV

		wds_query     l_sp1_query1      = 	l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov 					= 	l_db.db().nameValueVector( l_sp1_query1);
		   
		//=================== End of Getting Client =============================================	
		wds_element CLIENT = null;		
		l_form.add(CLIENT = new wds_sel_query(l_form, false,"Client", "CLIENT",l_client, true, l_client_lov));
		
			
		l_form.add( new wds_file(l_form, false, "File Name", "csv_file_name","",false,  50, 255));
		
		if(msg.equalsIgnoreCase("N"))
		{
			wds_div errorLink = new wds_div(l_form, false, "Error File", "csv_error_file_name", "", false, "csv_error_file_name"); 
			String strLink	=	"";
			strLink = "<a href=\"action_custom_upload_file_p.jsp?action=download&fn="+errorFileName+"\" class=\"adjacent-form-label-cell\">"+errorFileName+"</a>";
			errorLink.setContent(strLink);
			l_form.add(errorLink); 
		}
		
		//multiForm.render_all();

//=====================Added the Buttons ===================================		

	    l_form.addButton( "reset" ,  "Reset",        "", "", "location.href = 'action_custom_upload_file.jsp?reset=Y';");
	    l_form.addButton( "exit",	  "Back",         "", "", "location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
	    l_form.addButton("uploadFile", "Upload", "", "", "validateAndUploadFile();");
	   // l_form.addButton("uploadFile", "Upload", "", "");

//=====================End of Buttons Section ===============================		
		
		l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
    	l_form.form_header();
    	
    	l_out.println( "<table cellspacing=\"0\"><tr><td>");
        	l_form.render_table();
        	l_out.println( "<input type=\"hidden\" name=\"CLIENT\" value=\""+ CLIENT.val() +"\">");
        l_form.form_footer();
        l_form.client_js();
        l_form.post_form();
        
        l_page.bottom();
        l_out.add_skin( l_page.session());
		

	} catch(wds_xml_session_exception e) {
		l_out.println("<h2>Session Terminated</h2>");
	    wds_html_page.clientSideTimedRedirect(l_out, mde_action_base.m_logon_page, 2);
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	    	l_out.println("<h2>wds_xml_session_exception</h2>");
	    	l_out.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	    	l_out.println("<pre>");
	    	l_out.dumpStackTrace(e);
	    	l_out.println("</pre>");
	    }
	    l_out.add_skin();
	} catch(Exception e) {
		l_out.println("<h2>System Error</h2>");
		l_out.println("<div class=\"known-exception-text\">"
	                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
	                 + "</div>");
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	    	l_out.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	    	l_out.println("<pre>");
	    	l_out.dumpStackTrace(e);
	    	l_out.println("</pre>");
	    }
	    l_out.add_skin();	 
	} 
	finally
	{
    	if( l_db != null)
        	l_db.close();       
	}
%>	