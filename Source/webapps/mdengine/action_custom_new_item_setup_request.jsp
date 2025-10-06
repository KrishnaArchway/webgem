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
	Logger				m_log		=	null;

	
	wds_xml_properties.initialize(getServletConfig());

	mde_skinstream		output		=	new mde_skinstream (out, " multi_form=\"Y\" ");
	
	try 
	{
		m_log = Logger.getLogger(wds_logging.class);			
		session.removeAttribute("OLMODE");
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

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");	
		
		output.println(" var OPERAND9Check='N';");
		output.println(" var OPERAND10Check='N';");
		output.println(" var OPERAND13Check='N';");

		output.println("function setDescValue(strName)");
		output.println("{");
		output.println("	if(strName.value == '')");
		output.println("	{");
		output.println("		strName.value = document.main.OPERAND_2.value;");
		output.println("	}");
		output.println("}");

		output.println("function checkDateValidation(enterDate)");
		output.println("{");
		output.println("	var sysDate = new Date();");
		output.println("	var enteredDate = new Date(enterDate);");
		output.println("	if(enteredDate > sysDate)");
		output.println("	{ return true; } ");
		output.println("	else{return false;}");
		output.println("}");

		output.println("function checkDate(strName)");
		output.println("{");
		output.println("	if(strName.name=='OPERAND_9')  { OPERAND9Check = 'Y'; }");
		output.println("	if(strName.name=='OPERAND_10') { OPERAND10Check='Y';}");
		output.println("	if(strName.name=='OPERAND_13') { OPERAND13Check='Y'; }");
		/*output.println("if(strName.value != ''){");
		output.println("var strDisplayName = '';");
		output.println("var focusToSet = '';");
		output.println("	if(strName.name=='OPERAND_9')  { focusToSet = 'OPERAND_8'; strDisplayName = 'Unavailable Until Date ' ; }");
		output.println("	if(strName.name=='OPERAND_10') { focusToSet = 'OPERAND_9';  strDisplayName = 'Discontinued Date ' ;}");
		output.println("	if(strName.name=='OPERAND_13') { focusToSet = 'OPERAND_12';  strDisplayName = 'Material Receiving Date ' ; }");
				
		output.println("  if(!checkDateValidation(strName.value))");
		output.println("	{ ");
		output.println("	var objectToSet = eval('document.main.'+focusToSet);");
		output.println("	objectToSet.focus();");
		output.println("		alert(strDisplayName +'should be greater than today\\\'s date'); ");
		output.println("		strName.focus(); ");
		output.println("		return false;");
		output.println("	} ");
		
		output.println("} ");
		*/
		output.println("}");
	
	
		output.println("function validateForm(strMode,strAsnNomId,strStatus,strAction,strSuppFlag) {");	
	
		output.println("document.pstmain.MODE.value=strMode;");
		output.println("document.pstmain.ASN_NOM_ID.value=strAsnNomId;");
		output.println("document.pstmain.STATUS.value=strStatus;");
		output.println("document.pstmain.ACTION.value=strAction;");
		output.println("document.pstmain.SUPPLIER_FLAG.value=strSuppFlag;");

		output.println("if(document.main.OPERAND_8.value <= 0)");
		output.println("{");
		output.println("	alert('UOM Quantity should be greater than zero')");
		output.println("	document.main.OPERAND_8.focus();");
		output.println("	return false;");
		output.println("}");	
		
		output.println("if(document.main.OPERAND_9.value !='') ");
		output.println("{");
		output.println("	if(!checkDateValidation(document.main.OPERAND_9.value))");
		output.println("	{ ");
		output.println("		alert('Unavailable Until Date should be greater than today\\\'s date'); ");
		output.println("		document.main.OPERAND_9.focus();");
		output.println("		return false;");
		output.println("	}");
		output.println("}");

		output.println("if(document.main.OPERAND_10.value !='')");
		output.println("{");
		output.println("	if(!checkDateValidation(document.main.OPERAND_10.value))");
		output.println("	{");
		output.println("		alert('Discontinued Date should be greater than today\\\'s date'); ");
		output.println("		document.main.OPERAND_10.focus();");
		output.println("		return false;");
		output.println("	}");
		output.println("}");
	
		output.println("if(document.main.OPERAND_12.value < 0)");
		output.println("{");
		output.println("	alert('Unit Cost should be equal to or greater than zero')");
		output.println("	document.main.OPERAND_12.focus();");
		output.println("	return false;");
		output.println("}");

		output.println("if(document.main.OPERAND_13.value !='')");
		output.println("{");
		output.println("	if(!checkDateValidation(document.main.OPERAND_13.value))");
		output.println("	{ ");
		output.println("		alert('Material Receiving Date should be greater than today\\\'s date');"); 
		output.println("		document.main.OPERAND_13.focus(); ");
		output.println("		return false;");
		output.println("	}	");
	
		output.println(" if(document.main.OPERAND_14.value=='')");
		output.println("	{");
		output.println("		alert('Receiving Quantity is required');"); 
		output.println("		document.main.OPERAND_14.focus(); ");
		output.println("		return false;");
		output.println("	}");
		output.println("	else");
		output.println("	{");
		output.println("	 document.pstmain.OPERAND_14.value = document.main.OPERAND_14.value;");
		output.println("	 l_str = CheckElemInt( document.main.OPERAND_14, document.pstmain.OPERAND_14, \"Receiving Quantity\", true);");
		output.println("	 if( l_str.length > 0)");
		output.println("		{	");
		output.println("			alert('Receiving Quantity is not a valid number');");
		output.println("			document.main.OPERAND_14.focus(); ");
		output.println("			return false;");
		output.println("		}	");
		output.println("		else 	");
		output.println("		{	");
		output.println("		 if(document.main.OPERAND_14.value == 0) { ");
		output.println("			alert('Receiving Quantity should be greater than zero');");
		output.println("			document.main.OPERAND_14.focus(); ");
		output.println("			return false; } ");
		output.println("		}	");
		output.println("	}");
		output.println("}");
		output.println("else if(document.main.OPERAND_14.value !='')");
		output.println("	{");
		output.println("		if(document.main.OPERAND_13.value == '')");
		output.println("		alert('Material Receiving Date is required');"); 
		output.println("		document.main.OPERAND_13.focus(); ");
		output.println("		return false;");
		output.println("	}");

		output.println("if(document.main.OPERAND_20.checked && document.main.OPERAND_21.checked)");
		output.println("{");
		output.println("		alert('Either Dropship SKU or eFullfillment SKU should be checked');");
		output.println("		document.main.OPERAND_20.focus(); ");
		output.println("		return false;");
		output.println("}");

		output.println("if(document.main.OPERAND_20.checked || document.main.OPERAND_21.checked)");
		output.println("{");
		output.println("	if(document.main.OPERAND_22.value == '-null-')");
		output.println("	{");
		output.println("		alert('Dropship/ eFullfillment Vendor should be selected');");
		output.println("		document.main.OPERAND_22.focus(); ");
		output.println("		return false;");
		output.println("	}");
		output.println("}");


		output.println(" processmain(); ");			
		output.println("}");




		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================

		wds_xml_parm_page	curPage		=	new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();

		if( curPage.isDebug()) curPage.dump( output);
    		l_db = new mde_custom_page (curPage, output);
	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>"); // print header	 	
			output.println("<div class=\"screen-description\">New SKU Setup</div>");	

		
	
        wds_form l_form = new wds_form ( output, "main", "");

		String l_onChange = " onChange=\"setValue();document.pstmain.action = 'action_custom_new_item_setup_request.jsp?self=Y'; document.pstmain.submit();"+ "dalert('x3');\" ";

	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector		l_client_lov			=	new Vector ();
		Vector		l_Sku_type_lov			=	new Vector ();
		Vector		l_department_lov		=	new Vector ();
		Vector		l_unitmeasure_lov		=	new Vector ();
		Vector		l_supplier_lov			=	new Vector ();
		Vector		l_efulliment_vendor_lov	=	new Vector ();

		String[]	lstrArrOperands			=	new String[26];	
		String		strStatus				=	"";	
		Map			v_Security_Checks		=	new HashMap();

		v_Security_Checks					=	(Map)session.getAttribute("SECURITYCHECKS");
		
		//=================== Getting Client =============================
		
		String		user_id					=	"";
		String		l_client				=	"";
		
		user_id								=	curPage.session().getValue("USER_ID");			
		l_client							=	curPage.session().getValue( "CLIENT");



		if( curPage.parameterExists( "CLIENT"))
		{
			l_client = curPage.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		
		String		strAsnNomId				=	"";
		String		strMode					=	"";	
		
		//strMode				=	(String)session.getAttribute("MODE");

		if(session.getAttribute("MODE")!=null)
			strMode				=	(String)session.getAttribute("MODE");
		else
			strMode				=	(String)request.getParameter("MODE");		
	
		if(strMode.equals("EDIT"))
		{			
			if(session.getAttribute("ASN_NOM_ID")!=null )
				strAsnNomId		=	(String)session.getAttribute("ASN_NOM_ID");
			else
				strAsnNomId		=	(String)request.getParameter("ASN_NOM_ID"); 
		}
		else
		{
			session.removeAttribute("MODE");
			session.removeAttribute("ASN_NOM_ID");    	
			/*for(int i=1; i<26; i++)
			{
				session.removeAttribute("OPERAND_"+i);	
			}*/
		}	
		
	
		wds_query   l_sp1_query1    =	l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
		l_client_lov				=	l_db.db().nameValueVector( l_sp1_query1);
	

		wds_query	l_sp1_query2	=	l_db.db().select("SELECT a.gem_lookup_code,a.gem_lookup_code_description FROM lookup_codes a WHERE a.gem_column_name = 'TYPE' AND a.gem_table_name =  'NOMENCLATURE' AND a.gem_lookup_code_status = 'A' AND a.gem_lookup_code_description NOT IN ('Attachment') ORDER BY 1");
		l_Sku_type_lov				=	l_db.db().nameValueVector( l_sp1_query2);

        wds_query	l_sp1_query3	=	l_db.db().select("select business_partner_id,company from business_partner where client = "+l_client+" and status='A' and business_partner_type = 'S' order by UPPER(company)");
		l_supplier_lov				=	l_db.db().nameValueVector( l_sp1_query3);
		   
		wds_query	l_sp1_query4	=	l_db.db().select("SELECT DISTINCT bp.business_partner_id, bp.first_name||' '||bp.last_name FROM business_partner bp    WHERE bp.client = '"+l_client+"' AND bp.business_partner_type = 'DV' AND bp.status = 'A' ORDER BY UPPER(bp.first_name||' '||bp.last_name)");
		l_efulliment_vendor_lov		=	l_db.db().nameValueVector( l_sp1_query4);


		String lstrEmail = l_db.db().selectValueString( "select bp.bill_to_e_mail from business_partner bp where bp.status = 'A' and bp.business_partner_type != 'CU' and bp.bill_to_e_mail is not null and rownum = 1 and bp.login_user_id = '" +user_id+"'" );
		
		//=================== End of Getting Client ======================
	
		//=================== Getting Department ================================
		if( curPage.isDebug()) output.println( "<h3>Getting Department vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "WG_COMMON_LOV_PKG.DEPARTMENT_LOV",4);
    	l_sp1.setString(l_client+"|A"); //1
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
	            l_department_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Department", l_department_lov );
		}	   
		//=================== End of Department ================================

		//=================== Unit of Measure ===================================		
		
		l_unitmeasure_lov.add(new wds_ro_pair ("BOX", "BOX"));
		l_unitmeasure_lov.add(new wds_ro_pair ("CASE", "CASE"));
		l_unitmeasure_lov.add(new wds_ro_pair ("EACH", "EACH"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PACK", "PACK"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PAD", "PAD"));
		l_unitmeasure_lov.add(new wds_ro_pair ("SET", "SET"));
		l_unitmeasure_lov.add(new wds_ro_pair ("SHEET", "SHEET"));

		//=================== End Unit of Measure ===================================	


		//=================== Getting data in Edit Mode ===================================	
		if(strMode.equals("EDIT"))
		{
			if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
			l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMITEMSETUP.GET_SKU_INFO",5,false);
			l_sp2.setString(l_client);				//1    	Client
			l_sp2.setString(strAsnNomId);			//2    	ASN_NOM_ID
			int l_iIdxCur2 = l_sp2.setOutCursor();	//3    	REF_CURSOR
			l_sp2.setOutString();					//4		ERROR_CODE
			l_sp2.setOutString();					//5		ERROR_MSG
			l_sp2.execute();

			String errorCode2	= l_sp2.getOutString(4);
			String errorMsg2	= l_sp2.getOutString(5);
			
			if(errorCode2 != null && !errorCode2.equals("0")) 
			{
				throw new Exception(errorMsg2);
			} 
			else 
			{
				wds_query l_sp1_query = l_sp2.getQuery();
				l_sp2.closeStmt();

				if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			
				for( int i = 0; i < l_sp1_query.num_cols(); ++i)
				{	
					if(i!=26)
					{
						lstrArrOperands[i]	=	l_sp1_query.col( 0, i).getString();						
					}
					else
					{
						strStatus			=	l_sp1_query.col( 0, i).getString();
					}					
				}
			}				
		} 
		
	//=================== End data in Edit Mode ===================================	
		else
		{
			for(int i=0; i<26; i++)
			{
				if(i==0)
					lstrArrOperands[0] = l_client;
				else
				{
					if(session.getAttribute("OPERAND_"+i)!=null)
					{
						lstrArrOperands[i] = (String)session.getAttribute("OPERAND_"+i);	
					}
					else
					{
						if(i==4)
							lstrArrOperands[i] = "C";
						else
							lstrArrOperands[i] = "";	
						
						if(i==24)
							lstrArrOperands[i] = lstrEmail;
					}
				}
				/*if(curPage.parameterExists("OPERAND_"+(i+1)))
					lstrArrOperands[i] = curPage.getParameter("OPERAND_"+(i+1));
				*/
			}
		}

		String		changeCase	=	"onBlur=\"this.value = this.value.toUpperCase();\"";
		String		onChange	=	"onBlur=\"setDescValue(this);\"";
		
		/**
		 * Begin Form1
		 */
	  //  wds_form form1 = multiForm.push_form("f1");
		
		wds_element lobjElement = null;			
		if(strMode.equals("EDIT"))
		{
			l_form.add(lobjElement = new wds_sel_query( l_form, true, "Client", "CLIENT",lstrArrOperands[0], true, l_client_lov));
			lobjElement.setMoreAttrib(l_onChange);
		}
		else
		{
			l_form.add(lobjElement = new wds_sel_query( l_form, false, "Client", "CLIENT",lstrArrOperands[0], true, l_client_lov));
			lobjElement.setMoreAttrib(l_onChange);
		}

		l_form.add(lobjElement = new wds_text(l_form, false, "SKU#", "OPERAND_1", lstrArrOperands[1], true, 40, 40));
		lobjElement.setMoreAttrib(changeCase );

		l_form.add(lobjElement = new wds_text(l_form, false, "SKU Description", "OPERAND_2", lstrArrOperands[2], true, 40, 60)); 
		lobjElement.setMoreAttrib("onChange=\"populateEStoreSkuDescription();\" ");

		l_form.add(lobjElement = new wds_text(l_form, false, "eStore SKU Description", "OPERAND_3", lstrArrOperands[3], true, 40, 240)); 
		lobjElement.setMoreAttrib(onChange);

   		l_form.add( new wds_sel_query(l_form, false, "SKU Type", "OPERAND_4", lstrArrOperands[4], true, l_Sku_type_lov));

   		l_form.add( new wds_sel_query(l_form, false, "Department", "OPERAND_5", lstrArrOperands[5], true, l_department_lov));

   		l_form.add( new wds_sel_query(l_form, false, "UOM", "OPERAND_6", lstrArrOperands[6], true, l_unitmeasure_lov));

		l_form.add(new wds_text(l_form, false, "UOM Description", "OPERAND_7", lstrArrOperands[7], true, 40, 240)); 
	
		l_form.add(new wds_text(l_form, false, "UOM Quantity", "OPERAND_8", lstrArrOperands[8], true, 5, 4)); 

		l_form.add(new wds_date(l_form, false, "Unavailable Until Date", "OPERAND_9", lstrArrOperands[9], false));
		


		l_form.add(new wds_date(l_form, false, "Discontinued Date", "OPERAND_10", lstrArrOperands[10], false));


		//Start - Added by Shrinivas on 29-Oct-2008		
		String str_Supplier = "";	
		String supp_Flag="N";
		if(l_supplier_lov.size() == 1)
		{
			wds_ro_pair obj1  = (wds_ro_pair)l_supplier_lov.get(0);
			str_Supplier = obj1.first();
			session.setAttribute("SUPPLIER",str_Supplier);
			l_form.add( new wds_sel_query(l_form, false, "Supplier", "OPERAND_11", lstrArrOperands[11], true, l_supplier_lov));
		}
		else
		{
			supp_Flag="Y";
			l_form.add( new wds_sel_query(l_form, false, "Supplier", "OPERAND_11", lstrArrOperands[11], true, l_supplier_lov));
		}

		//l_form.add( new wds_sel_query(l_form, false, "Supplier", "OPERAND_11", lstrArrOperands[11], true, l_supplier_lov));
		//End - Added by Shrinivas on 29-Oct-2008

		l_form.add(lobjElement = new wds_float(l_form, false, "Unit Cost", "OPERAND_12", lstrArrOperands[12], true, 10, 12));
		lobjElement.setHelpText("$");	

		l_form.add(new wds_date(l_form, false, "Material Receiving Date", "OPERAND_13", lstrArrOperands[13].trim(), false));
		

		l_form.add(new wds_text(l_form, false, "Receiving Quantity", "OPERAND_14", lstrArrOperands[14], false, 5, 10)); 
		
		//l_form.add(new wds_file(l_form, false, "Upload Image", "OPERAND_15", lstrArrOperands[15], false, 40, 100)); 
				
		l_form.add(new wds_checkbox(l_form, false, "Taxable", "OPERAND_16", lstrArrOperands[16], false));

		l_form.add(new wds_checkbox(l_form, false, "Billable", "OPERAND_17", lstrArrOperands[17], false));
		
		l_form.add(new wds_checkbox(l_form, false, "Backorder Allowed", "OPERAND_18", lstrArrOperands[18], false));
		
		l_form.add(new wds_checkbox(l_form, false, "POD SKU", "OPERAND_19", lstrArrOperands[19], false));
		
		l_form.add(new wds_checkbox(l_form, false, "Dropship SKU", "OPERAND_20", lstrArrOperands[20], false));
		
		l_form.add(new wds_checkbox(l_form, false, "eFullfillment SKU", "OPERAND_21", lstrArrOperands[21], false));

		l_form.add( new wds_sel_query(l_form, false, "Dropship/ eFullfillment Vendor", "OPERAND_22", lstrArrOperands[22], false, l_efulliment_vendor_lov));

		l_form.add(new wds_checkbox(l_form, false, "Display on Web", "OPERAND_23", lstrArrOperands[23], false));

		l_form.add(new wds_text(l_form, false, "Contact Email Address", "OPERAND_24", lstrArrOperands[24], true, 40, 500)); 
		l_form.add(new wds_hidden(l_form, "EmailAddress", "")); 

		l_form.add(new wds_textarea(l_form, false, "Comment", "OPERAND_25", lstrArrOperands[25], false, 4000, 5,90,"Soft")); 

		

		l_form.add(new wds_hidden(l_form, "MODE", strMode));
		l_form.add(new wds_hidden(l_form, "Client1", l_client));
		l_form.add(new wds_hidden(l_form, "ASN_NOM_ID", strAsnNomId));		
		l_form.add(new wds_hidden(l_form, "STATUS", strStatus));		
		l_form.add(new wds_hidden(l_form, "ACTION",""));	
		l_form.add(new wds_hidden(l_form, "SUPPLIER_FLAG",supp_Flag));		
		

		if( curPage.parameterExists( "self"))
			l_form.load_request( request);	


//=====================Added the Buttons ===================================	
		//validateForm(strMode,'strAsnNomId',strStatus,this.name);
		if((strMode.equals("EDIT"))&& (v_Security_Checks.get("DISPLAY_ORDERLIMIT_BTN").equals("Y"))) 
		{
			l_form.addButton( "OrderLimit","Order Limit","", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");
		}
	//	l_form.m_table_class ="form-table-break";	

	//	if(strStatus.equals("O") || strStatus.equals("S") || strStatus.equals("R")|| strStatus.equals(""))
			l_form.addButton( "reset","Reset","", "", "location.href = '?MODE="+strMode+"&ASN_NOM_ID="+strAsnNomId+"&reset=Y';");
		
		l_form.addButton( "exit","Back","", "", "location.href = 'action_custom_new_item_search_request.jsp';");
			
		
		if(!strStatus.equals("C"))
		{
			if(strMode.equals("EDIT") && v_Security_Checks.get("DISPLAY_EDITSAVE_BTN").equals("Y"))
			{
				if((strStatus.equals("S") && v_Security_Checks.get("DISPLAY_APPROVE_BTN").equals("Y")))
					l_form.addButton("SAVE", "Save", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");
				else if(strStatus.equals("O")|| strStatus.equals("R"))
					l_form.addButton("SAVE", "Save", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");

			}
			else if(strMode.equals("NEW"))
			{
				l_form.addButton("SAVE", "Save", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");
			}

			if((strMode.equals("EDIT")) &&  (v_Security_Checks.get("DISPLAY_APPROVALREQUEST_BTN").equals("Y")) && (strStatus.equals("O") || strStatus.equals("R")))
				l_form.addButton("SENDFORAUTHORIZATION", "Send for Authorization", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");

			if((v_Security_Checks.get("DISPLAY_APPROVE_BTN").equals("Y")) && (strStatus.equals("S")))
				l_form.addButton("APPROVE", "Approve", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");

			if((v_Security_Checks.get("DISPLAY_REJECT_BUTTON").equals("Y")) && (strStatus.equals("S")))
				l_form.addButton("REJECT", "Reject", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");

			if(strMode.equals("EDIT") && v_Security_Checks.get("DISPLAY_CANCEL_BUTTON").equals("Y"))
			{	
				if(strStatus.equals("O") || strStatus.equals("R"))
					l_form.addButton("CANCEL", "Delete", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");
				else if(strStatus.equals("S")  && v_Security_Checks.get("DISPLAY_APPROVE_BTN").equals("Y"))
					l_form.addButton("CANCEL", "Delete", "", "", "validateForm('"+strMode+"','"+strAsnNomId+"','"+strStatus+"',this.name,'"+supp_Flag+"');");
			}
		}

//=====================End of Buttons Section ===============================		

	//	l_form.m_table_class = "form-table-hide";
	l_form.render_all();
//	    multiForm.render_main();	
		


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

		session.removeAttribute("MODE");
		session.removeAttribute("ASN_NOM_ID");    	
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
<script>
	function setValue()
	{
		document.pstmain.CLIENT.value = document.main.CLIENT.value;
	}
	function processmain ( p_form, p_force, p_justValidate)
	{
		var strClient	= document.pstmain.CLIENT.value;			
		var strMode		= document.pstmain.MODE.value;
		var strAsnNomId = document.pstmain.ASN_NOM_ID.value;
		var strStatus	= document.pstmain.STATUS.value;
		var strAction	= document.pstmain.ACTION.value;
	  var strSuppFlag = document.pstmain.SUPPLIER_FLAG.value;

		dalert( '* ENTERING FORM PROCESSING FUNCTION FOR: main');
		var g_bErrorInForm = false;
		var g_ErrorString = "";
		var g_ErrorCount = 1;
		var l_str = "";
		if(strClient=='-null-')
		{
			l_str = CheckElemSelection( document.main.CLIENT, document.pstmain.CLIENT, 'Client', true, '-null-');
			if( l_str.length > 0)
			{
				g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
				g_bErrorInForm = true;
			}
		}
		l_str = CheckElemText( document.main.OPERAND_1, document.pstmain.OPERAND_1, "SKU#", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemText( document.main.OPERAND_2, document.pstmain.OPERAND_2, "SKU Description", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemText( document.main.OPERAND_3, document.pstmain.OPERAND_3, "eStroe SKU Description", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemSelection( document.main.OPERAND_4, document.pstmain.OPERAND_4, 'SKU Type', true, '-null-');
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemSelection( document.main.OPERAND_5, document.pstmain.OPERAND_5, 'Department', true, '-null-');
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemSelection( document.main.OPERAND_6, document.pstmain.OPERAND_6, 'UOM', true, '-null-');
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemText( document.main.OPERAND_7, document.pstmain.OPERAND_7, "UOM Description", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemText( document.main.OPERAND_8, document.pstmain.OPERAND_8, "UOM Quantity", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemDate( document.main.OPERAND_9, document.pstmain.OPERAND_9, "Unavailable Until Date", false);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemDate( document.main.OPERAND_10, document.pstmain.OPERAND_10, "Discontinued Date", false);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		if(strSuppFlag == 'Y')
		{
			l_str = CheckElemSelection( document.main.OPERAND_11, document.pstmain.OPERAND_11, 'Supplier', true, '-null-');
			if( l_str.length > 0)
			{
				g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
				g_bErrorInForm = true;
			}
		}
		l_str = CheckElemFloat( document.main.OPERAND_12, document.pstmain.OPERAND_12, "Unit Cost", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemDate( document.main.OPERAND_13, document.pstmain.OPERAND_13, "Material Receiving Date", false);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		l_str = CheckElemText( document.main.OPERAND_14, document.pstmain.OPERAND_14, "Receiving Quantity", false);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}	

		if( document.main.OPERAND_16.checked)
			document.main.OPERAND_16.value = "Y";
		else
			document.main.OPERAND_16.value = "N";
		
		if( document.main.OPERAND_17.checked)
			document.main.OPERAND_17.value = "Y";
		else
			document.main.OPERAND_17.value = "N";

		if( document.main.OPERAND_18.checked)
			document.main.OPERAND_18.value = "Y";
		else
			document.main.OPERAND_18.value = "N";

		if( document.main.OPERAND_19.checked)
			document.main.OPERAND_19.value = "Y";
		else
			document.main.OPERAND_19.value = "N";

		if( document.main.OPERAND_20.checked)
			document.main.OPERAND_20.value = "Y";
		else
			document.main.OPERAND_20.value = "N";

		if( document.main.OPERAND_21.checked)
			document.main.OPERAND_21.value = "Y";
		else
			document.main.OPERAND_21.value = "N";

		if( document.main.OPERAND_23.checked)
			document.main.OPERAND_23.value = "Y";
		else
			document.main.OPERAND_23.value = "N";
		
		/* Addition for email check by Vikrant */
		l_str = CheckElemText( document.main.OPERAND_24, document.pstmain.OPERAND_24, "Contact Email Address", true);
		if( l_str.length > 0)
		{
			g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
			g_bErrorInForm = true;
		}
		/* end of additions for email check */
		
		/* check for multiple field validation if each and every field checked out */
		if ((p_force == null) && (g_bErrorInForm == true))
			alert( g_ErrorString + '\n\n Please correct then resubmit.');
		else if( typeof(this['moremainChecks']) != 'undefined' ? typeof(this['moremainChecks']) == 'function' : false)
		{
			dalert( 'processmain: Executing moremainChecks');
			var l_moreErrors = moremainChecks( p_form, p_force)
			dalert( 'type: ' + typeof( l_moreErrors));
			if( typeof( l_moreErrors) != 'string')
			{
				alert( 'JAVASCRIPT PROGRAMMING ERROR: moremainChecks NEEDS TO RETURN A STRING OF ERROR MESSAGES');
				return false;
			}
			if( l_moreErrors != '')
			{
				alert( l_moreErrors + '\n\n Please correct then resubmit.');
				return false;
			}
		{
			//document.main.encoding='multipart/form-data';
			if(strAction=='OrderLimit')			
				document.main.action = 'action_custom_new_item_orderlimit_request.jsp?CLIENT='+strClient+'&MODE='+strMode+'&ASN_NOM_ID='+strAsnNomId+'&ACTION='+strAction+'&STATUS='+strStatus;
			else
				document.main.action = 'action_custom_new_item_setup_request_p.jsp?CLIENT='+strClient+'&MODE='+strMode+'&ASN_NOM_ID='+strAsnNomId+'&ACTION='+strAction;


			{ if( p_justValidate == null) document.main.submit(); else return true; }
		}
		}
		else
		{
		//	document.main.encoding='multipart/form-data';
			if(strAction=='OrderLimit')			
				document.main.action = 'action_custom_new_item_orderlimit_request.jsp?CLIENT='+strClient+'&MODE='+strMode+'&ASN_NOM_ID='+strAsnNomId+'&ACTION='+strAction+'&STATUS='+strStatus;
			else
				document.main.action = 'action_custom_new_item_setup_request_p.jsp?CLIENT='+strClient+'&MODE='+strMode+'&ASN_NOM_ID='+strAsnNomId+'&ACTION='+strAction;

			{ if( p_justValidate == null) document.main.submit(); else return true; }
		}

		return false;
	}


<!-- Added By Vikrant -->
	function populateEStoreSkuDescription(){
		if(document.main.OPERAND_3.value=='' || document.main.OPERAND_3.value==' '){
			document.main.OPERAND_3.value = document.main.OPERAND_2.value;
		}
	}
</script>