<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>


<%
	mde_custom_page l_db			=	null;
	wds_oracle_sp   l_sp2			=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	
	try 
	{
		//setup the ajax framework
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.
		output.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} table{width:100%}</style>");
		// javascript
		output.println("<script type='text/javascript'>");
			output.println("window.onLoad = setupDynaRequest();");
			
		output.println("function ValidateForm()");
		output.println("{");
		output.println("   var norows = document.pstf2.NOOFROWS.value;");
		
		output.println("		for(i=0;i<norows;i++) ");
		output.println("		{");
		output.println("			var BUSINESSPARTNER = eval(\"document.f1.BUSINESSPARTNER_\"+i);");
		output.println("			var BUSINESSCATEGORY = eval(\"document.f1.BUSINESSCATEGORY_\"+i);");
		output.println("			var PERORDERLIMIT = eval(\"document.f1.PERORDERLIMIT_\"+i);");
		output.println("			var MONTHLYLIMIT = eval(\"document.f1.MONTHLYLIMIT_\"+i);");
		output.println("			if(PERORDERLIMIT.value <= 0 && PERORDERLIMIT.value != '')");
		output.println("			{");
		output.println("				alert('Per Order Limit should be greater than zero.');");
		output.println("				PERORDERLIMIT.focus();");
		output.println("				return false;");
		output.println("			}");
		output.println("			if(MONTHLYLIMIT.value <= 0 && MONTHLYLIMIT.value !='')");
		output.println("			{");
		output.println("				alert('Monthly Limit should be greater than zero.');");
		output.println("				MONTHLYLIMIT.focus();");
		output.println("				return false;");
		output.println("			}");
		output.println("			if(BUSINESSPARTNER.value != '' && BUSINESSCATEGORY.value != '-null-' )");
		output.println("			{");
		output.println("				alert('Please select Business Partner# or Business Partner Category'); ");
		output.println("				BUSINESSPARTNER.focus();");
		output.println("				return false;");
		output.println("			}");
		output.println("			else if(BUSINESSPARTNER.value == '' && BUSINESSCATEGORY.value == '-null-' )");
		output.println("			{");
		output.println("				if((PERORDERLIMIT.value != '' && MONTHLYLIMIT.value != ''))");
		output.println("				{");
		output.println("					alert('Either Per Order Limit or Monthly Limit should be entered.');");
		output.println("					PERORDERLIMIT.focus();");
		output.println("				return false;");
		output.println("				}");
		output.println("			}");
		output.println("			else if(BUSINESSPARTNER.value != '' || BUSINESSCATEGORY.value != '-null-' )");
		output.println("			{");
		output.println("				if((PERORDERLIMIT.value != '' && MONTHLYLIMIT.value != '') || (PERORDERLIMIT.value == '' && MONTHLYLIMIT.value == ''))");
		output.println("				{");
		output.println("					alert('Either Per Order Limit or Monthly Limit should be entered.');");
		output.println("					PERORDERLIMIT.focus();");
		output.println("				return false;");
		output.println("				}");
		output.println("			}");
		output.println("		}");
		output.println("		processmain(this);");
		output.println("	}");

		output.println("</script>");
			
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");

	 	if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	
		
		// print header

	    output.println("<div class=\"screen-description\">New SKU Order Limit Setup</div>");	 	
	 	output.println("<table class='specialProjectOuterTable' style='width:500px'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_new_item_orderlimit_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();

		
		String	user_id				=	"";	
		String	l_client			=	"";
		String	strClient			=	"";
		String	strAsnNomId			=	"";
		String	strMode				=	"";
		String	strSkuNo			=	"";
		String	strSkuDesc			=	"";
		String	strStatus			=	"";
		
		Vector	v_OrderLimit_Id		=	new Vector();
		Vector	v_businessPartner	=	new Vector();
		Vector	v_businessCategory	=	new Vector();
		Vector	v_perOrderLimit		=	new Vector();
		Vector	v_monthlyLimit		=	new Vector();

		Vector	l_category_lov		=	new Vector();
		Vector	l_client_lov		=	new Vector();

		String	strOmode			=	(String)session.getAttribute("OLMODE");

		Map		v_Security_Checks	=	new HashMap();
		v_Security_Checks			=	(Map)session.getAttribute("SECURITYCHECKS");

		if(strOmode == null)
			strOmode="NEW";

		if(strOmode.equals("EDIT"))
		{
			user_id					=	curPage.session().getValue("USER_ID");			
			strClient				=	curPage.session().getValue("CLIENT");			
			l_client				=	(String)session.getAttribute("CLIENT");
			strAsnNomId				=	(String)session.getAttribute("ASN_NOM_ID");
			strSkuNo				=	(String)session.getAttribute("SKUNO");
			strSkuDesc				=	(String)session.getAttribute("SKUDESC");
			strStatus				=	(String)session.getAttribute("STATUS");
		}
		else
		{
			user_id					=	curPage.session().getValue("USER_ID");	
			strClient				=	curPage.session().getValue("CLIENT");
			l_client				=	curPage.getParameterString("CLIENT");
			strAsnNomId				=	curPage.getParameterString("ASN_NOM_ID");
			strMode					=	curPage.getParameterString("MODE");
			strSkuNo				=	curPage.getParameterString("OPERAND_1");
			strSkuDesc				=	curPage.getParameterString("OPERAND_2");
			strStatus				=	curPage.getParameterString("STATUS");

			session.setAttribute("MODE",strMode);
			session.setAttribute("ASN_NOM_ID",strAsnNomId);

		/*	for(int i=1;i<26;i++)
			{
				if(i!=15)
					session.setAttribute("OPERAND_"+i,curPage.getParameterString("OPERAND_"+i));
			}
		*/
		}
		
		Vector	displayCol = new Vector();
				displayCol.add("orderLimitId_");
				displayCol.add("businessPartner_");
				displayCol.add("businessCategory_");
				displayCol.add("perOrderLimit_");
				displayCol.add("monthlyLimit_");
				displayCol.add("status_");
		
			
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMITEMSETUP.GET_ORDER_INFO",2,false);
		l_sp2.setString(strAsnNomId);				//1    	Client
		int l_iIdxCur2 = l_sp2.setOutCursor();		//2    	REF_CURSOR
		l_sp2.execute();

		wds_query l_new_matrix	= l_sp2.getQuery( 0, 0, l_iIdxCur2);

		if( displayCol.size() != l_new_matrix.num_cols())
			throw new wds_form_exception ("**UNEXPECTED: action_custom_personalization_page.jsp: Matrix returns more columns then columns defined "+displayCol.size()+" proc: "+l_new_matrix.num_cols());
		
				
		
		
		wds_query   l_sp1_query1    =	l_db.db().select(  "SELECT DISTINCT c.category_id, cd.DESCRIPTION||' - '||c.description FROM category c, business_partner_category bpc, category_descriptions cd  WHERE c.client =" +l_client+" AND c.category_id = bpc.category_id  AND c.valid_flag = 'Y' AND bpc.valid_flag = 'Y' AND c.category_description_id = cd.category_description_id AND cd.client = c.client AND cd.valid_flag = 'Y' AND c.display_on_webgem = 'B'  ORDER BY 2");		
      	l_category_lov				=	l_db.db().nameValueVector( l_sp1_query1);


		wds_query   l_sp1_query2    =	l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where a.CLIENT="+l_client);		
		String l_client_lov1		=	l_sp1_query2.col( 0, 1).getString();

 


	 	/**
	 	 * Begin form1
	 	 */

		wds_form form2 = multiForm.push_form("f2");
		multiForm.add(new wds_text(form2, true, "Client", "Client1",l_client_lov1, false, 15, 40));
		multiForm.add(new wds_text(form2, true, "SKU#", "OPERAND_1",strSkuNo, false, 15, 40));
		multiForm.add(new wds_text(form2, true, "SKU Description", "OPERAND_2",strSkuDesc, false, 15, 40));
		multiForm.add(new wds_frm_separator(form2));

		multiForm.add( new wds_hidden(form2, "MODE", strMode));
		multiForm.add( new wds_hidden(form2, "STATUS", strStatus));
		multiForm.add( new wds_hidden(form2, "ASN_NOM_ID", strAsnNomId));		
		multiForm.add( new wds_hidden(form2, "CLIENT", (String)curPage.getParameterString( "CLIENT")));		
		multiForm.add( new wds_hidden(form2, "NOOFROWS", String.valueOf(l_new_matrix.num_rows())));		

		form2.m_table_class = "";
		
		wds_form form1 = multiForm.push_form("f1");
		
	    for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
		{
			
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+i, ""));

			multiForm.add(new wds_srch_text(form1, false, "Business Partner#", ((String)displayCol.get(1))+i ,"", false, 30, "495", "515799034", "", ""));
			
			multiForm.add(new wds_sel_query( form1, false, "Business Partner Category", ((String)displayCol.get(2))+i ,"", false, l_category_lov));
			
			multiForm.add(new wds_text(form1, false, "Per Order Limit", ((String)displayCol.get(3))+i,"", false, 15, 10));
			
			multiForm.add(new wds_text(form1, false, "Monthly Limit", ((String)displayCol.get(4))+i,"", false, 15, 10));			
			
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(5))+i, ""));
		}


		form2.render_all();		
	    form1.load_grid_values(l_new_matrix);
		
	    output.println("<div style='margin-left:3px;'>");
 	    output.println("<table border=0 style=\"height: 125;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:150;\">");
	    multiForm.render_all(l_new_matrix, displayCol.size());
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");
 
		
		output.println("</td></tr></table>");
 	
		/**
		 * Main Form
		 */ 	 
    	//mainForm.addExtraButtons();	
		
		if(!strStatus.equals("C")) 
			mainForm.addButton( "reset","Reset","", "", "location.href = 'action_custom_new_item_orderlimit_request.jsp?CLIENT="+l_client+"&ASN_NOM_ID="+strAsnNomId+"&MODE="+strMode+"&OPERAND_1="+strSkuNo+"&OPERAND_2="+strSkuDesc+"&STATUS="+strStatus+"&reset=Y';");
		
		mainForm.addButton( "exit","Back","", "", "location.href = 'action_custom_new_item_setup_request.jsp?CLIENT="+l_client+"&MODE="+strMode+"&ASN_NOM_ID="+strAsnNomId+"';");
		if(!strStatus.equals("C"))
		{
			if(v_Security_Checks.get("DISPLAY_ORDERLIMIT_SAVE_BTN").equals("Y"))
			{
				if(strStatus.equals("O") || strStatus.equals("R"))
					mainForm.addButton("save", "Save", "", "", "ValidateForm();");
				else if(strStatus.equals("S") && v_Security_Checks.get("DISPLAY_APPROVE_BTN").equals("Y"))
					mainForm.addButton("save", "Save", "", "", "ValidateForm();");
			}
		}
 			
	    mainForm.m_table_class = "form-table-hide";
	    multiForm.render_main();
     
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
	    wds_properties.GetProperties().process_exception_email(e, "action_custom_action_view");
	} 
%>
