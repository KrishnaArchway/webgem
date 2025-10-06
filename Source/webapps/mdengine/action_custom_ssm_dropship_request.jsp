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
		output.println("<script src=\"csjs/ajax_SSMDropShip.js\" type=\"text/javascript\"></script>");

		
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");	
		
			
		output.println("function validateForm(actionName) {");	
		output.println("if(actionName == 'EXIT')");
		output.println("{");
		output.println(" processExit(); ");	
		output.println("}");
		output.println("else");
		output.println("{");
		output.println("document.pstf1.ACTION.value = actionName;");


		output.println("var norows = document.pstf1.NOOFROWS.value;");
		output.println("for(var i=0;i<norows;i++) ");
		output.println("{");
		output.println("	var vCompany	= eval(\"document.f2.SSM_VENDORCOMPANY_\"+i+\".value\");");
		output.println("	var vSku		= eval(\"document.f2.SSM_VENDORSKU_\"+i+\".value\");");
		output.println("	var vRank		= eval(\"document.f2.SSM_RANK_\"+i+\".value\");");
		output.println("	var vStatus		= eval(\"document.f2.SSM_STATUS_\"+i+\".value\");");

		output.println("	var vCountry	= eval(\"document.f2.SSM_COUNTRY_\"+i+\".value\");");
		output.println("	var vState		= eval(\"document.f2.SSM_ST_\"+i+\".value\");");
		
		output.println("	if(vCountry != \"-null-\" && vState == \"-null-\")");
		output.println("	{");
		output.println("		alert('Please select State');");
		output.println("		eval(\"document.f2.SSM_ST_\"+i+\".focus()\");");
		output.println("		return false;");
		output.println("	}");
		
		output.println("	if(vCompany == \"-null-\" && (vSku!=\"\" || vRank!=\"\"))");
		output.println("	{");
		output.println("		alert('Please select Vendor Company');");
		output.println("		eval(\"document.f2.SSM_VENDORCOMPANY_\"+i+\".focus()\");");
		output.println("		return false;");
		output.println("	}");
		
		output.println("	else if(vCompany != \"-null-\" && vRank ==\"\")");
		output.println("	{");
		output.println("		alert('Please enter Rank');");
		output.println("		eval(\"document.f2.SSM_RANK_\"+i+\".focus()\");");
		output.println("		return false;");
		output.println("	}");
		
		/*output.println("	else if(vCompany != \"-null-\" && (vSku == \"\" && vRank !=\"\"))");
		output.println("	{");
		output.println("		alert('Please enter Vendor SKU');");
		output.println("		eval(\"document.f2.SSM_VENDORSKU_\"+i+\".focus()\");");
		output.println("		return false;");
		output.println("	}		");
		*/
		output.println("}");

		output.println("for(i=0;i<norows;i++) ");
		output.println("{");
		output.println("	var vCompany	= eval(\"document.f2.SSM_VENDORCOMPANY_\"+i+\".value\");");
		output.println("	var vSku		= eval(\"document.f2.SSM_VENDORSKU_\"+i+\".value\");");
		output.println("	var vRank		= eval(\"document.f2.SSM_RANK_\"+i+\".value\");");
		output.println("	var vStatus		= eval(\"document.f2.SSM_STATUS_\"+i+\".value\");");
			
		output.println("	for(j=0;j<norows;j++) ");
		output.println("	{");
		output.println("		var vRank1		= eval(\"document.f2.SSM_RANK_\"+j+\".value\");");
		output.println("		var vStatus1	= eval(\"document.f2.SSM_STATUS_\"+j+\".value\");");
		output.println("		/*alert('vStatus : '+vStatus);	");
		output.println("		alert('vStatus1 : '+vStatus1);	");
		output.println("		*/");
		output.println("		if(j!=i)");
		output.println("		{");
		output.println("			if((trim(vRank1) == trim(vRank) && vStatus1 == vStatus) &&(vRank1 != \"\" && vRank!=\"\" && vStatus1 !=\"\" && vStatus !=\"\") && (vStatus1 !=\"I\" && vStatus != \"I\"))");
		output.println("			{");
		output.println("				alert('Entered Rank already exist.');");
		output.println("				eval(\"document.f2.SSM_RANK_\"+j+\".focus()\");");
		output.println("				return false;");

		output.println("			}");
		output.println("		}");
		output.println("	}");
		output.println("}");


		output.println(" processmain(this); ");			
		output.println("}");
		output.println("}");

		output.println("function trim(str)");
		output.println("{");
		output.println("	while (str.substring(0,1) == ' ') // check for white spaces from beginning");
		output.println("	{");
		output.println("		str = str.substring(1, str.length);");
		output.println("	}");
		output.println("	while (str.substring(str.length-1, str.length) == ' ') // check white space from end");
		output.println("	{");
		output.println("		str = str.substring(0,str.length-1);");
		output.println("	}");
		output.println("   return str;");
		output.println("}");

		output.println(" function setValue(strVal) ");			
		output.println("{");
		output.println("document.pstf1.MODULEID.value = strVal;");
		output.println("}");
		
		output.println(" function getState(obj) ");			
		output.println("{");		
		output.println("	var strLabel		= (obj.name).split(\"_\");");		
		output.println("		getStateList(obj);");
		output.println("}");
		
		output.println("function setSelectedStateValue(strObj) {");
		output.println("var state_index = (strObj.name).split(\"_\");");
		output.println("var obj = eval(\"document.pst\"+strObj.form.name);");

		output.println("var obj1 = eval(obj.name+\".SSM_STATE_\"+state_index[2]);");		
		output.println("obj1.value = strObj.options[strObj.selectedIndex].value;");
//		output.println("alert(obj1.value);");		
		output.println("}");

		
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================

		wds_xml_parm_page	curPage		=	new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    		l_db = new mde_custom_page (curPage, output);
	 	
/*		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>"); // print header	 	
			output.println("<div class=\"screen-description\">Dropship</div>");	
*/
		output.println("<div class=\"screen-description\">Dropship</div>");	 	
	 	output.println("<table class='specialProjectOuterTable' style='width:500px'><tr><td>");
	    
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_ssm_dropship_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();		
		mainForm.setM_form_width("200");
		mainForm.m_show_button=false;
		
    
    	
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		String[]	lstrArrOperands			=	new String[4];	
		String[]	lstrChangedValues		=	new String[2];	

		Vector		l_vendor_lov			=	new Vector ();
		Vector		l_screen_lov			=	new Vector ();

		Map		v_Security_Data				=	new HashMap();
		Map		v_Bubble_Help				=	new HashMap();

/*Start : Added by Shrinivas for PDS 97176 */	
	
		

/*Ends : Added by Shrinivas for PDS 97176 */
		//=================== Getting Client =============================
		
		String		user_id					=	"";
		String		l_client				=	"";
		String		strSSM_NOM_ID			=	"";
		String		strClient				=	"";
		String		strModuleId				=	"";
		String		strMode					=	"";
		
		user_id								=	curPage.session().getValue("USER_ID");			
		l_client							=	curPage.session().getValue( "CLIENT");

		strClient							=	curPage.getParameterString("CLIENT_ID");
		strSSM_NOM_ID						=	curPage.getParameterString("SSM_NOM_ID");
		strModuleId							=	curPage.getParameterString("MODULEID");
		strMode								=	curPage.getParameterString("MODE");

		l_screen_lov						=	(Vector)session.getAttribute("SCREENLOV");
		String		strSsmStatus			=	(String)session.getAttribute("SSM_STATUS");
		

/************************************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 06/30/2011
   PDS		:	97176
*/
	
		Vector		displayCol				=	new Vector();
		Vector		l_active_inactive_lov	=	new Vector ();
		Vector		l_job_number_lov		=	new Vector ();
		Vector		l_Country_lov 			=	new Vector ();

		ArrayList	a_State_lov 			=	new ArrayList ();
		ArrayList	a_loadedForm			=	new ArrayList ();

		displayCol.add("SSM_DROPSHIP_ID_");
		displayCol.add("SSM_JOBNUMBER_");
		displayCol.add("SSM_COUNTRY_");
		displayCol.add("SSM_STATE_");
		displayCol.add("SSM_VENDORCOMPANY_");
		displayCol.add("SSM_VENDORSKU_");
		displayCol.add("SSM_RANK_");
		displayCol.add("SSM_STATUS_");
		displayCol.add("DIV_STATE_");

		l_active_inactive_lov.add(new wds_ro_pair ("A", "Active"));
		l_active_inactive_lov.add(new wds_ro_pair ("I", "Inactive"));
		
	//===============================================================================================	
	//Job Number LOV	
	//===============================================================================================	
		if( curPage.isDebug()) output.println( "<h3>Getting JOB_NUMBER_LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_DROPSHIP.JOB_NUMBER_LOV",4);
    	l_sp1.setString(strClient);
    	int l_iIdxCur_1 = l_sp1.setOutCursor(); //2
    	l_sp1.setOutString();		//3
		l_sp1.setOutString();       //4
    	l_sp1.execute();

		String errorCode_1	= l_sp1.getOutString(3);
	 	String errorMsg_1	= l_sp1.getOutString(4);
		
		if(errorCode_1 != null && !errorCode_1.equals("0")) 
		{
			throw new Exception(errorMsg_1);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_job_number_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Job# LOV", l_job_number_lov );
		}

	//===============================================================================================	
	

	//===============================================================================================	
	//Vendor LOV
	//===============================================================================================	
		if( curPage.isDebug()) output.println( "<h3>Getting VENDOR_LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_DROPSHIP.VENDOR_LOV",4);
    	l_sp1.setString(strClient);
    	int l_iIdxCur_2 = l_sp1.setOutCursor(); //2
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
	            l_vendor_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()+" - "+l_sp1_query.col( i, 2).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Vendor LOV", l_vendor_lov );
		}
	//===============================================================================================
	//Country LOV
	//===============================================================================================
		if( curPage.isDebug()) output.println( "<h3>Getting VENDOR_LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_DROPSHIP.COUNTRY_LOV",3);
    	int l_iIdxCur_3 = l_sp1.setOutCursor(); //1
    	l_sp1.setOutString();		//2
		l_sp1.setOutString();       //3
    	l_sp1.execute();

		String errorCode_3	= l_sp1.getOutString(2);
	 	String errorMsg_3	= l_sp1.getOutString(3);
		
		if(errorCode_3 != null && !errorCode_3.equals("0")) 
		{
			throw new Exception(errorMsg_3);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_Country_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Country LOV", l_Country_lov );
		}
		
	//===============================================================================================
	//State LOV
	//===============================================================================================
	
	String strStateSql = "SELECT s.state_id, s.state_name, s.country_name FROM state s order by s.state_name";

	wds_query l_state_query = l_db.db().select(strStateSql);		
	System.out.println("No of Rows : " +l_state_query.num_rows());

	if(l_state_query.num_rows() > 0)
	{
		for( int i = 0; i < l_state_query.num_rows(); i++)
		{						
			Vector v_State_List = new Vector();
			v_State_List.add(l_state_query.col( i, 0).getString());				
			v_State_List.add(l_state_query.col( i, 1).getString());				
			v_State_List.add(l_state_query.col( i, 2).getString());		
			a_State_lov.add(v_State_List);
		}	
	}
	

/* Ends
*/
/************************************************************************************************/
	//============================================================================================
	//Getting Security Data depending on the Module Id.
	//============================================================================================
	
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
	//LOAD FORM Data
	//============================================================================================
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
		
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_DROPSHIP.LOAD_FORM",5,false);
		l_sp2.setString(strClient);				//1    	Client		
		l_sp2.setString(strSSM_NOM_ID);			//2    	SSM_NOM_ID		
		int l_iIdxCur5 = l_sp2.setOutCursor();	//3    	REF_CURSOR
		l_sp2.setOutString();					//4		ERROR_CODE
		l_sp2.setOutString();					//5		ERROR_MSG
		l_sp2.execute();

		String errorCode5	= l_sp2.getOutString(4);
		String errorMsg5	= l_sp2.getOutString(5);
			
		wds_query l_sp1_query = l_sp2.getQuery();

		for( int i = 0; i < l_sp1_query.num_rows(); ++i)
		{
			Vector	l_loadFormValues	=	new Vector();
			l_loadFormValues.add(l_sp1_query.col( i, 0).getString()); //DropShip_Id
			l_loadFormValues.add(l_sp1_query.col( i, 1).getString());//JobNumber_ID
			l_loadFormValues.add(l_sp1_query.col( i, 2).getString()); //State_id
			l_loadFormValues.add(l_sp1_query.col( i, 3).getString());//Vendor_id
			l_loadFormValues.add(l_sp1_query.col( i, 4).getString());//Vendor_SKU
			l_loadFormValues.add(l_sp1_query.col( i, 5).getString());//priority
			l_loadFormValues.add(l_sp1_query.col( i, 6).getString());//Status
			l_loadFormValues.add(l_sp1_query.col( i, 7).getString()); //Country
			a_loadedForm.add(l_loadFormValues);
		}

	//============================================================================================	
	//Check for data change with orignal value	
	//============================================================================================	
	String sqlQuery = "SELECT\n" +
					"             DI.business_partner_id \"Vendor ID\",\n" + 
					"             DI.bp_stock_number     \"Vendor SKU\"\n" + 
					"        FROM ssm_nomenclature   N,\n" + 
					"             business_partner   BP,\n" + 
					"             ssm_dropship_items DI,\n" + 
					"             client             c\n" + 
					"       WHERE DI.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')\n" + 
					"         AND DI.business_partner_id = BP.business_partner_id\n" + 
					"         AND N.Client = C.CLIENT\n" + 
					"         AND N.SSM_NOMENCLATURE_ID = DI.ssm_nomenclature_id\n" + 
					"         AND N.Client = (SELECT client FROM ssm_nomenclature ss WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')";
	
	
	wds_query l_changedValue_query = l_db.db().select(sqlQuery);		

	if(l_changedValue_query.num_rows() > 0)
	{
		for( int i = 0; i < l_changedValue_query.num_cols(); ++i)
		{						
			lstrChangedValues[i]	=	l_changedValue_query.col( 0, i).getString();				
		}	
	}
	else
	{
		for( int i = 0; i < l_changedValue_query.num_cols(); ++i)
		{						
			lstrChangedValues[i]	=	"XX";				
		}	
	}
	
//============================================================================================	
		
		String		l_value_changed 	= 	"Data Changed";
		String		l_class				=	"class=\"help-button\" ";		
		
		wds_form l_form =  multiForm.push_form("f1");	
		l_form.setM_form_width("650");

		wds_element lobjElement 		=	null;	
		wds_button l_button				=	null;
		
		if(v_Security_Data.get("CLIENT").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(l_form, false, "Client", "CLIENT",(String)session.getAttribute("CLIENTNAME"), false, 45,40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(l_form, true, "Client", "CLIENT",(String)session.getAttribute("CLIENTNAME"), false, 45,40));
				lobjElement.setNet47Compatible(false);
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "CLIENT", (String)session.getAttribute("CLIENTNAME")));
		}
	
		if(v_Security_Data.get("SKU").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
//				(String)session.getAttribute("SKU")
				multiForm.add(lobjElement = new wds_text(l_form, false, "SKU#", "SKUNUMBER",(String)session.getAttribute("SKU"), false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(l_form, true, "SKU#", "SKUNUMBER",(String)session.getAttribute("SKU"), false, 45, 40));
				lobjElement.setNet47Compatible(false);	
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "SKUNUMBER", (String)session.getAttribute("SKU")));
		}

		multiForm.add(new wds_hidden(l_form, "CLIENT_ID", strClient));
		multiForm.add(new wds_hidden(l_form, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add(new wds_hidden(l_form, "ACTION", ""));		
		multiForm.add(new wds_hidden(l_form, "MODULEID", strModuleId));		
		multiForm.add(new wds_hidden(l_form, "MODE", strMode));		
		multiForm.add( new wds_hidden(l_form, "NOOFROWS", String.valueOf(a_loadedForm.size())));		
		multiForm.add( new wds_hidden(l_form, "DELETEID",""));	

		l_form.m_table_class = "";			

		wds_form form1 = multiForm.push_form("f2");
		
		int rowCount = a_loadedForm.size();
		wds_query l_new_matrix	= new wds_query(displayCol,rowCount);
		
	    for(int i = 0; i < (l_new_matrix.num_rows()); ++i) 
		{
			Vector formValues			=	(Vector)a_loadedForm.get(i);

			String strDropshipId		=	(String)formValues.get(0);
			String strJobNumber			=	(String)formValues.get(1);
			String strState				=	(String)formValues.get(2);			
			String strVendorCompany		=	(String)formValues.get(3);
			String strVendorSku			=	(String)formValues.get(4);
			String strRank				=	(String)formValues.get(5);
			String strStatus			=	(String)formValues.get(6);
			String strCountry			=	(String)formValues.get(7);
			

			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(0))+i, strDropshipId));
			
			multiForm.add(lobjElement=new wds_sel_query(form1, false, "Job Number", ((String)displayCol.get(1))+i ,strJobNumber, false, l_job_number_lov));
			
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			
			
			multiForm.add(lobjElement = new wds_sel_query(form1, false, "Country", ((String)displayCol.get(2))+i,strCountry, false, l_Country_lov));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			else
			{
				lobjElement.setMoreAttrib( " onChange=\"getState(this);\" ");
			}
			
			
			
/*
			multiForm.add(lobjElement = new wds_sel_query(form1, false, "State", ((String)displayCol.get(3))+i,strState, false,l_State_lov));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
*/			
			
			
			wds_div protype			=	new wds_div(form1, false, "State", "DIV_STATE_"+i, "", false, "DIV_STATE_"+i); 		
			String disableText		=	"class=\"ro-value\" disabled";
			String strOptionValue	=	"";
			String strSelect		=	"";

			strOptionValue += "<option selected value=\"\"></option>";
			for(int s=0;s<a_State_lov.size();s++)
			{
				Vector vStateList = (Vector)a_State_lov.get(s);
				System.out.println(strState);
				if(((String)vStateList.get(2)).equalsIgnoreCase(strCountry))
				{
					if(vStateList.get(0).equals(strState))
						strOptionValue += "<option selected value=\""+vStateList.get(0)+"\">"+vStateList.get(1)+"</option>";
					else
						strOptionValue += "<option value=\""+vStateList.get(0)+"\">"+vStateList.get(1)+"</option>";
				}
			}
			
			if(strMode.equals("VIEW"))
			{
				strSelect = "<select disabled id=\"SSM_ST_"+i+"\" name=\"SSM_ST_"+i+"\" onChange=\"setSelectedStateValue(this)\">"+strOptionValue+"</select>";					
			}
			else
			{
				strSelect = "<select  id=\"SSM_ST_"+i+"\" name=\"SSM_ST_"+i+"\" onChange=\"setSelectedStateValue(this)\">"+strOptionValue+"</select>";		
			}
			protype.setContent(strSelect);			
			
			multiForm.add(protype); 	
				
			String strClass = "";


			multiForm.add( new wds_hidden(form1, ((String)displayCol.get(3))+i, strState));


			multiForm.add(lobjElement = new wds_sel_query( form1, false, "Vendor Company", ((String)displayCol.get(4))+i ,strVendorCompany, false, l_vendor_lov));	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}

			multiForm.add(lobjElement=new wds_text(form1, false , "Vendor SKU",((String)displayCol.get(5))+i,strVendorSku, false, 20,20));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}

			multiForm.add(lobjElement = new wds_text( form1, false, "Rank", ((String)displayCol.get(6))+i ,strRank, false, 10,5));	
			if(strMode.equals("VIEW"))
			{				
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			

			if(strStatus.equals(""))
				strStatus = "A";			

			multiForm.add(lobjElement = new wds_sel_query( form1, false, "Status", ((String)displayCol.get(7))+i ,strStatus, false, l_active_inactive_lov));	
			
			if(strMode.equals("VIEW"))
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");


		}	

		if( curPage.parameterExists( "self"))
				multiForm.load_request( request);

		l_form.render_all();		
	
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
			
			output.println("<table width=\"100%\" border=0 ><tr>");		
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

//=====================End of Buttons Section ===============================		
		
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
		output.println("<h2>System Error : </h2>");
	    output.println("<div class=\"known-exception-text\">"
	                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
	                 + "</div>");
					 e.printStackTrace();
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
<script>
	/*function processmain ( p_form, p_force, p_justValidate)
	{
		if(processf1())
		{
			document.pstf1.action = "action_custom_ssm_dropship_request_p.jsp";
			document.pstf1.submit(); 
		}
	}	

	function processf1 ( p_form, p_force, p_justValidate)
	{
		dalert( '* ENTERING FORM PROCESSING FUNCTION FOR: f1');
		var g_bErrorInForm = false;
		var g_ErrorString = "";
		var g_ErrorCount = 1;
		var l_str = "";
		
		document.pstf1.DROPSHIP_VENDOR.value = document.f1.DROPSHIP_VENDOR.value;		
		document.pstf1.VENDOR_SKU.value = document.f1.VENDOR_SKU.value;
	
		// check for multiple field validation if each and every field checked out 
		if ((p_force == null) && (g_bErrorInForm == true))
			alert( g_ErrorString + '\n\n Please correct then resubmit.');
		else if( typeof(this['moref1Checks']) != 'undefined' ? typeof(this['moref1Checks']) == 'function' : false)
		{
			dalert( 'processf1: Executing moref1Checks');
			var l_moreErrors = moref1Checks( p_form, p_force)
			dalert( 'type: ' + typeof( l_moreErrors));
			if( typeof( l_moreErrors) != 'string')
			{
				alert( 'JAVASCRIPT PROGRAMMING ERROR: moref1Checks NEEDS TO RETURN A STRING OF ERROR MESSAGES');
				return false;
			}
			if( l_moreErrors != '')
			{
				alert( l_moreErrors + '\n\n Please correct then resubmit.');
				return false;
			}
			return true;
		}
		else
			return true;

		return false;
	}
*/
	function processExit()
	{
			document.pstf1.action = "action_custom_ssm_search_request.jsp";
			document.pstf1.submit(); 
	}	
</script>