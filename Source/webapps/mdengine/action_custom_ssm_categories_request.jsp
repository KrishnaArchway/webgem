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
	wds_oracle_sp   l_sp4			=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	
	try 
	{
		//setup the ajax framework
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/ajax_SSMCategory.js\" type=\"text/javascript\"></script>");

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
	//	output.println("    document.pstmain1.ACTION.value = strAction;");
	//	output.println("	processmain(this);");
			
		output.println("   var val		=	validateReqValues();");
		output.println("   var result	= 	val.split(\"~\");");		
		output.println("   if(result[0]=='false')");
		output.println("   {");		
		output.println("    var obj1 = eval(\"document.\"+result[1]);");
		output.println("    var obj2 = eval(\"document.\"+result[1]+\".options[\"+\"document.\"+result[1]+\".selectedIndex].text\");");
		output.println("	alert(\'Category Value must be entered for the Category \'+obj2);");
		output.println("    obj1.focus();");
		output.println("   }");
		output.println("   else");
		output.println("   {");
		output.println("    document.pstmain1.ACTION.value = strAction;");
		output.println("	processmain(this);");
		output.println("	}");
		
		output.println("}");
		output.println("}");


		output.println("function validateReqValues()");
		output.println("{");					
		output.println("	var strCatId = (document.pstmain1.FRMCOUNT.value).split(\"|\");");			
		output.println("	var strCatIdRequiredFlag = (document.pstmain1.CATREQFLAG.value).split(\"|\");");
		output.println("	var strCatIdValues;");

		output.println("	var strCat_Id;");
		output.println("	var strCat_Values;");
		output.println("	var strReturn=true+\"~\";");

		output.println("	for(var i=0;i<strCatId.length-1;i++)");
		output.println("	{");
		output.println("		var strDisplayFlag=\'\';");
		output.println("		var cnt = eval(\"document.pstf2_\"+i+\".NOROWS_\"+strCatId[i]);");
		output.println("		var count = cnt.value;");
		output.println("		for(var k=0;k<count;k++)");
		output.println("		{");
		output.println("			var obj1 = eval(\"document.f1_\"+i+\".CAT_ID_\"+strCatId[i]+\"_\"+k);");
		output.println("			strCat_Id = obj1.value;");
		output.println("			if(strCat_Id != '-null-')");
		output.println("			{");

		output.println("				for(var j=0;j<strCatIdRequiredFlag.length;j++)");
		output.println("				{");
		output.println("					strCatIdValues = strCatIdRequiredFlag[j].split(\"_\");");
		output.println("					if(strCatIdValues[0] == (strCat_Id))");
		output.println("					{");
		output.println("						strDisplayFlag = strCatIdValues[1];");
		output.println("					}");
		output.println("				}");
		output.println("				if(strDisplayFlag == \"Y\")");
		output.println("				{");
		output.println("					var obj2 = eval(\"document.f1_\"+i+\".CAT_VAL_\"+strCatId[i]+\"_\"+k);");
		output.println("					strCat_Values = obj2.value;");
		output.println("					if(strCat_Values == \'\' || strCat_Values == \'-null-\')");		
		output.println("					{");		
		output.println("						strReturn = false+\"~\"+obj1.form.name+\".\"+obj1.name;");
		output.println("						break;");	
		output.println("					};");	
		output.println("				}");			
		output.println("			}");			
		output.println("		}");			
		output.println("	}");
		output.println("    return strReturn;");			
		output.println("}");



		output.println(" function setValue(strVal) ");			
		output.println("{");
		output.println("document.pstmain1.MODULEID.value = strVal;");
		output.println("}");
		
		output.println(" function deleteRecord(strAction,id) ");			
		output.println("{");
		output.println("	document.pstmain1.DELETEID.value = id;");
		output.println("	document.pstmain1.ACTION.value = strAction;");
		output.println("	processmain(this);");
		output.println("}");
		
		output.println("function setSelectedValue(strObj) {");
		output.println("var obj = eval(\"document.pst\"+strObj.form.name);");
		output.println("var obj1 = eval(obj.name+\".\"+strObj.name);");		
		output.println("obj1.value = strObj.options[strObj.selectedIndex].text");
		output.println("}");

		output.println("function setChangedTextValue(strObj) {");
		output.println("var obj = eval(\"document.pst\"+strObj.form.name);");
		output.println("var obj1 = eval(obj.name+\".\"+strObj.name);");
		output.println("obj1.value = strObj.value;");
		output.println("}");

		output.println("function getCategory(obj,CatId)");
		output.println("{");
		output.println("	var strCatId;");
		output.println("	var strRequiredFlagValue;");
		output.println("	var strDisplayFlag;");
		output.println("	var strLabel = (obj.name).split(\"_\");");

		output.println("	strCatId = CatId;");
		output.println("	var strCatIdRequiredFlag = strCatId.split(\"|\");");
		output.println("	var strCatIdValues;");
		output.println("	for(var i=0;i<strCatIdRequiredFlag.length;i++)");
		output.println("	{");
		output.println("		strCatIdValues = strCatIdRequiredFlag[i].split(\"_\");");
		output.println("		if(strCatIdValues[0] == (obj.value))");
		output.println("		{");
		output.println("			strDisplayFlag = strCatIdValues[1];");
		output.println("		}");
		output.println("	}");

		output.println("	if(strDisplayFlag == \"Y\")");
		output.println("	{");
		output.println("		var objCatVal = eval(\"document.pst\"+obj.form.name);");
		output.println("		var objCatVal1 = eval(objCatVal.name+\".CAT_VAL_\"+strLabel[2]+\"_\"+strLabel[3]);");
		output.println("		objCatVal1.value = \"\";");

		output.println("		getCategoryValues(obj);");
		output.println("	}");
		output.println("	else");
		output.println("	{");		
		output.println("		var str = \"<input class='ro-value' readonly='readonly' type='TEXT' name='CAT_VAL_'+strLabel[2]+'_'+strLabel[3]  value='' size='15' maxlength='10' />\";");
		output.println("		document.getElementById(\"DIV_CAT_VAL_\"+strLabel[2]+\"_\"+strLabel[3]).innerHTML = str;");
		output.println("		var obj1 = eval(\"document.pst\"+obj.form.name);");
		output.println("		var obj2 = eval(obj1.name+\".CAT_VAL_\"+strLabel[2]+\"_\"+strLabel[3]);");
		output.println("		obj2.value = '';");

		output.println("	}");
		output.println("}");

		output.println("</script>");
			
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");

	 	if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	
		session.removeAttribute("CATGRPID");
		
		// print header

	    output.println("<div class=\"screen-description\">Categories</div>");	 	
	 	
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_ssm_categories_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();		
		mainForm.setM_form_width("650");
		mainForm.m_show_button=false;
		
		String		strClient				=	"";
		String		strSSM_NOM_ID 			=	"";		
		String		strModuleId				=	"";
		String		strMode					=	"";		
		String		strValueRequiredFlag	=	"";
		
		Map			v_Security_Data			=	new HashMap();	
		Map			v_Bubble_Help			=	new HashMap();	
		Map			l_Category_lov			=	null;
		
		Map			m_Cat_value_value		=	new HashMap();		
		Map			m_Cat_value_flag		=	new HashMap();		
		Map			m_Category_id			=	new HashMap();		
		Map			m_FormData				=	new HashMap();		
		
		Vector		l_Cat_Id_value_Id		=	new Vector();
		Vector		l_value_Id_value		=	new Vector();
		Vector		l_cat_group_lov			=	new Vector();		
		Vector		a_Category_load_form	=	new Vector();		
		Vector		l_screen_lov			=	new Vector ();
		Vector		displayCol				=	new Vector();
		Vector		valid_flag_lov			=	new Vector();


		displayCol.add("SSM_CAT_ID_");		
		displayCol.add("CAT_ID_");
		displayCol.add("CAT_VAL_");
		displayCol.add("DIV_CAT_VAL_");
		displayCol.add("VALID_FLAG_");

		valid_flag_lov.add(new wds_ro_pair ("Y", "Yes"));
		valid_flag_lov.add(new wds_ro_pair ("N", "No"));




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
	l_sp1.setString(strModuleId);		//1    	Module Id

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
		if( curPage.isDebug()) output.println( "<h3>Getting Category Group LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_CATEGORY.GROUPS_CATEGORY_LOV",5);
    	l_sp1.setString(strClient);  //1
		int l_iIdxCur1 = l_sp1.setOutCursor(); //2
		int l_iIdxCur2 = l_sp1.setOutCursor(); //3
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
	        wds_query l_sp1_query = l_sp1.getQuery(0,0,l_iIdxCur1);
	        wds_query l_sp2_query = l_sp1.getQuery(0,0,l_iIdxCur2);	        
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
				l_Category_lov			=	new HashMap();					
	        	l_cat_group_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	      		
				for( int j = 0; j < l_sp2_query.num_rows(); ++j)
	        	{
	      			if(l_sp2_query.col(j,0).getString().equals(l_sp1_query.col( i, 0).getString()))
					{
						l_Category_lov.put(l_sp2_query.col( j, 1).getString(), new wds_ro_pair(l_sp2_query.col( j, 1).getString(),l_sp2_query.col( j, 2).getString()));						
					}
	        	}
				if(l_Category_lov.size()>0)
				{
					m_Category_id.put(l_sp1_query.col( i, 0).getString(),l_Category_lov);
				}
				else
				{
					l_Category_lov.put("",new wds_ro_pair("",""));
					m_Category_id.put(l_sp1_query.col( i, 0).getString(),l_Category_lov);
				}	      		
			}
			for( int j = 0; j < l_sp2_query.num_rows(); ++j)
	        {				
				m_Cat_value_flag.put(l_sp2_query.col( j, 1).getString(),l_sp2_query.col( j, 3).getString());
				strValueRequiredFlag += l_sp2_query.col( j, 1).getString()+"_"+l_sp2_query.col( j, 3).getString()+"|";
				if(!l_sp2_query.col( j, 4).getString().equals(""))
				{
					l_Cat_Id_value_Id.add(new wds_ro_pair(l_sp2_query.col( j, 1).getString(),l_sp2_query.col( j, 4).getString()));
					l_value_Id_value.add(new wds_ro_pair(l_sp2_query.col( j, 4).getString(),l_sp2_query.col( j, 5).getString()));
				}
			}
		}
		
		Object[] o_cat_id = m_Cat_value_flag.keySet().toArray();

		for(int i=0;i<o_cat_id.length;i++)
		{			
			Vector v_temp  = new Vector();
			for(int j=0;j<l_Cat_Id_value_Id.size();j++)
			{
				wds_ro_pair obj_Cat_Id_Value_Id = (wds_ro_pair)l_Cat_Id_value_Id.get(j);					
				if(o_cat_id[i].equals(obj_Cat_Id_Value_Id.first()))				
				{	
					for(int k=0; k < l_value_Id_value.size(); k++)
					{	
						wds_ro_pair obj_value_Id_value = (wds_ro_pair)l_value_Id_value.get(k);						
						if(obj_Cat_Id_Value_Id.second().equals(obj_value_Id_value.first()))
						{	
							v_temp.add(new wds_ro_pair(obj_value_Id_value.first(),obj_value_Id_value.second()));								
						}
						
					} //Loop of k ends
				}
			}//Loop of j ends
			m_Cat_value_value.put(o_cat_id[i],v_temp);
		}//Loop of i ends

		
//============================================================================================
//Form Loadong
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");	
		l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_CATEGORY.LOAD_FORM",5,false);
		l_sp3.setString(strClient);  //1
		l_sp3.setInt(Integer.parseInt(strSSM_NOM_ID));	//2    	SSM_NOM_ID
		int l_iIdxCur4 = l_sp3.setOutCursor();			//3    	REF_CURSOR
		l_sp3.setOutString();							//4		ERROR_CODE
		l_sp3.setOutString();							//5		ERROR_MSG
		l_sp3.execute();

		String errorCode3	= l_sp3.getOutString(4);
		String errorMsg3	= l_sp3.getOutString(5);
			
		wds_query l_sp1_query = l_sp3.getQuery();

	    for( int i = 0; i < l_sp1_query.num_rows(); ++i)
		{
			Vector	l_Category_load_form	=	new Vector();
			l_Category_load_form.add(l_sp1_query.col( i, 0).getString());
			l_Category_load_form.add(l_sp1_query.col( i, 1).getString());
			l_Category_load_form.add(l_sp1_query.col( i, 2).getString());
			l_Category_load_form.add(l_sp1_query.col( i, 3).getString());
			l_Category_load_form.add(l_sp1_query.col( i, 4).getString());
			
			a_Category_load_form.add(l_Category_load_form);
		}
		
		 l_sp3.closeStmt();
//============================================================================================	
	String sqlQuery = "SELECT DECODE((SELECT ssm_snapshot_id FROM ssm_nomenclature"										+" WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'),null,0,CNT) FROM (SELECT COUNT(*) "					+ "	CNT FROM ((SELECT N.category_id, N.category_value," 
					+"N.display_sequence, N.valid_flag FROM SSM_CATEGORY N  WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID
					+"' MINUS SELECT S.category_id, S.category_value, S.display_sequence, S.valid_flag FROM SSM_CATEGORY S"
					+" WHERE S.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature  WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"'))"
					+" UNION"
					+" (SELECT S.category_id, S.category_value, S.display_sequence, S.valid_flag FROM SSM_CATEGORY S"
					+" WHERE S.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"') MINUS "
					+" SELECT N.category_id, N.category_value, N.display_sequence, N.valid_flag FROM SSM_CATEGORY N WHERE N.ssm_nomenclature_id = '"+strSSM_NOM_ID+"')))";
	
	//System.out.println("sqlQuery =====> " + sqlQuery);	
	String strChangedValueCount = l_db.db().selectValueString(sqlQuery);
	

															 

//============================================================================================		
		output.println("<table class='specialProjectOuterTable' style='width:650px'><tr><td>");
		wds_form formMain = multiForm.push_form("main1");
		wds_element lobjElement =	null;	
		wds_element lobjElement2 =	null;	
		
		if(v_Security_Data.get("CLIENT").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(formMain, false, "Client", "Client1",(String)session.getAttribute("CLIENTNAME"), false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(formMain, true, "Client", "Client1",(String)session.getAttribute("CLIENTNAME"), false, 45, 40));
				lobjElement.setNet47Compatible(false);
			}


		}
		else
		{
			multiForm.add(new wds_hidden(formMain, "CLIENT", (String)session.getAttribute("CLIENTNAME")));
		}
		
		if(v_Security_Data.get("SKU").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(formMain, false, "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;SKU#", "OPERAND_1",(String)session.getAttribute("SKU"), false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(formMain, true, "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;SKU#", "OPERAND_1",(String)session.getAttribute("SKU"), false, 45, 40));
				lobjElement.setNet47Compatible(false);
			}


		}
		else
		{
			multiForm.add(new wds_hidden(formMain, "OPERAND_1", (String)session.getAttribute("SKU")));
		}
		
		
		multiForm.add( new wds_hidden(formMain, "MODULEID", strModuleId));		
		multiForm.add( new wds_hidden(formMain, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add( new wds_hidden(formMain, "CLIENT_ID", strClient));				
		multiForm.add( new wds_hidden(formMain, "ACTION",""));	
		multiForm.add( new wds_hidden(formMain, "DELETEID",""));	
		multiForm.add(new wds_hidden(formMain, "MODE", strMode));
		String CatId = "";
		for(int m1=0;m1<l_cat_group_lov.size();m1++)
		{
			
			wds_ro_pair groupId				=	(wds_ro_pair)l_cat_group_lov.get(m1);
			CatId += groupId.first() + "|";
		}
		multiForm.add( new wds_hidden(formMain, "FRMCOUNT",CatId));	
		multiForm.add( new wds_hidden(formMain, "CATREQFLAG",strValueRequiredFlag));	
		
		formMain.m_table_class = "";
		formMain.render_all();		
		output.println("</td>");

		output.println("<td align=\"right\" valign=\"bottom\">");
			output.println("<table align='right'><tr><td class=\"adjacent-form-label-cell\"  colspan=\"5\">");
				output.println("<script type=\"text/javascript\" src=\"csjs/wz_tooltip.js\"></script>");
				output.println("<SPAN width=\"780\" align=\"right\" onmouseover=\"Tip('<div style=&quot;width:400px&quot;>"+v_Bubble_Help.get("CATEGORY_GROUPING").toString()+"</div>')\" onmouseout=\"UnTip()\"><img border=\"0\" src=\"images/help.gif\"> </SPAN>");

			if(Integer.parseInt(strChangedValueCount) > 0 && !strMode.equals("VIEW"))
			output.println("<br><label style=\"background-color:yellow;\">&nbsp;&nbsp;Category/Values Changed&nbsp;&nbsp;</label>");			
		
			output.println("</td></tr></table>");		
		
		output.println("</td></tr></table>");

		for(int idx=0;idx<l_cat_group_lov.size();idx++)
		{
			wds_ro_pair	objCatGroup	=	(wds_ro_pair)l_cat_group_lov.get(idx);
			Vector	v_data			=	new Vector();

			for(int idx1 = 0; idx1 < a_Category_load_form.size(); idx1++)
			{
				Vector	l_Category_loaded_form	=	(Vector)a_Category_load_form.get(idx1);
				if(objCatGroup.first().equals(l_Category_loaded_form.get(1)))
				{
					Vector	v_form_data	=	new Vector();
					v_form_data.add(l_Category_loaded_form.get(0));
					v_form_data.add(l_Category_loaded_form.get(2));
					v_form_data.add(l_Category_loaded_form.get(3));
					v_form_data.add(l_Category_loaded_form.get(4));
					v_data.add(v_form_data);
				}
			}
			m_FormData.put(objCatGroup.first(),v_data);
		}

		session.setAttribute("CATGRPID",l_cat_group_lov);
		

		



		for(int m=0;m<l_cat_group_lov.size();m++)
		//for(int m=0;m<5;m++)
		{
			
			wds_ro_pair groupId				=	(wds_ro_pair)l_cat_group_lov.get(m);
			
			Map		l_cat					=	(HashMap)m_Category_id.get(groupId.first());	
			Object[]  a_cat_id				=	l_cat.keySet().toArray();		
			Vector	l_cat_lov				=	new Vector();
			
			Vector	l_cat_lov_id			=	new Vector();
			Vector	l_cat_lov_Value			=	new Vector();			
			Map		m_cat_lov				= new HashMap();
			for(int idx=0;idx < a_cat_id.length;idx++ )
			{
				wds_ro_pair obj1	=	(wds_ro_pair)l_cat.get(a_cat_id[idx]);
				m_cat_lov.put(obj1.second(),obj1.first());
				l_cat_lov_Value.add(idx,obj1.second());					
			}	
			Collections.sort(l_cat_lov_Value);
			for(int idx1=0;idx1 < l_cat_lov_Value.size();idx1++ )
			{

				l_cat_lov.add(new wds_ro_pair(m_cat_lov.get(l_cat_lov_Value.get(idx1)).toString(),l_cat_lov_Value.get(idx1).toString()));
			}
		
				

			Vector	l_Category_loaded_form	=	(Vector)m_FormData.get(groupId.first());

			String	strSmmCatId				=	"";
			String	strCatId				=	"";
			String	strCatValue				=	"";
			String	strCatValueFlag			=	"";
			String	strValidFlag			=	"";
			
			int		rowCount				=	l_Category_loaded_form.size();	
			
			if(rowCount	==	0)
				rowCount	=	5;
			else
				rowCount = ((5-(rowCount%5))>0?((5-(rowCount%5))+rowCount):rowCount+5);
			

			
			
			output.println("<table class='specialProjectOuterTable' style='width:650px'><tr><td>");
			wds_form form2 = multiForm.push_form("f2_"+m);
			wds_element lobjElement1 =	null;	
			
			if(v_Security_Data.get("CATEGORY_GROUPING").equals("Y"))
			{
				if(strMode.equals("VIEW"))
				{
					multiForm.add(lobjElement1 = new wds_text(form2, false, "Category Grouping", "CATGROUPDESC_"+groupId.first(),groupId.second(), false, 40, 40));
					lobjElement1.setMoreAttrib("readonly=readonly class=\"view-value\"");
				}
				else
				{
					multiForm.add(lobjElement1 = new wds_text(form2, true, "Category Grouping", "CATGROUPDESC_"+groupId.first(),groupId.second(), false, 40, 40));
					lobjElement1.setNet47Compatible(false);
				}

			}
			else
			{
				multiForm.add( new wds_hidden(formMain, "CATGROUPDESC_"+groupId.first(),groupId.second()));	
			}
			

			multiForm.add( new wds_hidden(formMain, "NOROWS_"+groupId.first(),String.valueOf(rowCount)));	
			multiForm.add( new wds_hidden(formMain, "checkCond_"+groupId.first(),""));	
			

			form2.m_table_class = "";
						
			wds_form form1 = multiForm.push_form("f1_"+m);
			
			wds_query l_new_matrix	= new wds_query(displayCol,rowCount);

			for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
			{
				if(i < l_Category_loaded_form.size() && l_Category_loaded_form.size()>0)
				{
					Vector	v_form_data		=	(Vector)l_Category_loaded_form.get(i);
					
					strSmmCatId				=	(String)v_form_data.get(0);
					strCatId				=	(String)v_form_data.get(1);
					strCatValue				=	(String)v_form_data.get(2);
					strValidFlag			=	(String)v_form_data.get(3);
				}
				else
				{
					strSmmCatId				=	"";
					strCatId				=	"";
					strCatValue				=	"";
					strValidFlag			=	"Y";
				}
				
			
				multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+groupId.first()+"_"+i, strSmmCatId));
								
				multiForm.add(lobjElement2 = new wds_sel_query( form1, false, "Category", ((String)displayCol.get(1))+groupId.first()+"_"+i,strCatId, false, l_cat_lov));	
				if(strMode.equals("VIEW"))
				{
					lobjElement2.setMoreAttrib("disabled class=\"ro-value\"");
				}
				else
				{
					lobjElement2.setMoreAttrib( " onChange=\"getCategory(this,'"+strValueRequiredFlag+"');\" ");
				}
				
				multiForm.add( new wds_hidden(form1, ((String)displayCol.get(2))+groupId.first()+"_"+i, strCatValue));	
					
				wds_div protype = new wds_div(form1, false, "Category Value", ((String)displayCol.get(3))+groupId.first()+"_"+i, "", false, ((String)displayCol.get(3))+groupId.first()+"_"+i); 			
				
				String disableText	=	"class=\"ro-value\" disabled";
				String strOptionCatValue = "";

				if(!strCatId.equals("") && (m_Cat_value_flag.get(strCatId)).equals("Y"))
				{
					Vector v_cat_Value = new Vector();
					v_cat_Value = 	(Vector)m_Cat_value_value.get(strCatId);
					for( int j = 0; j < v_cat_Value.size(); ++j)
					{		
						wds_ro_pair		obj_Cat_Val	=	(wds_ro_pair)v_cat_Value.get(j);
						if(strCatValue.equals(obj_Cat_Val.second()))
							strOptionCatValue += "<option selected value=\""+obj_Cat_Val.first()+"\">"+obj_Cat_Val.second()+"</option>";
						else
							strOptionCatValue += "<option value=\""+obj_Cat_Val.first()+"\">"+obj_Cat_Val.second()+"</option>";
					}	
					
					if((m_Cat_value_flag.get(strCatId)).equals("Y"))
					{
						if(strOptionCatValue.equals(""))
							disableText = "style=\"white-space: no-wrap;background-color:white;font-weight:normal;padding:0px 4px 0px 4px;margin-right:15px;width:105\"";
						else
							disableText = "style=\"white-space: no-wrap;background-color:white;font-weight:normal;padding:0px 4px 0px 4px;margin-right:15px;width:105;\"";						
					}					
				}

				
					
				if(!strOptionCatValue.equals(""))
				{
					String strSelect = "<select  id=\""+((String)displayCol.get(2))+groupId.first()+"_"+i+"\" name=\""+((String)displayCol.get(2))+groupId.first()+"_"+i+"\" onChange=\"setSelectedValue(this)\">"+strOptionCatValue+"</select>";					
					protype.setContent(strSelect);	
				}
				else
				{
					protype.setContent("<input "+disableText+"  type=\"TEXT\" id=\""+((String)displayCol.get(2))+groupId.first()+"_"+i+"\" name=\""+((String)displayCol.get(2))+groupId.first()+"_"+i+"\" value=\""+strCatValue+"\" size=\"15\" maxlength=\"15\" onBlur=\"setChangedTextValue(this)\" />");
				}


				multiForm.add(protype); 	
					
				String strClass = "";
				
			/*	if(strSmmCatId.equals("") || strMode.equals("VIEW"))
					strClass = "class=\"form-button\" disabled";
				else
					strClass = "class=\"form-button\"";
			

				
				multiForm.add(lobjElement2 = new wds_button(form1, "Remove", "REMOVE_"+groupId.first()+"_"+i,"Remove",strClass, true,"deleteRecord('REMOVE','"+strSmmCatId+"')",true));
				*/

				multiForm.add(lobjElement2 = new wds_sel_query( form1, false, "Valid", ((String)displayCol.get(4))+groupId.first()+"_"+i,strValidFlag, false, valid_flag_lov));	
				if(strMode.equals("VIEW"))
				{
					lobjElement2.setMoreAttrib("disabled class=\"ro-value\"");
				}
	
			}			
//*********************************************************************************************			
			
			if( curPage.parameterExists( "self"))
				multiForm.load_request( request);
			
			
			form2.render_all();		
			//form1.load_grid_values(l_new_matrix);

			output.println("<div style='margin-left:3px;'>");
			output.println("<table border=0 style=\"width: 630\" ><tr><td>");
			output.println("<table border=0 style=\"height: 130;\" ><tr><td>");
			output.println("<div class=\"four-to-five-cols-box\" style=\"height:160;\">");
			multiForm.render_all(l_new_matrix, displayCol.size());
			output.println("</div>");
			output.println("</td></tr></table>");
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
						output.println("<input  class=\"form-button\" type=\"button\" name=\"MOREVALUES\" value=\"   More Values   \" disabled onclick=\"validateForm(this.name);\">");
					else
						output.println("<input  class=\"form-button\" type=\"button\" name=\"MOREVALUES\" value=\"   More Values   \" onclick=\"validateForm(this.name);\">");
					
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

		}

	//	output.println("<table style=\"width: 850;\" ><tr><td width=\"370\" valign=\"top\">");
	//	output.println("<table align=\"center\"><tr>");

/*******************************************************************************************************************/		
/*	for(int mm=0;mm<l_cat_group_lov.size();mm++)		
	{
		String	strSmmCatId				=	"";
		String	strCatId				=	"";
		String	strCatValue				=	"";

		wds_ro_pair groupId				=	(wds_ro_pair)l_cat_group_lov.get(mm);			
		Vector	l_Category_loaded_form	=	(Vector)m_FormData.get(groupId.first());
		int		rowCount				=	l_Category_loaded_form.size();				
		
		if(rowCount	==	0)
			rowCount	=	5;
		else
			rowCount = ((5-(rowCount%5))>0?((5-(rowCount%5))+rowCount):rowCount+5);
			
		wds_query l_new_matrix	= new wds_query(displayCol,rowCount);
		for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
			{
				if(i < l_Category_loaded_form.size() && l_Category_loaded_form.size()>0)
				{
					Vector	v_form_data		=	(Vector)l_Category_loaded_form.get(i);
					
					strSmmCatId				=	(String)v_form_data.get(0);
					strCatId				=	(String)v_form_data.get(1);
					strCatValue				=	(String)v_form_data.get(2);

				}
				else
				{
					strSmmCatId				=	"";
					strCatId				=	"";
					strCatValue				=	"";				
				}
				
				
				String strOptionCatValue = "";				
				if(!strCatId.equals(""))
				{
					Vector v_cat_Value = new Vector();
					v_cat_Value = 	(Vector)m_Cat_value_value.get(strCatId);
					for( int j = 0; j < v_cat_Value.size(); ++j)
					{		
						wds_ro_pair		obj_Cat_Val	=	(wds_ro_pair)v_cat_Value.get(j);						
						strOptionCatValue = obj_Cat_Val.second();					
					}					
				}
				if(!strOptionCatValue.equals(""))
				{
					output.println("<script>");						
					output.println("document.pstf1_"+mm+"."+((String)displayCol.get(2))+groupId.first()+"_"+i+".value = document.f1_"+mm+"."+((String)displayCol.get(2))+groupId.first()+"_"+i+".options[document.f1_"+mm+"."+((String)displayCol.get(2))+groupId.first()+"_"+i+".selectedIndex].text;");	
					output.println("</script>");
				}
				else
				{
					output.println("<script>");
					output.println("document.pstf1_"+mm+"."+((String)displayCol.get(2))+groupId.first()+"_"+i+".value = document.f1_"+mm+"."+((String)displayCol.get(2))+groupId.first()+"_"+i+".value;");
					output.println("</script>");
				}	
			}
	}
	*/
/*******************************************************************************************************************/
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
			document.pstmain1.action = "action_custom_ssm_search_request.jsp";
			document.pstmain1.submit(); 
	}	

</script>