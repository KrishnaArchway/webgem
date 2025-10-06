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
		output.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");
		
		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");	
		
		output.println("function checkDateValidation(enterDate)");		
		output.println("{");
		output.println("	var sysDate = new Date();");
		output.println("	var enteredDate = new Date(enterDate);");
		output.println("	if(enteredDate > sysDate)");
		output.println("	{ return true; } ");
		output.println("	else{return false;}");
		output.println("}");

			
		output.println("function validateForm(actionName) {");	
		output.println("if(actionName == 'EXIT')");
		output.println("{");
		output.println(" processExit(); ");	
		output.println("}");
		output.println("else");
		output.println("{");
		
		/*
		 // Changes done for the heat ticket 126072

		output.println("if(document.f1.OPERAND_11.value !='') ");
		output.println("{");
		output.println("	if(!checkDateValidation(document.f1.OPERAND_11.value))");
		output.println("	{ ");
		output.println("		alert('Unavailable Until Date should be greater than today\\\'s date'); ");
		output.println("		document.f1.OPERAND_11.focus();");
		output.println("		return false;");
		output.println("	}");
		
		output.println("}");

		output.println("if(document.f1.OPERAND_12.value !='')");
		output.println("{");
		output.println("	if(!checkDateValidation(document.f1.OPERAND_12.value))");
		output.println("	{");
		output.println("		alert('Discontinued Date should be greater than today\\\'s date'); ");
		output.println("		document.f1.OPERAND_12.focus();");
		output.println("		return false;");
		output.println("	}");
		
		output.println("}");
		*/
		output.println("document.pstf1.ACTION.value = actionName;");
		output.println(" processmain(); ");			
		output.println("}");
		output.println("}");
		
		output.println(" function setValue(strVal) ");			
		output.println("{");
		output.println("document.pstf1.MODULEID.value = strVal;");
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
			output.println("<div class=\"screen-description\">Ordering Attributes</div>");	

		
		wds_multi_form multiForm = new wds_multi_form (output, "main", "");
	    wds_form mainForm = multiForm.main_form();

		wds_form l_form =  multiForm.push_form("f1");
		l_form.setM_form_width("650");
		
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector		l_Serial_number_lov		=	new Vector ();
		Vector		l_screen_lov			=	new Vector ();

		String[]	lstrArrOperands			=	new String[16];	
		String[]	lstrChangedValues		=	new String[14];	
		String		strStatus				=	"";	
		Map			v_Security_Data			=	new HashMap();
		Map			v_Bubble_Help			=	new HashMap();

//=================== Getting Client =============================
		
		String		user_id					=	"";
		String		l_client				=	"";
		String		strSSM_NOM_ID			=	"";
		String		strSKU_No				=	"";
		String		strClient				=	"";
		String		strModuleId				=	"";
		String		strMode					=	"";
		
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
		
		strSSM_NOM_ID		=	curPage.getParameterString("SSM_NOM_ID");
		strClient			=	curPage.getParameterString("CLIENT_ID");
		strModuleId			=	curPage.getParameterString("MODULEID");
		strMode				=	curPage.getParameterString("MODE");

		l_screen_lov		=	(Vector)session.getAttribute("SCREENLOV");
		String		strSsmStatus		=	(String)session.getAttribute("SSM_STATUS");
		
//***************************************************************************************************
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
//----------------------------------SKU TYpe------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting SKU Type vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ORDERING.SERIAL_NUMBER_LOV",3);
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
	            l_Serial_number_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Serial Number", l_Serial_number_lov );
		}
		
//----------------------------------Department------------------------------------------
	
/*********************************************************************************************************/
				
//=================== Getting data in Edit Mode ===================================	
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
	
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ORDERING.LOAD_FORM",5,false);
		l_sp2.setString(strClient);				//1    	Client
		l_sp2.setString(strSSM_NOM_ID);			//2    	SSM_NOM_ID
		int l_iIdxCur5 = l_sp2.setOutCursor();	//3    	REF_CURSOR
		l_sp2.setOutString();					//4		ERROR_CODE
		l_sp2.setOutString();					//5		ERROR_MSG
		l_sp2.execute();

		String errorCode5	= l_sp2.getOutString(4);
		String errorMsg5	= l_sp2.getOutString(5);
			
		if(errorCode5 != null && !errorCode5.equals("0")) 
		{
			output.println("Error Code		: " + errorCode5);
			output.println("Error Message	: " + errorMsg5);
			throw new Exception(errorMsg5);
		} 
		else 
		{
			//output.println("Now I'm here assigning operands ");
			wds_query l_sp1_query = l_sp2.getQuery();
			l_sp2.closeStmt();

			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			if(l_sp1_query.num_rows() > 0)
			{
				for( int i = 0; i < l_sp1_query.num_cols(); ++i)
				{						
						lstrArrOperands[i]	=	l_sp1_query.col( 0, i).getString();
						//output.println("\r\n Operand Values :: " + lstrArrOperands[i] +" = "+ i);
				}				
			}
			else
			{
				for( int i = 0; i < 16; i++)
				{
						if(i==3||i==4||i==5||i==11||i==10)
							lstrArrOperands[i]	=	"N";					
						else
							lstrArrOperands[i]	=	"";
				}
				
			}
		} 
		
	
		if(lstrArrOperands[0].equals(""))
		{
			lstrArrOperands[0] = (String)session.getAttribute("CLIENTNAME");
		}
		if(lstrArrOperands[1].equals(""))
		{
			lstrArrOperands[1] = (String)session.getAttribute("SKU");
		}
		
//============================================================================================		
	String sqlQuery = "SELECT " +
						"   N.description_for_www \"Long SKU Description\"," + 					
						"   nvl(NF.b_o_allowed,'N') \"BackOrders\"," + 
						"   nvl(NF.partial_shipment_allowed,'N') \"Partial Shipment\"," + 
						"   nvl(NF.lot_number_required,'N') \"Lot Number Required\"," + 
						"   LC.gem_lookup_code \"Serial Number\"," + 
						"   NF.serial_number_qty \"SerialNumber Qty\"," + 
			       		"   nvl(NF.easn_serialized_data, 'N') \"EASN Serialized\"," +
						"   N.max_quantity_per_box \"Max Qty Per Box\"," + 
						"   nvl(NF.web_item_flag,'N') \"View Item on Web\"," + 
						"   nvl(NF.web_view_only_flag,'N') \"Web View Only\"," + 
						"   to_char(N.unavailable_until_date,'MM/DD/YYYY') \"Unavailable Date\"," + 
						"   to_char(N.discontinued_from_date,'MM/DD/YYYY') \"Discontinued Date\"," + 
						"   N.picking_notes \"Picking\"," + 
						"   N.packing_notes \"Packing\"" + 
						"   FROM ssm_nomenclature       N," + 
						"   ssm_nomenclature_flags NF," + 
						"   lookup_codes           LC," + 
						"   client c\n" + 
						"   WHERE N.ssm_nomenclature_id = NF.ssm_nomenclature_id " + 
						"   AND N.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"') " + 
						"   AND LC.gem_table_name = 'NOMENCLATURE_FLAGS' " + 
						"   AND LC.gem_column_name = 'SERIAL_NUMBER_REQUIRED' " + 
						"   AND LC.gem_lookup_code = NF.serial_number_required " + 
						"   AND N.client = c.client " + 
						"   AND N.client = (SELECT client FROM ssm_nomenclature ss WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')";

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
		wds_element lobjElement 	=	null;	
		wds_button 	l_button		=	null;
		String		l_value_changed = 	"Data Changed";
		
		if(v_Security_Data.get("CLIENT").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(l_form, false, "Client", "CLIENT",lstrArrOperands[0], false, 45,40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(l_form, true, "Client", "CLIENT",lstrArrOperands[0], false, 45,40));
				lobjElement.setNet47Compatible(false);
			}

		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "CLIENT", lstrArrOperands[0]));
		}
		
		if(v_Security_Data.get("SKU").equals("Y"))
		{			
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(l_form, false, "SKU#", "OPERAND_1", lstrArrOperands[1], false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(l_form, true, "SKU#", "OPERAND_1", lstrArrOperands[1], false, 45, 40));
				lobjElement.setNet47Compatible(false);
			}

		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_1", lstrArrOperands[1]));
		}
		
		if(v_Security_Data.get("LONG_SKU_DESC").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_textarea(l_form, false, "Long SKU Description", "OPERAND_2", lstrArrOperands[2], false, 4000, 5,90,"Soft"));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("LONG_SKU_DESC").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[0].equals("XX"))
			{
				if(!lstrChangedValues[0].equals(lstrArrOperands[2]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[0].equals(""))?l_value_changed:lstrChangedValues[0])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_2", lstrArrOperands[2]));
		}
		
		if(v_Security_Data.get("BACK_ORDERS_ALLOWED").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "Back Order Allowed", "OPERAND_3", lstrArrOperands[3], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("BACK_ORDERS_ALLOWED").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[1].equals("XX"))
			{
				if(!lstrChangedValues[1].equals(lstrArrOperands[3]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[1].equals(""))?l_value_changed:lstrChangedValues[1])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_3", lstrArrOperands[3]));
		}	

		if(v_Security_Data.get("PARTIAL_SHIPMENTS_ALLOWED").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "Partial Shipments Allowed", "OPERAND_4", lstrArrOperands[4], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("PARTIAL_SHIPMENTS_ALLOWED").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[2].equals("XX"))
			{
				if(!lstrChangedValues[2].equals(lstrArrOperands[4]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[2].equals(""))?l_value_changed:lstrChangedValues[2])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_4", lstrArrOperands[4]));
		}			
		
		if(v_Security_Data.get("LOT_NUMBER_REQUIRED").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "Lot Number Required", "OPERAND_5", lstrArrOperands[5], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("LOT_NUMBER_REQUIRED").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[3].equals("XX"))
			{
				if(!lstrChangedValues[3].equals(lstrArrOperands[5]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[3].equals(""))?l_value_changed:lstrChangedValues[3])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_5", lstrArrOperands[5]));
		}			
		
		if(v_Security_Data.get("SERIAL_NUMBER_REQUIRED").equals("Y"))
		{
			multiForm.add(lobjElement= new wds_sel_query(l_form, false, "Serial Number Required", "OPERAND_6", lstrArrOperands[6], false, l_Serial_number_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("SERIAL_NUMBER_REQUIRED").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[4].equals(lstrArrOperands[6]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[4].equals("XX"))
				{
					if(!lstrChangedValues[4].equals(""))
					{
						for(int j=0;j < l_Serial_number_lov.size();j++)
						{
							wds_ro_pair strSerialNumberLov = (wds_ro_pair)l_Serial_number_lov.get(j);
							if(strSerialNumberLov.first().equals(lstrChangedValues[4]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strSerialNumberLov.second()+"&nbsp;&nbsp;</label>");
						}
					}
					else
					{
						lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+l_value_changed+"&nbsp;&nbsp;</label>");
					}
				}
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_6", lstrArrOperands[6]));
		}	

		if(v_Security_Data.get("SERIAL_NUMBER_QTY").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Serial Number Qty", "OPERAND_7", lstrArrOperands[7], false, 5, 4)); 
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("SERIAL_NUMBER_QTY").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[5].equals("XX"))
			{
				if(!lstrChangedValues[5].equals(lstrArrOperands[7]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[5].equals(""))?l_value_changed:lstrChangedValues[5])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_7", lstrArrOperands[7]));
		}	
		
		/* Add new field start here */
		if(v_Security_Data.get("EASN_SERIALIZED_DATA").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "EASN Serialized", "OPERAND_8", lstrArrOperands[8], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("EASN_SERIALIZED_DATA").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[6].equals("XX"))
			{
				if(!lstrChangedValues[6].equals(lstrArrOperands[8]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[6].equals(""))?l_value_changed:lstrChangedValues[6])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_8", lstrArrOperands[8]));
		} 
		
		/* Add new field end here */
		
		if(v_Security_Data.get("MAXIMUM_QTY_BOX").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Maxium Qty / Box", "OPERAND_9", lstrArrOperands[9], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("MAXIMUM_QTY_BOX").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[7].equals("XX"))
			{
				if(!lstrChangedValues[7].equals(lstrArrOperands[9]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[7].equals(""))?l_value_changed:lstrChangedValues[7])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_9", lstrArrOperands[9]));
		}		
   		
		if(v_Security_Data.get("VIEW_ITEM_ON_WEB").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "View Item on Web", "OPERAND_10", lstrArrOperands[10], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("VIEW_ITEM_ON_WEB").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[8].equals("XX"))
			{
				if(!lstrChangedValues[8].equals(lstrArrOperands[10]) && !lstrChangedValues[7].equals(""))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[8].equals(""))?l_value_changed:lstrChangedValues[8])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_10", lstrArrOperands[10]));
		}		
		
		if(v_Security_Data.get("VIEW_ITEM_ONLY_ON_WEB").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "View Item Only on Web", "OPERAND_11", lstrArrOperands[11], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("VIEW_ITEM_ONLY_ON_WEB").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[9].equals("XX"))
			{
				if(!lstrChangedValues[9].equals(lstrArrOperands[11]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[9].equals(""))?l_value_changed:lstrChangedValues[9])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_11", lstrArrOperands[11]));
		}		
		
		if(v_Security_Data.get("UNAVAILABLE_UNTIL_DATE").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_date(l_form, false, "Unavailable Until Date", "OPERAND_12", lstrArrOperands[12], false));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[10].equals("XX"))
			{
				if(!lstrChangedValues[10].equals(lstrArrOperands[12]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[10].equals(""))?l_value_changed:lstrChangedValues[10])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_12", lstrArrOperands[12]));
		}
		
		if(v_Security_Data.get("DISCONTINUED_FROM_DATE").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_date(l_form, false, "Discontinued From Date", "OPERAND_13", lstrArrOperands[13], false));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[11].equals("XX"))
			{
				if(!lstrChangedValues[11].equals(lstrArrOperands[13]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[11].equals(""))?l_value_changed:lstrChangedValues[11])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_13", lstrArrOperands[13]));
		}

		if(v_Security_Data.get("PICKING_INSTRUCTIONS").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_textarea(l_form, false, "Picking Instructions", "OPERAND_14", lstrArrOperands[14], false, 4000, 5,90,"Soft")); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("PICKING_INSTRUCTIONS").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[12].equals("XX"))
			{
				if(!lstrChangedValues[12].equals(lstrArrOperands[14]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[12].equals(""))?l_value_changed:lstrChangedValues[12])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_14", lstrArrOperands[14]));
		}
		
		if(v_Security_Data.get("PACKING_INSTRUCTIONS").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_textarea(l_form, false, "Packing Instructions", "OPERAND_15", lstrArrOperands[15], false, 4000, 5,90,"Soft")); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("PACKING_INSTRUCTIONS").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[13].equals("XX"))
			{
				if(!lstrChangedValues[13].equals(lstrArrOperands[15]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[13].equals(""))?l_value_changed:lstrChangedValues[13])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_15", lstrArrOperands[15]));
		}	

		
		multiForm.add(new wds_hidden(l_form, "CLIENT_ID", strClient));
		multiForm.add(new wds_hidden(l_form, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add(new wds_hidden(l_form, "ACTION", ""));		
		multiForm.add(new wds_hidden(l_form, "MODULEID", strModuleId));		
		multiForm.add(new wds_hidden(l_form, "MODE", strMode));		
				

		if( curPage.parameterExists( "self"))
			l_form.load_request( request);	

		multiForm.render_all();
		
		
		output.println("<table border=\"0\"><tr><td width=\"80\" valign=\"top\" nowrap>");
		
		output.println("<table border=\"0\"><tr>");		
		output.println("<td align=\"right\" colspan=\"3\" nowrap>");
			if(!strMode.equals("VIEW"))
			{
				if(v_Security_Data.get("DISPLAY_DELETE_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{					
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"DELETESSM\" value=\"  Delete SSM  \" onclick=\"validateForm(this.name);\">");				
				}
				if(v_Security_Data.get("DISPLAY_SAVE_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"SAVE_EXIT\" value=\"Save and Exit\" onclick=\"validateForm(this.name);\">");
				}	
				if(v_Security_Data.get("DISPLAY_SEND_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"SENDSSM\" value=\"Send to Archway\" onclick=\"validateForm(this.name);\">");
				}
			}
			else
			{
				output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"EXIT\" value=\"  Exit  \" onclick=\"validateForm(this.name);\">");
			}
			output.println("</td>");
			output.println("</tr><tr>");	
			output.println("<td align=\"right\" colspan=\"3\" nowrap>");
			if(!strMode.equals("VIEW"))
			{
				if(v_Security_Data.get("DISPLAY_REJECT_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"REJECTSSM\" value=\"  Reject SSM  \" onclick=\"validateForm(this.name);\">");
				}
				if(v_Security_Data.get("DISPLAY_APPROVE_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"APPROVESSM\" value=\"Approve SSM\" onclick=\"validateForm(this.name);\">");
				}
/********************************************************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/19/2011
   PDS		:	Vendor to client email (second SSM)
*/
				if(v_Security_Data.get("DISPLAY_SEND_CLIENT_BTN").equals("Y") && !strSsmStatus.equals("Approved"))
				{
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"SENDTOCLIENT\" value=\"   Send to Client   \" onclick=\"validateForm(this.name);\">");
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
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"PREVIOUS\" value=\" Previous \" onclick=\"validateForm(this.name);\">");				
				if(v_Security_Data.get("DISPLAY_NEXT_BTN").equals("Y"))
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"NEXT\" value=\"       Next      \" onclick=\"validateForm(this.name);\">");
			output.println("</td>");
			output.println("</tr><tr>");
			output.println("<td align=\"right\">");
			if(v_Security_Data.get("DISPLAY_GOTO_BTN").equals("Y"))
			{
					output.println("<select class=\"btn btn-primary\" name=\"pageSelect\" onchange=\"setValue(this.value);\">");
				for(int i=0;i<l_screen_lov.size();i++)
				{
					wds_ro_pair objRowPair	=	(wds_ro_pair)l_screen_lov.get(i);
					if(strModuleId.equals(objRowPair.first()))
						output.println("<option value=\""+objRowPair.first()+"\" selected>"+objRowPair.second()+"</option>");				
					else
						output.println("<option value=\""+objRowPair.first()+"\">"+objRowPair.second()+"</option>");				
				}			
					output.println("</select>");
				
					output.println("<input class=\"btn btn-primary\" type=\"button\" name=\"GOTOPAGE\" value=\"Go To Page\" onclick=\"validateForm(this.name);\">");
			}
			output.println("</td>");

		output.println("</tr></table>");
		output.println("</td></tr></table>");

		mainForm.m_table_class = "form-table-hide";	
	  //  multiForm.render_main();	
		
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
		StringWriter sw = new StringWriter();
 		PrintWriter pw = new PrintWriter(sw);
 		e.printStackTrace(pw);
 		output.println("Error Trace log :: " + sw.toString().toUpperCase());
		output.println("<h2>System Error</h2>");
	    //output.println("<div class=\"known-exception-text\">"+ (e.getMessage() + "Contact Your System Administrator ")+ "</div>");
	    output.println("<div class=\"known-exception-text\">"
	                 + (e.getMessage() == null ? "Contact Your System Administrator " : e.getMessage())
	                 + "</div>");
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	    	//output.println("<h4>Cause: " + (e.getMessage() + "** NONE PROVIDED ** ") + "</h4>");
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
<script>
	function processmain ( p_form, p_force, p_justValidate)
	{
		if(processf1())
		{
			document.pstf1.action = "action_custom_ssm_ordering_attributes_request_p.jsp";
			document.pstf1.submit(); 
		}
	}	

	function processExit()
	{
			document.pstf1.action = "action_custom_ssm_search_request.jsp";
			document.pstf1.submit(); 
	}	

</script>