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
		
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/ajax_ColumbiaCatReport.js\" type=\"text/javascript\"></script>");
		
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");	
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================

		wds_xml_parm_page	curPage		=	new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    		l_db = new mde_custom_page (curPage, output);
	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>"); // print header	 	
			output.println("<div class=\"screen-description\">Columbia Catalog Report</div>");	

		

		wds_form l_form = new wds_form( output, "main", "");

/*		wds_multi_form multiForm = new wds_multi_form (output, "main", "");
	    wds_form mainForm = multiForm.main_form();

		wds_form l_form =  multiForm.push_form("f1");
		*/
		l_form.setM_form_width("300");
		
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector	l_Cat_Id_lov	=	new Vector ();
		Vector	l_client_lov	=	new Vector();
		
		String	user_id			=	"";
		String	l_client		=	"";
		String	l_bpid			=	"" ;

		
		user_id					=	curPage.session().getValue("USER_ID");			
		l_client				=	curPage.session().getValue( "CLIENT");

		
//============================================================================================

		String sqlQuery =	"select a.category_id, a.description\n"+
							"from category a "+
							"where a.valid_flag = 'Y' "+
							"and a.client = '"+l_client+"' "+
							"and a.category_description_id = (select category_description_id "+
							"from category_descriptions "+
							"where client = '"+l_client+"' "+
							"and description = 'ESTORE CATALOG') "+
							"and a.parent_category_id in (select A.CATEGORY_ID "+
							"from CATEGORY A, category_descriptions B "+
							"where A.client = '"+l_client+"' "+
							"and a.valid_flag = 'Y' "+
							"and a.category_description_id = b.CATEGORY_DESCRIPTION_ID "+
							"and b.description = 'ESTORE CATALOG SECTION')";

	wds_query l_sp1_query = l_db.db().select(sqlQuery);	
	l_Cat_Id_lov = l_db.db().nameValueVector( l_sp1_query);

//============================================================================================			
//=====================================================================================
// Creating Client LOV

		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);

		// Creating Client LOV

		wds_query     l_sp1_query2      = l_db.db().select( " select business_partner_id from business_partner where client = '"+l_client+"' and status='A' and upper(login_user_id)=upper('"+user_id+"')");		
      	l_bpid = l_sp1_query2.col( 0, 0).getString();
		   
//=================== End of Getting Client =============================================	



		

		wds_element lobjElement 	=	null;	
		wds_button 	l_button		=	null;
		String		l_value_changed = 	"Data Changed";
		
		l_form.add( lobjElement = new wds_sel_query(l_form, false,"Client", "CLIENT",l_client, true, l_client_lov));
		lobjElement.setMoreAttrib( " onChange=\"document.pstmain.CLIENT.value=document.main.CLIENT.value;\" ");

		l_form.add( lobjElement= new wds_sel_query(l_form, false, "Catalog", "CATALOGID", "", true, l_Cat_Id_lov));
		lobjElement.setMoreAttrib( " onChange=\"document.pstmain.CATALOGID.value=document.main.CATALOGID.value;\" ");

		l_form.add( lobjElement = new wds_text(l_form, false, "Email", "EMAIL", "", true, 40, 500)); 

		l_form.add( new wds_hidden(l_form, "BP_ID",l_bpid ));
		
		if( curPage.parameterExists( "self"))
			l_form.load_request( request);	

		l_form.addExtraButtons();		 
		l_form.addButton("Submit", "Submit", "", "", "submitReport();");


		l_form.render_all();
		
		


		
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
