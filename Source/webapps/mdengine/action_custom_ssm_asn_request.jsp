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
		output.println("if(document.f1.OPERAND_3) {");
		output.println("if(document.f1.OPERAND_3.value !='') ");
		output.println("{");
		output.println("	if(!checkDateValidation(document.f1.OPERAND_3.value))");
		output.println("	{ ");
		output.println("		alert('Expected Receiving Date should be greater than today\\\'s date'); ");
		output.println("		document.f1.OPERAND_3.focus();");
		output.println("		return false;");
		output.println("	}");
		output.println("}");
		output.println("}");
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
			output.println("<div class=\"screen-description\">Advanced Shipping Notice (ASN)</div>");	

		
		wds_multi_form multiForm = new wds_multi_form (output, "main", "");
	    wds_form mainForm = multiForm.main_form();

		wds_form l_form =  multiForm.push_form("f1");
		l_form.setM_form_width("650");
		
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector	l_Supplier_lov			=	new Vector ();
		Vector	l_abc_lov				=	new Vector ();
		Vector	l_job_number_lov		=	new Vector ();
		Vector	l_screen_lov			=	new Vector ();
//Added by shrinivas for Phase 3
		Vector	l_receiving_dc_lov		=	new Vector ();
//Ends
		String[]	lstrArrOperands		=	new String[20];	
		String[]	lstrChangedValues	=	new String[14];	
		String		strStatus			=	"";	

		Map		v_Security_Data			=	new HashMap();
		Map		v_Bubble_Help			=	new HashMap();
		
		//=================== Getting Client =============================
		
		String		user_id					=	"";
		String		l_client				=	"";
		String		strSSM_NOM_ID			=	"";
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
		
		strSSM_NOM_ID	=	curPage.getParameterString("SSM_NOM_ID");
		strClient		=	curPage.getParameterString("CLIENT_ID");
		strModuleId		=	curPage.getParameterString("MODULEID");
		strMode			=	curPage.getParameterString("MODE");

		l_screen_lov	=	(Vector)session.getAttribute("SCREENLOV");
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

//-----------------------------JOB_NUMBER_LOV------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting JOB_NUMBER_LOV vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ASN.JOB_NUMBER_LOV",4);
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
	            l_job_number_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Serial Number", l_job_number_lov );
		}
//-----------------------------SUPPLIER_LOV------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting SUPPLIER_LOV vector</h3>");
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ASN.SUPPLIER_LOV",4);
    	l_sp2.setString(strClient); //1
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
	            l_Supplier_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Serial Number", l_Supplier_lov );
		}
//-----------------------------ABC_LOV------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting ABC_LOV vector</h3>");
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ASN.ABC_LOV",3);
    	int l_iIdxCur3 = l_sp3.setOutCursor(); //1
    	l_sp3.setOutString();		//2
		l_sp3.setOutString();       //3
    	l_sp3.execute();

		String errorCode3	= l_sp3.getOutString(2);
	 	String errorMsg3	= l_sp3.getOutString(3);
		
		if(errorCode3 != null && !errorCode3.equals("0")) 
		{
			throw new Exception(errorMsg1);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp3.getQuery();
	        l_sp3.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp3.exec_str());
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
			{
				l_abc_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
			}
			if( curPage.isDebug()) curPage.dump( output, "Serial Number", l_abc_lov );
		}


//-----------------------------RECEIVING_DC_LOV------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Receving_DC_LOV vector</h3>");
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ASN.RECEIVING_DC_LOV",4);
		l_sp3.setString(strClient);  //1
    	int l_iIdxCur_rec_dc3 = l_sp3.setOutCursor(); //2
    	l_sp3.setOutString();		//3
		l_sp3.setOutString();       //4
    	l_sp3.execute();

		String errorCode_recDc	= l_sp3.getOutString(2);
	 	String errorMsg_recDc	= l_sp3.getOutString(3);
		
		if(errorCode_recDc != null && !errorCode_recDc.equals("0")) 
		{
			throw new Exception(errorMsg_recDc);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp3.getQuery();
	        l_sp3.closeStmt();

       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp3.exec_str());
			
			for( int i = 0; i < l_sp1_query.num_rows(); ++i)
			{
				l_receiving_dc_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
			}
			
			if( curPage.isDebug()) curPage.dump( output, "RECEIVING DC", l_receiving_dc_lov );
		}






/********************************************************************************************************/

				


//=================== Getting data in Edit Mode ===================================	
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
	
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_ASN.LOAD_FORM",5,false);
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
			throw new Exception(errorMsg5);
		} 
		else 
		{
			wds_query l_sp1_query = l_sp2.getQuery();
			l_sp2.closeStmt();

			if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
			if(l_sp1_query.num_rows() > 0)
			{
				for( int i = 0; i < l_sp1_query.num_cols(); ++i)
				{								
						lstrArrOperands[i]	=	l_sp1_query.col( 0, i).getString();					
				}				
			}
			else
			{
				for( int i = 0; i < 20; i++)
						lstrArrOperands[i]	=	"";					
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

String sqlQuery = "SELECT\n" +
				"	N.purchase_vendor_id \"Supplier ID\",\n" + 
				"	to_char(I.next_receiving_date, 'MM/DD/YYYY') \"Expected Rec Date\",\n" + 
				"	I.quantity_reorder \"Expected Rec Qty\",\n" + 
				"	N.length \"Length\",\n" + 
				"	N.width \"Width\",\n" + 				
				"	N.height \"Height\",\n" + 
				"	N.weight \"Weight\",\n" + 				
				"	N.mailing_weight \"Mailing Weight\",\n" + 
				"	nvl(NF.premium_flag, 'N') \"Premium Flag\",\n" + 
				"	I.job_number \"Job Number\",\n" + 
				"	I.dc \"Receiving Dc\",\n" + 
				"	I.reorder_point \"Low Water\",\n" + 
				"	I.lead_time \"Lead Time\",\n" + 
				"	I.abc \"ABC\"\n" + 
				" FROM ssm_nomenclature       N,\n" + 
				"      ssm_nomenclature_flags NF,\n" + 
				"      ssm_inventory          I,\n" + 
				"      job_number             J,\n" + 
				"      client                 C\n" + 
				"WHERE N.ssm_nomenclature_id = (SELECT ssm_snapshot_id FROM ssm_nomenclature WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')\n" + 
				"  AND N.ssm_nomenclature_id = NF.ssm_nomenclature_id\n" + 
				"  AND N.ssm_nomenclature_id = I.ssm_nomenclature_id\n" + 
				"  AND N.client = J.client\n" + 
				"  AND I.job_number = J.job_number\n" + 
				"  AND N.client = C.client\n" + 
				"  AND N.client = (SELECT client FROM ssm_nomenclature ss WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')";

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
		
		if(v_Security_Data.get("SUPPLIER").equals("Y"))
		{
			multiForm.add(lobjElement= new wds_sel_query(l_form, false, "Supplier", "OPERAND_2", lstrArrOperands[2], false, l_Supplier_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("SUPPLIER").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[0].equals(lstrArrOperands[2]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[0].equals("XX"))
				{
					if(!lstrChangedValues[0].equals(""))
					{
						for(int j=0;j < l_Supplier_lov.size();j++)
						{
							wds_ro_pair strSupplierLov = (wds_ro_pair)l_Supplier_lov.get(j);
							if(strSupplierLov.first().equals(lstrChangedValues[0]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strSupplierLov.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_2", lstrArrOperands[2]));
		}
		
		if(v_Security_Data.get("EXCEPTED_RECIEVING_DATE").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_date(l_form, false, "Expected Receiving Date", "OPERAND_3", lstrArrOperands[3], false));
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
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
	
		if(v_Security_Data.get("EXCEPTED_RECIEVING_QTY").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Expected Receiving Qty", "OPERAND_4", lstrArrOperands[4], false, 5, 6)); 
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("EXCEPTED_RECIEVING_QTY").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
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
		
		if(v_Security_Data.get("LENGTH").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Length (in)", "OPERAND_5", lstrArrOperands[5], false, 5, 4));    			
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("LENGTH").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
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
		
		if(v_Security_Data.get("WIDTH").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Width (in)", "OPERAND_6", lstrArrOperands[8], false, 5, 4)); 			 			
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("WIDTH").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[4].equals("XX"))
			{
				if(!lstrChangedValues[4].equals(lstrArrOperands[8]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[4].equals(""))?l_value_changed:lstrChangedValues[4])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_6", lstrArrOperands[8]));
		}	

		if(v_Security_Data.get("HEIGHT").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Height (in)", "OPERAND_7", lstrArrOperands[7], false, 5, 4)); 					 			
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("HEIGHT").toString());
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
		
		if(v_Security_Data.get("WEIGHT").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Weight (lb)", "OPERAND_8", lstrArrOperands[6], false, 5, 4)); 
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("WEIGHT").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[6].equals("XX"))
			{
				if(!lstrChangedValues[6].equals(lstrArrOperands[6]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[6].equals(""))?l_value_changed:lstrChangedValues[6])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_8", lstrArrOperands[6]));
		}	
		
		if(v_Security_Data.get("MAILING_WEIGHT").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Mailing Weight (lb)", "OPERAND_9", lstrArrOperands[9], false, 5, 4)); 
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("MAILING_WEIGHT").toString());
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
		
		if(v_Security_Data.get("PREMIUM_SKU").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "Premium SKU", "OPERAND_10", lstrArrOperands[10], false));
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("PREMIUM_SKU").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[8].equals("XX"))
			{
				if(!lstrChangedValues[8].equals(lstrArrOperands[10]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[8].equals(""))?l_value_changed:lstrChangedValues[8])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_10", lstrArrOperands[10]));
		}	
		
//Added a new field Oversized SKU here - 43693
		if(v_Security_Data.get("OVERSIZED_FLAG").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_checkbox(l_form, false, "Oversized SKU", "OPERAND_16", lstrArrOperands[16], false));
   			lobjElement.setPopupHelpText(v_Bubble_Help.get("OVERSIZED_FLAG").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			
			/*if(!lstrChangedValues[16].equals("XX"))
			{
				if(!lstrChangedValues[8].equals(lstrArrOperands[10]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[8].equals(""))?l_value_changed:lstrChangedValues[8])+"&nbsp;&nbsp;</label>");
			}
			*/
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_16", lstrArrOperands[16]));
		}
//Ends 






		if(v_Security_Data.get("RECEIVING_JOB_NUMBER").equals("Y"))
		{
			multiForm.add(lobjElement= new wds_sel_query(l_form, false, "Receiving Job Number", "OPERAND_11", lstrArrOperands[11], false, l_job_number_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("RECEIVING_JOB_NUMBER").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[9].equals(lstrArrOperands[11]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[9].equals("XX"))
				{
					if(!lstrChangedValues[9].equals(""))
					{
						for(int j=0;j < l_job_number_lov.size();j++)
						{
							wds_ro_pair strJobNoLov = (wds_ro_pair)l_job_number_lov.get(j);
							if(strJobNoLov.first().equals(lstrChangedValues[9]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strJobNoLov.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_11", lstrArrOperands[11]));
		}

/*Changes done for the heat ticket 126072 */
		if(v_Security_Data.get("RECEIVING_DC").equals("Y"))
		{
			multiForm.add(lobjElement= new wds_sel_query(l_form, false, "Receiving DC", "OPERAND_12", lstrArrOperands[12], false, l_receiving_dc_lov));
			//lobjElement.setPopupHelpText(v_Bubble_Help.get("RECEIVING_DC").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			
			if(!lstrChangedValues[10].equals(lstrArrOperands[12]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[10].equals("XX"))
				{
					if(!lstrChangedValues[10].equals(""))
					{
						for(int j=0;j < l_receiving_dc_lov.size();j++)
						{
							wds_ro_pair strRecDcLov = (wds_ro_pair)l_receiving_dc_lov.get(j);
							if(strRecDcLov.first().equals(lstrChangedValues[10]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strRecDcLov.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_12", lstrArrOperands[12]));
		}

		if(v_Security_Data.get("LOW_WATER_MARK").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Low Water Mark", "OPERAND_13", lstrArrOperands[13], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("LOW_WATER_MARK").toString());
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
		
//Added by Shrinivas for 43694
		if(v_Security_Data.get("DAYS_TO_DEPLETE_REORDER_POINT").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Days to Depletion Low Water Mark", "OPERAND_18",lstrArrOperands[18], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("DAYS_TO_DEPLETE_REORDER_POINT").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
		/*	if(!lstrChangedValues[11].equals("XX"))
			{
				if(!lstrChangedValues[11].equals(lstrArrOperands[13]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[11].equals(""))?l_value_changed:lstrChangedValues[11])+"&nbsp;&nbsp;</label>");
			}
			*/
		}		
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_18", lstrArrOperands[18]));
		}
		

		if(v_Security_Data.get("LOW_WATER_CALCULATION_DAYS").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Low Water Calculation Days", "OPERAND_17", lstrArrOperands[17], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("LOW_WATER_CALCULATION_DAYS").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
		/*	if(!lstrChangedValues[11].equals("XX"))
			{
				if(!lstrChangedValues[11].equals(lstrArrOperands[13]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[11].equals(""))?l_value_changed:lstrChangedValues[11])+"&nbsp;&nbsp;</label>");
			}
			*/
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_17", lstrArrOperands[17]));
		}
		
//Ends

		if(v_Security_Data.get("REORDER_LEAD_TIME").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "Reorder Lead Time (day)", "OPERAND_14", lstrArrOperands[14], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("REORDER_LEAD_TIME").toString());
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
//Added by Shrinivas for 43694
		if(v_Security_Data.get("UNSPSC_CODE").equals("Y"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "UNSPSC Code", "OPERAND_19", lstrArrOperands[19], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("UNSPSC_CODE").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
		/*	if(!lstrChangedValues[11].equals("XX"))
			{
				if(!lstrChangedValues[11].equals(lstrArrOperands[13]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[11].equals(""))?l_value_changed:lstrChangedValues[11])+"&nbsp;&nbsp;</label>");
			}
			*/
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_19", lstrArrOperands[19]));
		}
				
//Ends
		if(v_Security_Data.get("A_B_C").equals("Y"))
		{
			multiForm.add(lobjElement= new wds_sel_query(l_form, false, "A/B/C", "OPERAND_15", lstrArrOperands[15], false, l_abc_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("A_B_C").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[13].equals(lstrArrOperands[15]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[13].equals("XX"))
				{
					if(!lstrChangedValues[13].equals(""))
					{
						for(int j=0;j < l_abc_lov.size();j++)
						{
							wds_ro_pair strABCLov = (wds_ro_pair)l_abc_lov.get(j);
							if(strABCLov.first().equals(lstrChangedValues[13]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strABCLov.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_15", lstrArrOperands[15]));
		}		
		
		multiForm.add(new wds_hidden(l_form, "CLIENT_ID", strClient));
		multiForm.add(new wds_hidden(l_form, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add(new wds_hidden(l_form, "MODULEID", strModuleId));		
		multiForm.add(new wds_hidden(l_form, "MODE", strMode));		
		multiForm.add(new wds_hidden(l_form, "ACTION", ""));		
				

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

	//	mainForm.m_table_class = "form-table-hide";	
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
<script>
	function processmain ( p_form, p_force, p_justValidate)
	{
		if(processf1())
		{
			document.pstf1.action = "action_custom_ssm_asn_request_p.jsp";
			document.pstf1.submit(); 
		}
	}	

	function processExit()
	{
			document.pstf1.action = "action_custom_ssm_search_request.jsp";
			document.pstf1.submit(); 
	}	

</script>