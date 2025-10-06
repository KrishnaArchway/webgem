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
			
		output.println("function validateForm(strAction){");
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

	    output.println("<div class=\"screen-description\">Kit on the Fly</div>");	 	
	 	output.println("<table class='specialProjectOuterTable' style='width:500px'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_ssm_kit_fly_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();		
		mainForm.setM_form_width("200");
		mainForm.m_show_button=false;
		
		String	user_id				=	"";	
		String	l_client			=	"";
		String	strClient			=	"";
		String	strSSM_NOM_ID 		=	"";		
		String	strModuleId			=	"";		
		String	strMode				=	"";		
		

		Vector	displayCol				=	new Vector();
		Vector	l_shipwithout_lov		=	new Vector();
		Vector	l_screen_lov			=	new Vector ();
		Vector	l_active_inactive_lov	=	new Vector ();

		ArrayList	a_loadedForm		=	new ArrayList ();

		Map		v_Security_Data		=	new HashMap();
		Map		v_Bubble_Help		=	new HashMap();
		
		displayCol.add("ssm_kit_id_");
		displayCol.add("stockNumber_");
		displayCol.add("desc_");
		displayCol.add("qty_");
		displayCol.add("shipwithout_");
		//displayCol.add("remove_");
		displayCol.add("status_");
		displayCol.add("unitcost_");
		displayCol.add("unitprice_");
		
		displayCol.add("hiddenComponentId_");
		

		
		l_active_inactive_lov.add(new wds_ro_pair ("A", "Active"));
		l_active_inactive_lov.add(new wds_ro_pair ("I", "Inactive"));

		strClient				=	curPage.getParameterString("CLIENT_ID");
		strSSM_NOM_ID			=	curPage.getParameterString("SSM_NOM_ID");
		strModuleId				=	curPage.getParameterString("MODULEID");
		strMode					=	curPage.getParameterString("MODE");

		l_screen_lov			=	(Vector)session.getAttribute("SCREENLOV");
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

//==============================================================================================

		if( curPage.isDebug()) output.println( "<h3>Getting Ship Without LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_KIT.SHIPWITHOUT_LOV",3);
    	int l_iIdxCur1 = l_sp1.setOutCursor(); //1
    	l_sp1.setOutString();		//2
		l_sp1.setOutString();       //3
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
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_shipwithout_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Ship Without", l_shipwithout_lov );
		}
		
//============================================================================================
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");	
		l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_KIT.LOAD_FORM",5,false);
		l_sp3.setString(strClient);  //1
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
/******************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/04/2011
   PDS		:	97176
*/
			l_loadFormValues.add(l_sp1_query.col( i, 6).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 7).getString());
			l_loadFormValues.add(l_sp1_query.col( i, 8).getString());
			
/* Ends
*/
/************************************************************************************************/			
			a_loadedForm.add(l_loadFormValues);
		}

	//	if( displayCol.size() != l_new_matrix.num_cols()) 			throw new wds_form_exception ("**UNEXPECTED: action_custom_personalization_page.jsp: Matrix returns more columns then columns defined "+displayCol.size()+" proc: "+l_new_matrix.num_cols());		
		
//============================================================================================		
String sqlQuery =	"SELECT DECODE((SELECT ssm_snapshot_id FROM ssm_nomenclature"+											
					" WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'),null,0,CNT) FROM (SELECT COUNT(*) "	+					
					"	CNT FROM ((  SELECT N.stock_number, N.Component_Status, N.variation_id,	"+		
					"N.Component_effective_date,\n" + 
					"          N.component_obsolete_date, N.collate_sequence, N.Quantity, N.Ship_without_indicator\n" + 
					"     FROM SSM_KIT N\n" + 
					"    WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"'\n" + 
					"     MINUS\n" + 
					"   SELECT S.stock_number, S.Component_Status, S.variation_id, S.Component_effective_date,\n" + 
					"          S.component_obsolete_date, S.collate_sequence, S.Quantity, S.Ship_without_indicator\n" + 
					"     FROM SSM_KIT S\n" + 
					"    WHERE S.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature\n" + 
					"                                   WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'))\n" + 
					"UNION\n" + 
					"(  SELECT S.stock_number, S.Component_Status, S.variation_id, S.Component_effective_date,\n" + 
					"          S.component_obsolete_date, S.collate_sequence, S.Quantity, S.Ship_without_indicator\n" + 
					"     FROM SSM_KIT S\n" + 
					"    WHERE S.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature\n" + 
					"                                   WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'   )\n" + 
					"     MINUS\n" + 
					"   SELECT N.stock_number, N.Component_Status, N.variation_id, N.Component_effective_date,\n" + 
					"          N.component_obsolete_date, N.collate_sequence, N.Quantity, N.Ship_without_indicator\n" + 
					"     FROM SSM_KIT N\n" + 
					"    WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"'  )))";
	
	String strChangedValueCount = l_db.db().selectValueString(sqlQuery);

//============================================================================================		


//============================================================================================

	String sqlQueryForSnapshotId	=	"SELECT DECODE(SSM_SNAPSHOT_ID,NULL,'N','Y') SNAPFLAG FROM SSM_NOMENCLATURE  WHERE SSM_NOMENCLATURE_ID = '"+strSSM_NOM_ID+"'";
	String strSnapshotIdFalg		=	l_db.db().selectValueString(sqlQueryForSnapshotId);
		
//============================================================================================
		String		l_value_changed 	= 	"Data Changed";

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
			output.println("<br><br><br><label style=\"background-color:yellow;\">&nbsp;&nbsp; Kit on the Fly  values Changed &nbsp;&nbsp;</label>");
			output.println("</td></tr></table>");			
		}

		multiForm.add( new wds_hidden(form2, "MODE", strMode));		
		multiForm.add( new wds_hidden(form2, "MODULEID", strModuleId));		
		multiForm.add( new wds_hidden(form2, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add( new wds_hidden(form2, "CLIENT_ID", strClient));		
	//	multiForm.add( new wds_hidden(form2, "NOOFROWS", String.valueOf(l_new_matrix.num_rows())));		
		multiForm.add( new wds_hidden(form2, "NOOFROWS", String.valueOf(a_loadedForm.size())));		
		multiForm.add( new wds_hidden(form2, "ACTION",""));	
		multiForm.add( new wds_hidden(form2, "DELETEID",""));	

		form2.m_table_class = "";
		
		wds_form form1 = multiForm.push_form("f1");
		
		int rowCount = a_loadedForm.size();
		wds_query l_new_matrix	= new wds_query(displayCol,rowCount);

	    for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
		{
			Vector formValues = (Vector)a_loadedForm.get(i);
			String strSSMKitId		= (String)formValues.get(0);
			String strStockNumber	= (String)formValues.get(1);
			String strStockDec		= (String)formValues.get(2);
			String strQty			= (String)formValues.get(3);
			String strShipWithout	= (String)formValues.get(4);
			String strStatus		= (String)formValues.get(5);
/******************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/04/2011
   PDS		:	97176
*/
			String strUnitCost		= (String)formValues.get(6);
			String strPrice			= (String)formValues.get(7);
			String strComponentId	= (String)formValues.get(8);
/* Ends
*/
			String readonlyFlag = "";
/************************************************************************************************/	
			if(strSnapshotIdFalg.equals("N"))
				readonlyFlag = "NO";
			else if( strSnapshotIdFalg.equals("Y") && strComponentId.equals(""))
				readonlyFlag = "NO";
			else			
				readonlyFlag = "YES";
				
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+i, strSSMKitId));
			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(8))+i, strComponentId));
			
			multiForm.add(lobjElement=new wds_srch_text(form1, false, "Stock Number", ((String)displayCol.get(1))+i ,strStockNumber, false, 30, "392", "515799034", "", ""));

			if(strMode.equals("VIEW") || readonlyFlag.equals("YES"))
			{
				lobjElement.setMoreAttrib("readonly=readonly style=\"background-color:#dfe6f5;color:gray;\"");				
			}
			/*else
			{
				lobjElement.setMoreAttrib("onchange=\"javaScript:setDesc('"+((String)displayCol.get(1))+i+"','shri');\"");				
			}
			*/
			
			if(strMode.equals("VIEW") || readonlyFlag.equals("YES"))
			{
				multiForm.add(lobjElement = new wds_text(form1, true, "Description", ((String)displayCol.get(2))+i,strStockDec, false, 45, 40));
				lobjElement.setNet47Compatible(false);
				lobjElement.setMoreAttrib("style=\"background-color:#dfe6f5;color:black;font-weight:bold;\"");
				
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(form1, true, "Description", ((String)displayCol.get(2))+i,strStockDec, false, 45, 40));
				lobjElement.setNet47Compatible(false);
			}

			multiForm.add(lobjElement = new wds_text(form1, false, "Quantity", ((String)displayCol.get(3))+i,strQty, false, 15, 10));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly style=\"background-color:#dfe6f5;color:gray;\"");
			}
/******************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/04/2011
   PDS		:	97176
*/			
			multiForm.add(lobjElement = new wds_text(form1, false, "Unit Cost", ((String)displayCol.get(6))+i,strUnitCost, false, 15, 10));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly style=\"background-color:#dfe6f5;color:gray;\"");
			}

			multiForm.add(lobjElement = new wds_text(form1, false, "Unit Price", ((String)displayCol.get(7))+i,strPrice, false, 15, 10));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly style=\"background-color:#dfe6f5;color:gray;\"");
			}

/* Ends
*/
/************************************************************************************************/
			multiForm.add(lobjElement = new wds_sel_query( form1, false, "Ship Without", ((String)displayCol.get(4))+i ,strShipWithout, false, l_shipwithout_lov));	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled style=\"background-color:#dfe6f5;color:gray;\"");
			}
			
		
			if(strStatus.equals(""))
				strStatus = "A";			

			multiForm.add(lobjElement = new wds_sel_query( form1, false, "Status", ((String)displayCol.get(5))+i ,strStatus, false, l_active_inactive_lov));	
			
			if(strMode.equals("VIEW"))
				lobjElement.setMoreAttrib("disabled style=\"background-color:#dfe6f5;color:gray;\"");


		}	
		
		if( curPage.parameterExists( "self"))
				multiForm.load_request( request);

		form2.render_all();		
		//form1.load_grid_values(l_new_matrix);
		
		
		
		
	    output.println("<div style='margin-left:3px;'>");
 	    output.println("<table border=0 style=\"width: 680\" ><tr><td>");
 	    output.println("<table border=0 style=\"height: 145;\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:165;\">");
	    multiForm.render_all(l_new_matrix, displayCol.size());
		output.println("</div>");
	    output.println("</td></tr></table>");
	    output.println("</td></tr></table>");
	    output.println("</div>");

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