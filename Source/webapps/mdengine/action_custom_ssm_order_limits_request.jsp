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
			
		output.println("function validateForm(strAction) {");
		output.println("if(strAction == 'EXIT')");
		output.println("{");
		output.println(" processExit(); ");	
		output.println("}");
		output.println("else");
		output.println("{");
	
		output.println("   var norows = document.pstf2.NOOFROWS.value;");
		output.println("   document.pstf2.ACTION.value = strAction;");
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
		
		/*output.println("			else if(BUSINESSPARTNER.value == '' && BUSINESSCATEGORY.value == '-null-' )");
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
		*/
		output.println("		}");
		output.println("		processmain(this);");
		output.println("	}");
		output.println("	}");
		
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

	    output.println("<div class=\"screen-description\">Order Limits</div>");	 	
	 	output.println("<table class='specialProjectOuterTable' style='width:500px'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_ssm_order_limits_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();
		mainForm.m_show_button=false;
		
		String	user_id				=	"";	
		String	l_client			=	"";
		String	strClient			=	"";
		String	strSSM_NOM_ID 		=	"";	
		String	strMode 			=	"";	

		String	strModuleId			=	"";
		
		
		
		Vector	v_OrderLimit_Id			=	new Vector();
		Vector	v_businessPartner		=	new Vector();
		Vector	v_businessCategory		=	new Vector();
		Vector	v_jobNumber				=	new Vector();
		Vector	v_perOrderLimit			=	new Vector();
		Vector	v_monthlyLimit			=	new Vector();

		Vector	displayCol				=	new Vector();
		Vector	l_category_lov			=	new Vector();
		Vector	l_jobnumber_lov			=	new Vector();
		Vector	l_client_lov			=	new Vector();
		Vector	l_screen_lov			=	new Vector ();
		Vector	l_active_inactive_lov	=	new Vector ();

		ArrayList	a_loadedForm		=	new ArrayList ();

		Map		v_Security_Data	=	new HashMap();
		Map		v_Bubble_Help	=	new HashMap();
		
		
		displayCol.add("orderLimitId_");
		displayCol.add("businessPartner_");
		displayCol.add("businessCategory_");
		displayCol.add("jobNumber_");
		displayCol.add("perOrderLimit_");
		displayCol.add("monthlyLimit_");
		displayCol.add("status_");
//		displayCol.add("remove_");
		
		l_active_inactive_lov.add(new wds_ro_pair ("A", "Active"));
		l_active_inactive_lov.add(new wds_ro_pair ("I", "Inactive"));

		strClient						=	curPage.getParameterString("CLIENT_ID");
		strSSM_NOM_ID					=	curPage.getParameterString("SSM_NOM_ID");
		strModuleId						=	curPage.getParameterString("MODULEID");
		strMode							=	curPage.getParameterString("MODE");

		l_screen_lov					=	(Vector)session.getAttribute("SCREENLOV");
		String		strSsmStatus		=	(String)session.getAttribute("SSM_STATUS");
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

		if( curPage.isDebug()) output.println( "<h3>Getting Category LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ORDERLIMIT.BP_CATEGORY_LOV",4);
    	l_sp1.setString(strClient);
    	int l_iIdxCur1 = l_sp1.setOutCursor(); //2
    	l_sp1.setOutString();		//3
		l_sp1.setOutString();       //4
    	l_sp1.execute();

		String errorCode1	= l_sp1.getOutString(3);
	 	String errorMsg1	= l_sp1.getOutString(4);
		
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
	            l_category_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Serial Number", l_category_lov );
		}
//============================================================================================
		if( curPage.isDebug()) output.println( "<h3>Getting Job Number LOV vector</h3>");
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ORDERLIMIT.JOB_NUMBER_LOV",4);
		l_sp2.setString(strClient);  //1
    	int l_iIdxCur2 = l_sp2.setOutCursor(); //2
    	l_sp2.setOutString();		//3
		l_sp2.setOutString();       //4
    	l_sp2.execute();

		String errorCode2	= l_sp2.getOutString(3);
	 	String errorMsg2	= l_sp2.getOutString(4);
		
		if(errorCode2 != null && !errorCode2.equals("0")) 
		{
			throw new Exception(errorMsg2);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp2.getQuery();
	        l_sp2.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
			{
				l_jobnumber_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
			}
			if( curPage.isDebug()) curPage.dump( output, "Serial Number", l_jobnumber_lov );
		}

//============================================================================================
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");	
		l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ORDERLIMIT.LOAD_FORM",4,false);
		l_sp3.setInt(Integer.parseInt(strSSM_NOM_ID));	//1    	SSM_NOM_ID
		int l_iIdxCur3 = l_sp3.setOutCursor();			//2    	REF_CURSOR
		l_sp3.setOutString();							//3		ERROR_CODE
		l_sp3.setOutString();							//4		ERROR_MSG
		l_sp3.execute();

		String errorCode3	= l_sp3.getOutString(3);
		String errorMsg3	= l_sp3.getOutString(4);
		
		wds_query l_sp1_query = l_sp3.getQuery();
		for( int i = 0; i < l_sp1_query.num_rows(); ++i)
		{
			Vector	l_loadFormValues	=	new Vector();
			l_loadFormValues.add(l_sp1_query.col( i, 0).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 1).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 2).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 3).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 4).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 5).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 6).getString());
			
			a_loadedForm.add(l_loadFormValues);
		}

		//wds_query l_new_matrix	= l_sp3.getQuery( 0, 0, l_iIdxCur3);

	//	if( displayCol.size() != l_new_matrix.num_cols())			throw new wds_form_exception ("**UNEXPECTED: action_custom_personalization_page.jsp: Matrix returns more columns then columns defined "+displayCol.size()+" proc: "+l_new_matrix.num_cols());		
		
		
//============================================================================================		
	String sqlQuery =	"SELECT DECODE((SELECT ssm_snapshot_id FROM ssm_nomenclature"+										" WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'),null,0,CNT) FROM (SELECT COUNT(*) "	+		"	CNT FROM ((  SELECT N.business_partner_id, N.bp_category_id, N.job_number_id, N.default_quantity,\n" + 
						"  N.minimum_quantity, N.maximum_quantity, N.maximum_percent, N.Jtd_Max_Quantity,\n" + 
						"  N.Mtd_Max_Quantity, N.YTD_MAX_QUANTITY, N.start_date, N.end_date, N.include_date_range,N.Status\n" + 
						"  FROM SSM_ORDER_LIMITS N\n" + 
						"    WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"'\n" + 
						"     MINUS\n" + 
						"   SELECT S.business_partner_id, S.bp_category_id, S.job_number_id, S.default_quantity,\n" + 
						"          S.minimum_quantity, S.maximum_quantity, S.maximum_percent, S.JTD_max_Quantity,\n" + 
						"          S.MTD_max_Quantity, S.YTD_max_Quantity, S.start_date, S.end_date, S.include_date_range,S.Status\n" + 
						"     FROM SSM_ORDER_LIMITS S\n" + 
						"    WHERE S.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature\n" + 
						"                                   WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'))\n" + 
						"UNION\n" + 
						"(  SELECT S.business_partner_id, S.bp_category_id, S.job_number_id, S.default_quantity,\n" + 
						"          S.minimum_quantity, S.maximum_quantity, S.maximum_percent, S.JTD_max_Quantity,\n" + 
						"          S.MTD_max_Quantity, S.YTD_max_Quantity, S.start_date, S.end_date, S.include_date_range,S.Status\n" + 
						"     FROM SSM_ORDER_LIMITS S\n" + 
						"    WHERE S.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature\n" + 
						"                                   WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')\n" + 
						"     MINUS\n" + 
						"   SELECT N.business_partner_id, N.bp_category_id, N.job_number_id, N.default_quantity,\n" + 
						"          N.minimum_quantity, N.maximum_quantity, N.maximum_percent, N.JTD_max_Quantity,\n" + 
						"          N.MTD_max_Quantity, N.YTD_max_Quantity, N.start_date, N.end_date, N.include_date_range,N.Status\n" + 
						"     FROM SSM_ORDER_LIMITS N\n" + 
						"    WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"'  )))";


	System.out.println("Order Limit : " + sqlQuery);
	
	String strChangedValueCount = l_db.db().selectValueString(sqlQuery);

//============================================================================================		
	

		wds_form form2 = multiForm.push_form("f2");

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
			multiForm.add(new wds_hidden(form2, "CLIENT", (String)session.getAttribute("CLIENTNAME")));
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
			output.println("<br><br><br><label style=\"background-color:yellow;\">&nbsp;&nbsp; Order Limits values Changed &nbsp;&nbsp;</label>");
			output.println("</td></tr></table>");			
		}

		multiForm.add( new wds_hidden(form2, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add( new wds_hidden(form2, "CLIENT_ID", strClient));		
		//multiForm.add( new wds_hidden(form2, "NOOFROWS", String.valueOf(l_new_matrix.num_rows())));	
		
		multiForm.add( new wds_hidden(form2, "NOOFROWS", String.valueOf(a_loadedForm.size())));			
		multiForm.add( new wds_hidden(form2, "ACTION",""));		
		multiForm.add( new wds_hidden(form2, "MODULEID",strModuleId));		
		multiForm.add( new wds_hidden(form2, "MODE",strMode));		
		multiForm.add( new wds_hidden(form2, "DELETEID",""));		

		form2.m_table_class = "";
		
		wds_form form1 = multiForm.push_form("f1");
		
		int rowCount = a_loadedForm.size();
		wds_query l_new_matrix	= new wds_query(displayCol,rowCount);

		wds_element lobjElement1 =	null;
	    for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
		{
			
			Vector formValues			= (Vector)a_loadedForm.get(i);
			String strOrderLimit_Id		= (String)formValues.get(0);
			String strBusPartId			= (String)formValues.get(1);
			String strBusPartCat		= (String)formValues.get(2);
			String strJobNumber			= (String)formValues.get(3);
			String strPerOrderLimit		= (String)formValues.get(4);
			String strMonthlyLimit		= (String)formValues.get(5);
			String strStatus			= (String)formValues.get(6);

			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+i, strOrderLimit_Id));

			multiForm.add(lobjElement1=new wds_srch_text(form1, false, "Business Partner#", ((String)displayCol.get(1))+i ,strBusPartId, false, 30, "495", "515799034", "", ""));
			if(strMode.equals("VIEW"))
			{
				lobjElement1.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			
			multiForm.add(lobjElement1=new wds_sel_query( form1, false, "Business Partner Category", ((String)displayCol.get(2))+i ,strBusPartCat, false, l_category_lov));
			if(strMode.equals("VIEW"))
			{
				lobjElement1.setMoreAttrib("disabled class=\"ro-value\"");
			}

			multiForm.add(lobjElement1=new wds_sel_query( form1, false, "Job Number", ((String)displayCol.get(3))+i ,strJobNumber, false, l_jobnumber_lov));
			if(strMode.equals("VIEW"))
			{
				lobjElement1.setMoreAttrib("disabled class=\"ro-value\"");
			}
			
			multiForm.add(lobjElement1=new wds_text(form1, false, "Per Order Limit", ((String)displayCol.get(4))+i,strPerOrderLimit, false, 15, 10));
			if(strMode.equals("VIEW"))
			{
				lobjElement1.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			
			multiForm.add(lobjElement1=new wds_text(form1, false, "Monthly Limit", ((String)displayCol.get(5))+i,strMonthlyLimit, false, 15, 10));
			if(strMode.equals("VIEW"))
			{
				lobjElement1.setMoreAttrib("disabled class=\"ro-value\"");
			}

			/*String strClass = "";
			wds_col colsValue = l_new_matrix.col(i,0);
			if(colsValue.getString().equals("") || strMode.equals("MODE"))
				strClass = "class=\"form-button\" disabled";
			else
				strClass = "class=\"form-button\"";
			multiForm.add(new wds_button(form1, "Remove", "REMOVE","Remove",strClass, true,"deleteRecord(this.name,"+i+");",true));		
			*/
			if(strStatus.equals(""))
				strStatus = "A";			

			multiForm.add(lobjElement = new wds_sel_query( form1, false, "Status", ((String)displayCol.get(6))+i ,strStatus, false, l_active_inactive_lov));	
			
			if(strMode.equals("VIEW"))
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");

		}	
		
		if( curPage.parameterExists( "self"))
				multiForm.load_request( request);

		form2.render_all();		
	//	form1.load_grid_values(l_new_matrix);
		
	    output.println("<div style='margin-left:3px;'>");
 	    output.println("<table border=0 style=\"height: 130;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:155;\">");
	    multiForm.render_all(l_new_matrix, displayCol.size());
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</div>");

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

