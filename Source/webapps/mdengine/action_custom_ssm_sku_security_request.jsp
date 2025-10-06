<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>


<%
	mde_custom_page l_db			=	null;
	wds_oracle_sp   l_sp1			=	null;
	wds_oracle_sp   l_sp2			=	null;
	wds_oracle_sp   l_sp3			=	null;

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
			
		output.println("function validateForm(strAction)");
		output.println("{");		
		output.println("if(strAction == 'EXIT')");
		output.println("{");
		output.println(" processExit(); ");	
		output.println("}");
		output.println("else");
		output.println("{");
		output.println("    document.pstf2.ACTION.value = strAction;");
		output.println("	processmain(this);");
		output.println("}");
		output.println("}");
		
		output.println(" function setValue(strVal) ");			
		output.println("{");
			output.println("document.pstf2.MODULEID.value = strVal;");
		output.println("}");

		output.println(" function deleteRecord(strAction,id) ");			
		output.println("{");
		output.println("	document.pstf2.DELETEID.value = id;");
		output.println("	document.pstf2.ACTION.value = strAction;");
		output.println("	processmain(this);");
		output.println("}");

		output.println("</script>");
			
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");

	 	if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	
		
		// print header

	    output.println("<div class=\"screen-description\">SKU Security</div>");	 	
	 	output.println("<table class='specialProjectOuterTable' style='width:720px'><tr><td>");
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_ssm_sku_security_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();
		mainForm.setM_form_width("650");
		mainForm.m_show_button=false;
		
		String	user_id				=	"";	
		String	l_client			=	"";
		String	strClient			=	"";
		String	strSSM_NOM_ID 		=	"";		
		String	strModuleId 		=	"";		
		String	strMode 			=	"";		
		String	self 				=	"";		
		

		Vector	v_reportong_level_id	=	new Vector();
		Vector	v_category_label		=	new Vector();
		Vector	displayCol				=	new Vector();

		Vector	l_category_lov			=	new Vector();
		Vector	l_category_lov_id		=	new Vector();

		Vector	l_screen_lov			=	new Vector ();
		

		Map		v_Security_Data		=	new HashMap();
		Map		v_Bubble_Help		=	new HashMap();
		
	
		
		displayCol.add("REPORTINGLEVELID_");
		displayCol.add("CATEGORY_");
		displayCol.add("SECURITYGROUP_");
		displayCol.add("CODE_");
		displayCol.add("REMOVE_");
		

		strClient				=	curPage.getParameterString("CLIENT_ID");
		strSSM_NOM_ID			=	curPage.getParameterString("SSM_NOM_ID");
		strModuleId				=	curPage.getParameterString("MODULEID");
		strMode					=	curPage.getParameterString("MODE");

		/*System.out.println("SKU SECU 1: " + strClient);
		System.out.println("SKU SECU 2: " + request.getParameter("CLIENT_ID"));
*/
		l_screen_lov			=	(Vector)session.getAttribute("SCREENLOV");
		String	strSsmStatus	=	(String)session.getAttribute("SSM_STATUS");
		
//============================================================================================
//Getting Security Data depending on the Module Id.
	
	if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_INIT.get_security_data",3);
    	l_sp1.setString(strModuleId);			//1    	Module Id
    	int l_iIdxCur			= l_sp1.setOutCursor(); 	//2		
    	int l_BubbleHelpiIdxCur = l_sp1.setOutCursor(); 	//3	
    	l_sp1.execute();

        wds_query l_sp_query	= l_sp1.getQuery(0,0,l_iIdxCur);
        wds_query l_sp_query1	= l_sp1.getQuery(0,0,l_BubbleHelpiIdxCur);

        l_sp1.closeStmt();
   	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
        for( int i = 0; i < l_sp_query.num_rows(); ++i)
        {
            v_Security_Data.put(l_sp_query.col( i, 0).getString(),l_sp_query.col( i, 1).getString());
        }
		for( int i = 0; i < l_sp_query1.num_rows(); ++i)
        {
            v_Bubble_Help.put(l_sp_query1.col( i, 0).getString(),l_sp_query1.col( i, 1).getString());
        }


//============================================================================================
			
		if(request.getParameter("self") != null)		
		{
			int noRows = Integer.parseInt(curPage.getParameterString("NOOFROWS"));

			for(int i=0; i< noRows;i++)
			{
				v_reportong_level_id.add(new wds_ro_pair(curPage.getParameterString("REPORTINGLEVELID_"+i),curPage.getParameterString("CATEGORY_"+i)));
				v_category_label.add(new wds_ro_pair(curPage.getParameterString("CATEGORY_"+i),curPage.getParameterString("SECURITYGROUP_"+i)));
			}
		}
		
		if( curPage.isDebug()) output.println( "<h3>Getting Category LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "GET_REPORTING_LEVELS_BY_USER",5);
    	l_sp1.setString(strClient);
    	l_sp1.setStringNull();
    	int l_iIdxCur1 = l_sp1.setOutCursor(); //3
    	l_sp1.setOutString();		//4
		l_sp1.setOutString();       //5
    	l_sp1.execute();

		String errorCode1	= l_sp1.getOutString(4);
	 	String errorMsg1	= l_sp1.getOutString(5);
		
		if(errorCode1 != null && !errorCode1.equals("0")) 
		{
			throw new Exception(errorMsg1);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            if(!l_category_lov_id.contains(l_sp1_query.col( i, 0).getString()))
				{
					l_category_lov_id.add(l_sp1_query.col( i, 0).getString());
					l_category_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
				}
	        }		    
		}

//============================================================================================
		Vector	l_reportId_form_load	=	new Vector ();
		Vector	l_cat_form_load			=	new Vector ();
		Vector	l_sec_form_load			=	new Vector ();
		Vector	l_code_form_load		=	new Vector ();

		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");	
		l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_SECURITY.LOAD_FORM",4,false);
		l_sp3.setInt(Integer.parseInt(strSSM_NOM_ID));	//1    	SSM_NOM_ID
		int l_iIdxCur3 = l_sp3.setOutCursor();			//2    	REF_CURSOR
		l_sp3.setOutString();							//3		ERROR_CODE
		l_sp3.setOutString();							//4		ERROR_MSG
		l_sp3.execute();

		String errorCode3	= l_sp3.getOutString(3);
		String errorMsg3	= l_sp3.getOutString(4);

		wds_query l_new_matrix	= l_sp3.getQuery( 0, 0, l_iIdxCur3);
		if(v_category_label.size() == 0)
		{			
			for( int i = 0; i < l_new_matrix.num_rows(); ++i)
	        {
				v_reportong_level_id.add(new wds_ro_pair(l_new_matrix.col( i, 0).getString(),l_new_matrix.col( i, 1).getString()));

				v_category_label.add(new wds_ro_pair(l_new_matrix.col( i, 1).getString(),l_new_matrix.col( i, 2).getString()));
			}
		}

		l_sp3.closeStmt();
		
		if( displayCol.size() != l_new_matrix.num_cols())
			throw new wds_form_exception ("**UNEXPECTED: action_custom_personalization_page.jsp: Matrix returns more columns then columns defined "+displayCol.size()+" proc: "+l_new_matrix.num_cols());		
		
//============================================================================================		
	String sqlQuery = "SELECT DECODE((SELECT ssm_snapshot_id\n" +
				"			FROM ssm_nomenclature\n" + 
				"               WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'),\n" + 
				"              null,\n" + 
				"              0,\n" + 
				"              CNT)\n" + 
				"	FROM (SELECT COUNT(*) CNT\n" + 
				"          FROM ((SELECT N.REPORTING_LEVEL_ID\n" + 
				"                   FROM ssm_reporting_levels N\n" + 
				"                  WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"'\n" + 
				"                 MINUS\n" + 
				"                 SELECT S.Reporting_Level_Id\n" + 
				"                   FROM ssm_reporting_levels S\n" + 
				"                  WHERE S.ssm_nomenclature_id =\n" + 
				"                        (SELECT ssm_snapshot_id\n" + 
				"                           FROM ssm_nomenclature\n" + 
				"                          WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')) UNION\n" + 
				"                (SELECT S.Reporting_Level_Id\n" + 
				"                   FROM ssm_reporting_levels S\n" + 
				"                  WHERE S.ssm_nomenclature_id =\n" + 
				"                        (SELECT ssm_snapshot_id\n" + 
				"                           FROM ssm_nomenclature\n" + 
				"                          WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')\n" + 
				"                 MINUS\n" + 
				"                 SELECT N.Reporting_Level_Id\n" + 
				"                   FROM ssm_reporting_levels N\n" + 
				"                  WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"')))";

	
	String strChangedValueCount = l_db.db().selectValueString(sqlQuery);
	
//============================================================================================		
	

		wds_form form2 = multiForm.push_form("f2");
		form2.setM_form_width("650");
		wds_element lobjElement =	null;	
		
		if(v_Security_Data.get("CLIENT").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(form2, false, "Client", "Client1",(String)session.getAttribute("CLIENTNAME"), false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(form2, true, "Client", "Client1",(String)session.getAttribute("CLIENTNAME"), false, 45, 40));
				lobjElement.setNet47Compatible(false);
			}
		}
		else
		{
			multiForm.add(new wds_hidden(form2, "Client1", (String)session.getAttribute("CLIENTNAME")));
		}
		
		if(v_Security_Data.get("SKU").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(form2, false, "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;SKU#", "OPERAND_1",(String)session.getAttribute("SKU"), false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(form2, true, "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;SKU#", "OPERAND_1",(String)session.getAttribute("SKU"), false, 45, 40));
				lobjElement.setNet47Compatible(false);
			}
		}
		else
		{
			multiForm.add(new wds_hidden(form2, "OPERAND_1", (String)session.getAttribute("SKU")));
		}
		if(Integer.parseInt(strChangedValueCount) > 0 && !strMode.equals("VIEW"))
		{

			output.println("<table align='right'><tr><td class=\"adjacent-form-label-cell\"  colspan=\"5\">");
			output.println("<br><br><br><label style=\"background-color:yellow;\">&nbsp;&nbsp; SKU Security values Changed &nbsp;&nbsp;</label>");
			output.println("</td></tr></table>");			
		}

		multiForm.add( new wds_hidden(form2, "MODE", strMode));		
		multiForm.add( new wds_hidden(form2, "MODULEID", strModuleId));		
		multiForm.add( new wds_hidden(form2, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add( new wds_hidden(form2, "CLIENT_ID", strClient));		
		multiForm.add( new wds_hidden(form2, "NOOFROWS", String.valueOf(l_new_matrix.num_rows())));		
		multiForm.add( new wds_hidden(form2, "ACTION",""));		
		multiForm.add( new wds_hidden(form2, "DELETEID",""));	

		form2.m_table_class = "";			
		
		wds_form form1 = multiForm.push_form("f1");
		form1.setM_form_width("650");

		for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
		{

			Vector	l_security_group_lov	=	new Vector();
	
			String	strReportId				=	"";
			String	strCatId				=	"";
			String	strSecId				=	"";
			String	strCode					=	"";
			
			wds_ro_pair	objReportId	=	(wds_ro_pair)v_reportong_level_id.get(i);
			wds_ro_pair	objCatId	=	(wds_ro_pair)v_category_label.get(i);

			strReportId		=	objReportId.first();
			strCatId		=	objCatId.first();
			strSecId		=	objCatId.second();

			if(!objCatId.first().equals("-null-") && !objCatId.first().equals("") && objCatId.first()!= null)
			{
				if( curPage.isDebug()) output.println( "<h3>Getting Category LOV vector</h3>");
				l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "GET_REPORTING_LEVELS_BY_USER",5);
				l_sp1.setString(strClient);
				l_sp1.setString(objCatId.first());
				int l_iIdx1 = l_sp1.setOutCursor(); //3
				l_sp1.setOutString();		//4
				l_sp1.setOutString();       //5
				l_sp1.execute();

				String errorCode11	= l_sp1.getOutString(4);
				String errorMsg11	= l_sp1.getOutString(5);
				
				if(errorCode11 != null && !errorCode11.equals("0")) 
				{
					throw new Exception(errorMsg1);
				} 
				else 
				{
					wds_query l_sp1_query = l_sp1.getQuery();
					l_sp1.closeStmt();
					for( int j = 0; j < l_sp1_query.num_rows(); ++j)
					{
						l_security_group_lov.add(new wds_ro_pair(l_sp1_query.col( j, 2).getString(),l_sp1_query.col( j, 3).getString()));

						if(objCatId.second().equals(l_sp1_query.col( j, 2).getString()))
						{
							strCode = l_sp1_query.col( j, 4).getString();
							
						}

					}		    
				}

			}

			wds_element lobjElement2 =	null;					
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+i,strReportId));

			multiForm.add(lobjElement2=new wds_sel_query( form1, false, "Category", ((String)displayCol.get(1))+i ,strCatId, false, l_category_lov));
			if(strMode.equals("VIEW"))
			{
				lobjElement2.setMoreAttrib("disabled class=\"ro-value\"");
			}
			else
			{
				lobjElement2.setMoreAttrib( " onChange=\"document.pst" + mainForm.form_name() + ".action = 'action_custom_ssm_sku_security_request.jsp?self=Y';"
									   + "processmain( document." + mainForm.form_name() + ", false); "
									   + "\" ");	
			}
			multiForm.add(lobjElement2=new wds_sel_query(form1, false, "Security Group", ((String)displayCol.get(2))+i ,strSecId, false, l_security_group_lov));
			if(strMode.equals("VIEW"))
			{
				lobjElement2.setMoreAttrib("disabled class=\"ro-value\"");
			}
			else
			{
				lobjElement2.setMoreAttrib( " onChange=\"document.pst" + mainForm.form_name() + ".action = 'action_custom_ssm_sku_security_request.jsp?self=Y';"
									   + "processmain( document." + mainForm.form_name() + ", false); "
									   + "\" ");	
			}
			
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement2=new wds_text(form1, false, "Code", ((String)displayCol.get(3))+i,strCode, false, 15, 10));
				lobjElement2.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement2=new wds_text(form1, true, "Code", ((String)displayCol.get(3))+i,strCode, false, 15, 10));
				lobjElement2.setNet47Compatible(false);
			}

			String strClass="";
			if(strReportId.equals("") || strMode.equals("VIEW"))
				strClass="class=\"form-button\" disabled";
			else
				strClass="class=\"form-button\"";
			multiForm.add(new wds_button(form1, "Remove", "REMOVE","Remove",strClass, true,"deleteRecord(this.name,"+i+");",true));		
		}	
		
		form2.render_all();		
		//form1.load_grid_values(l_new_matrix);
				
	    output.println("<div style='margin-left:3px;'>");
 	    output.println("<table border=0 style=\"height: 125;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:150;\">");
	    multiForm.render_all(l_new_matrix, displayCol.size());
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");

		
		if( curPage.parameterExists( "self"))
				multiForm.load_request(request);	
		
		if(v_Security_Data.get("MORE_VALUES").equals("Y"))
		{
			output.println("<table width=\"900\" border=0 ><tr>");		
			int j = l_new_matrix.num_rows()-1;
			for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
			{
				output.println("<td width=\"28\">"); 	 
				if(i==j)
				{
					output.println("<td width=\"28\">"); 	
					if(strMode.equals("VIEW"))					
						output.println("<input class=\"form-button\" type=\"button\" name=\"MOREVALUES\" value=\"   More Values   \" disabled onclick=\"validateForm(this.name);\">");
					else
						output.println("<input class=\"form-button\" type=\"button\" name=\"MOREVALUES\" value=\"   More Values   \" onclick=\"validateForm(this.name);\">");
				}
				else
				{
					output.println("<td width=\"674\" align=\"right\">"); 	 
					output.println("&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;");
				}
				output.println("</td>");
			}
			output.println("</tr></table>");
		}
		output.println("</td></tr></table>");
		
 	 
		output.println("<br>");
		mainForm.addButton( "", "","", "", "");
		
		output.println("<table border=\"0\"><tr><td width=\"80\" valign=\"top\" nowrap>");
		
		output.println("<table border=\"0\"><tr>");		
		output.println("<td align=\"right\" colspan=\"3\" nowrap>");
			if(!strMode.equals("VIEW"))
			{
				if(v_Security_Data.get("DISPLAY_DELETE_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{					
					output.println("<input class=\"form-button\" type=\"button\" name=\"DELETESSM\" value=\"  Delete SSM  \" onclick=\"validateForm(this.name);\">");				
				}
				if(v_Security_Data.get("DISPLAY_SAVE_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"form-button\" type=\"button\" name=\"SAVE_EXIT\" value=\"Save and Exit\" onclick=\"validateForm(this.name);\">");
				}	
				if(v_Security_Data.get("DISPLAY_SEND_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"form-button\" type=\"button\" name=\"SENDSSM\" value=\"Send to Archway\" onclick=\"validateForm(this.name);\">");
				}
			}
			else
			{
				output.println("<input class=\"form-button\" type=\"button\" name=\"EXIT\" value=\"  Exit  \" onclick=\"validateForm(this.name);\">");
			}
			output.println("</td>");
			output.println("</tr><tr>");	
			output.println("<td align=\"right\" colspan=\"3\" nowrap>");
			if(!strMode.equals("VIEW"))
			{
				if(v_Security_Data.get("DISPLAY_REJECT_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"form-button\" type=\"button\" name=\"REJECTSSM\" value=\"  Reject SSM  \" onclick=\"validateForm(this.name);\">");
				}
				if(v_Security_Data.get("DISPLAY_APPROVE_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"form-button\" type=\"button\" name=\"APPROVESSM\" value=\"Approve SSM\" onclick=\"validateForm(this.name);\">");
				}
/********************************************************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/19/2011
   PDS		:	Vendor to client email (second SSM)
*/
				if(v_Security_Data.get("DISPLAY_SEND_CLIENT_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"form-button\" type=\"button\" name=\"SENDTOCLIENT\" value=\"   Send to Client   \" onclick=\"validateForm(this.name);\">");
				}
/* Ends
*/
/********************************************************************************************************************/		
			}
		output.println("</td>");
		output.println("</tr></table></td>");

		output.println("<td><table border=\"0\"><tr>");
			output.println("<td align=\"right\">");
				if(v_Security_Data.get("DISPLAY_PREVIOUS_BTN").equals("Y"))
					output.println("<input class=\"form-button\" type=\"button\" name=\"PREVIOUS\" value=\" Previous \" onclick=\"validateForm(this.name);\">");				
				if(v_Security_Data.get("DISPLAY_NEXT_BTN").equals("Y"))
					output.println("<input class=\"form-button\" type=\"button\" name=\"NEXT\" value=\"       Next      \" onclick=\"validateForm(this.name);\">");
			output.println("</td>");
			output.println("</tr><tr>");
			output.println("<td align=\"right\">");
			if(v_Security_Data.get("DISPLAY_GOTO_BTN").equals("Y"))
			{
					output.println("<select class=\"form-button\" name=\"pageSelect\" onchange=\"setValue(this.value);\">");
				for(int i=0;i<l_screen_lov.size();i++)
				{
					wds_ro_pair objRowPair	=	(wds_ro_pair)l_screen_lov.get(i);
					if(strModuleId.equals(objRowPair.first()))
						output.println("<option value=\""+objRowPair.first()+"\" selected>"+objRowPair.second()+"</option>");				
					else
						output.println("<option value=\""+objRowPair.first()+"\">"+objRowPair.second()+"</option>");				
				}			
					output.println("</select>");
				
					output.println("<input class=\"form-button\" type=\"button\" name=\"GOTOPAGE\" value=\"Go To Page\" onclick=\"validateForm(this.name);\">");
			}
			output.println("</td>");

		output.println("</tr></table>");
		output.println("</td></tr></table>");			
		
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
<script>
	function processExit()
	{
			document.pstf2.action = "action_custom_ssm_search_request.jsp";
			document.pstf2.submit(); 
	}	

</script>