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
	wds_oracle_sp		l_sp5		=	null;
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
		
			
		output.println("function validateForm(actionName) {");
		output.println("if(actionName == 'EXIT')");
		output.println("{");
		output.println(" processExit(); ");	
		output.println("}");
		output.println("else");
		output.println("{");
		output.println("	if(!isAllBlank(document.f1.OPERAND_8.value))");
		output.println("	{");
		output.println("		if(!isNumeric(document.f1.OPERAND_8.value))");
		output.println("		{");
		output.println("			alert('UOM Quantity is invalid ');");
		output.println("			document.f1.OPERAND_8.focus();");
		output.println("			return false;");
		output.println("		}");
		output.println("	}");
		output.println("	if(!isAllBlank(document.f1.OPERAND_13.value))");
		output.println("	{");
		output.println("		if(!validateEmail(document.f1.OPERAND_13.value))");
		output.println("		{");
		output.println("			alert('Not a valid Email Address');");
		output.println("			document.f1.OPERAND_13.focus();");
		output.println("			return false;");
		output.println("		}");		
		output.println("	}");	

		output.println("	if(actionName == 'SENDTOCLIENT')");
		output.println("	{");
		
		output.println("		if(!isAllBlank(document.f1.OPERAND_24.value))");
		output.println("		{");
		output.println("			if(!validateEmail(document.f1.OPERAND_24.value))");
		output.println("			{");
		output.println("				alert('Not a valid Email Address');");
		output.println("				document.f1.OPERAND_24.focus();");
		output.println("				return false;");
		output.println("			}");		
		output.println("		}");		
		output.println("		else");		
		output.println("		{");		
		output.println("			alert('Vendor Email Address is required.');");
		output.println("			document.f1.OPERAND_24.focus();");
		output.println("			return false;");
		output.println("		}");

		output.println("		if(!isAllBlank(document.f1.OPERAND_13.value))");
		output.println("		{");
		output.println("			if(!validateEmail(document.f1.OPERAND_13.value))");
		output.println("			{");
		output.println("				alert('Not a valid Email Address');");
		output.println("				document.f1.OPERAND_13.focus();");
		output.println("				return false;");
		output.println("			}");		
		output.println("		}");		
		output.println("		else");		
		output.println("		{");		
		output.println("			alert('Client Email Address is required.');");
		output.println("			document.f1.OPERAND_13.focus();");
		output.println("			return false;");
		output.println("		}");

		


		output.println("	}");	

		output.println(" document.pstf1.ACTION.value = actionName;");
		output.println(" processmain(); ");			

		output.println("}");
		output.println("}");

		output.println(" function setValue(strVal) ");			
		output.println("{");
		output.println("document.pstf1.MODULEID.value = strVal;");
		output.println("");
		output.println("");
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
			output.println("<div class=\"screen-description\">Main SKU Attributes</div>");	

		
		wds_multi_form multiForm = new wds_multi_form (output, "main", "");
	    wds_form mainForm = multiForm.main_form();

		wds_form l_form =  multiForm.push_form("f1");
		l_form.setM_form_width("650");
		
	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    session.removeAttribute("SSM_STATUS");
		Vector		l_Sku_type_lov			=	new Vector ();
		Vector		l_department_lov		=	new Vector ();
		Vector		l_unitmeasure_lov		=	new Vector ();
		Vector		l_status_lov			=	new Vector ();
		Vector		l_screen_lov			=	new Vector ();
		Vector		l_screenAction_lov		=	new Vector ();


/***************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 06/30/2011
   PDS		:	97176
*/
	//	String[]	lstrArrOperands			=	new String[24];	
	//	String[]	lstrChangedValues		=	new String[13];	
		String[]	lstrArrOperands			=	new String[27];	
		String[]	lstrChangedValues		=	new String[15];	

/* Ends
*/
/***************************************************************************/



		String		strStatus				=	"";	
		Map			v_Security_Data			=	new HashMap();	
		Map			v_Bubble_Help			=	new HashMap();	
		
		
		String		user_id					=	"";
		String		l_client				=	"";
		String		strSSM_Nom_Id			=	"";
		String		strModuleId				=	"";
		String		strSsmStatus			=	"";
		String		strMode					=	"";
		String		strStockNumber			=	"";
		
		user_id								=	curPage.session().getValue("USER_ID");			
		l_client							=	curPage.session().getValue( "CLIENT");

//=================== Getting Client =============================
		if( curPage.parameterExists( "CLIENT"))
		{
			l_client = curPage.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		
		if(curPage.parameterExists( "CLIENT_ID"))
		{
			l_client						=	curPage.getParameterString( "CLIENT_ID");
		}
		
		strSSM_Nom_Id	=	(String)request.getParameter("SSM_NOM_ID");
		strMode			=	(String)request.getParameter("MODE");
		strStockNumber	=	(String)request.getParameter("STOCK_NUMBER");
		
		/*System.out.println("Main Page : strSSM_Nom_Id : " + strSSM_Nom_Id);
		System.out.println("Main Page : strMode : " + strMode);*/

/*********************************************************************************************/
//Getting Module Id

	strModuleId = l_db.db().selectValueString( "SELECT M.MODULE_ID FROM modules M,module_responsibilities MR, user_responsibilities UR WHERE M.MODULE_NAME = 'frmssm_main' AND M.MODULE_ID = MR.MODULE_ID AND M.enabled_flag = 'Y' AND M.module_type = 'WEB05' AND MR.query_flag = 'Y' AND MR.responsibility_id = UR.responsibility_id AND UR.user_id = GEM_SECURITY_LOGON_PKG.GetUser AND UR.enabled_flag = 'Y'"); 

	m_log.debug("Module Id : " + strModuleId);
	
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
		

	//	if( curPage.isDebug()) curPage.dump( output, "Security Data", v_Security_Data );

//----------------------------------SKU TYpe------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting SKU Type vector</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_MAIN.SKU_TYPE_LOV",3);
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
	            l_Sku_type_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "SKU Type", l_Sku_type_lov );
		}
//----------------------------------Department------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Department vector</h3>");
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_MAIN.SKU_DEPARTMENT_LOV",4);
		l_sp2.setString(l_client);	 //1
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
	            l_department_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Department", l_department_lov );
		}
//----------------------------------SKU Status------------------------------------------		
		if( curPage.isDebug()) output.println( "<h3>Getting SKU Status vector</h3>");
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_MAIN.SKU_STATUS_LOV",3);
    	int l_iIdxCur3 = l_sp3.setOutCursor(); //1
    	l_sp3.setOutString();		//2
		l_sp3.setOutString();       //3
    	l_sp3.execute();

		String errorCode3	= l_sp3.getOutString(2);
	 	String errorMsg3	= l_sp3.getOutString(3);
		
		if(errorCode3 != null && !errorCode3.equals("0")) 
		{
			throw new Exception(errorMsg3);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp3.getQuery();
	        l_sp3.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp3.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_status_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "SKU Status", l_status_lov );
		}
//----------------------------------UOFM------------------------------------------		
		if( curPage.isDebug()) output.println( "<h3>Getting UOFM vector</h3>");
    	l_sp4 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_MAIN.SKU_UOFM_LOV",5);
		l_sp4.setString(l_client);	
		l_sp4.setString(strStockNumber);	

    	int l_iIdxCur4 = l_sp4.setOutCursor(); //3
    	l_sp4.setOutString();		//4
		l_sp4.setOutString();       //5
    	l_sp4.execute();

		String errorCode4	= l_sp4.getOutString(4);
	 	String errorMsg4	= l_sp4.getOutString(5);
		
		if(errorCode4 != null && !errorCode4.equals("0")) 
		{
			throw new Exception(errorMsg4);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp4.getQuery();
	        l_sp4.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp4.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_unitmeasure_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "UOFM", l_unitmeasure_lov );
		}



/*		if( curPage.isDebug()) output.println( "<h3>Getting UOFM vector</h3>");
    	l_sp4 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_MAIN.SKU_UOFM_LOV",3);
    	int l_iIdxCur4 = l_sp4.setOutCursor(); //1
    	l_sp4.setOutString();		//2
		l_sp4.setOutString();       //3
    	l_sp4.execute();

		String errorCode4	= l_sp4.getOutString(2);
	 	String errorMsg4	= l_sp4.getOutString(3);
		
		if(errorCode4 != null && !errorCode4.equals("0")) 
		{
			throw new Exception(errorMsg4);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp4.getQuery();
	        l_sp4.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp4.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_unitmeasure_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "UOFM", l_unitmeasure_lov );
		}
*/
//------------------------------------------------------------------------------------------
		if( curPage.isDebug()) output.println( "<h3>Getting Screen vector</h3>");
    	l_sp5 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_INIT.GET_SCREEN_LOV",4);
    	l_sp5.setString(strSSM_Nom_Id);			//1
		int l_iIdxCur6 = l_sp5.setOutCursor();	//2
    	l_sp5.setOutInt();						//3
		l_sp5.setOutString();					//4
    	l_sp5.execute();

		String errorCode6	= l_sp5.getOutString(3);
	 	String errorMsg6	= l_sp5.getOutString(4);
		
		if(errorCode6 != null && !errorCode6.equals("0")) 
		{
			throw new Exception(errorMsg6);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp5.getQuery();
	        l_sp5.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp5.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_screen_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	          
				l_screenAction_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 2).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "SCREEN LOV", l_screen_lov );
		}


/**************************************************************************************/
				
//=================== Getting data in Edit Mode =======================================	
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_MAIN.LOAD_FORM",5,false);
		l_sp2.setString(l_client);				//1    	Client
		l_sp2.setString(strSSM_Nom_Id);			//2    	SSM_NOM_ID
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
			

			for( int i = 0; i < l_sp1_query.num_cols(); ++i)
			{						
					lstrArrOperands[i]	=	l_sp1_query.col( 0, i).getString();			
					System.out.println("lstrArrOperands["+i+"] ==================== : " + l_sp1_query.col( 0, i).getString());
			}				
		} 
		
	//=================== End data in Edit Mode ===================================	
	//=============================================================================
System.out.println("====================1");
	/*if(!strMode.equals("NEW"))
	{*/
		String sqlQuery = "SELECT "
								+" N.description \"description\","  //0
								+" N.Type,"							//1
								+" N.department \"Department\","	//2
								+" replace(N.UNIT_OF_MEASURE,'SHEE','SHEET') \"Unit_of_Measure\","	//3
								+" N.uofm_quantity \"UofM Quantity\","	//4
								+" N.uofm_description \"UofM Description\","	//5
								+" NF.print_on_demand \"POD\","	//6
								+" NF.dropship_flag \"Dropship\","	//7
								+" N.comments \"Comments\","	//8
								+" N.ssm_contact_email \"Contact Email Address\","	//9
								+" N.ssm_comments \"Comments to Approver\","	//10
								+" n.status \"SKU_Status\","	//11
								+" n.upc \"UPC\","     //12
								+" NF.FULFILLABLE_FLAG \"Fulfillable\"," //13
								+" n.RECEIVING_NOTES \"Receiving Notes\"" //14
						+" FROM "
							+"ssm_nomenclature N, ssm_nomenclature_flags NF "
						+" WHERE "
							+" NF.ssm_nomenclature_id = N.ssm_nomenclature_id and"
							+" N.ssm_nomenclature_id = " 
							+" (SELECT ssm_snapshot_id FROM ssm_nomenclature WHERE ssm_nomenclature_id = '"+strSSM_Nom_Id+"')";
System.out.println("====================2");		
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

System.out.println("====================3");				
	/*}
	else
	{
		for( int i = 0; i < 11; ++i)
		{						
			lstrChangedValues[i]	=	"";		
		}	
	}
*/
	//System.out.println(lstrChangedValues[8]);
	//=============================================================================
		strSsmStatus					=	lstrArrOperands[2];
		String		l_class				=	"class=\"help-button\" ";	
		String		l_value_changed 	= 	"Data Changed";
		
		
		/**
		 * Begin Form1
		 */
	  //  wds_form form1 = multiForm.push_form("f1");
System.out.println("====================4");		
		wds_element lobjElement =	null;	
		wds_button l_button		=	null;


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
System.out.println("====================5");		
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
System.out.println("====================6");
		if(v_Security_Data.get("SSM_STATUS").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement=new wds_text(l_form, false, "Modification Status", "OPERAND_2", lstrArrOperands[2], false, 40, 60)); 
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement=new wds_text(l_form, true, "Modification Status", "OPERAND_2", lstrArrOperands[2], false, 40, 60)); 
				lobjElement.setNet47Compatible(false);
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_2", lstrArrOperands[2]));
		}
System.out.println("====================7");		
		if(v_Security_Data.get("SKU_DESCRIPTION").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_text(l_form, false, "SKU Description", "OPERAND_3", lstrArrOperands[3], false, 40, 60));				
			lobjElement.setPopupHelpText(v_Bubble_Help.get("SKU_DESCRIPTION").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			
			if(!lstrChangedValues[0].equals("XX"))
			{
				if(!lstrChangedValues[0].equals(lstrArrOperands[3]) && !strMode.equals("VIEW"))
				{				
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[0].equals(""))?l_value_changed:lstrChangedValues[0])+"&nbsp;&nbsp;</label>");
				}
			}
		
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_3", lstrArrOperands[3]));
		}

System.out.println("====================8");		
		if(v_Security_Data.get("SKU_STATUS").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_sel_query(l_form, false, "SKU Status", "OPERAND_4", lstrArrOperands[4], false, l_status_lov));	
			if(strMode.equals("VIEW") || strMode.equals("NEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[11].equals(lstrArrOperands[4]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[11].equals("XX"))
				{
					if(!lstrChangedValues[11].equals(""))
					{
						
						for(int j=0;j < l_status_lov.size();j++)
						{
							wds_ro_pair strSkuStatus = (wds_ro_pair)l_status_lov.get(j);
							if(strSkuStatus.first().equals(lstrChangedValues[11]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strSkuStatus.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_4", lstrArrOperands[4]));
		}
System.out.println("====================9");		
		if(v_Security_Data.get("SKU_TYPE").equals("Y"))
		{
			multiForm.add(lobjElement =  new wds_sel_query(l_form, false, "SKU Type", "OPERAND_5", lstrArrOperands[5], false, l_Sku_type_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("SKU_TYPE").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}

			if(strMode.equals("EDIT"))
			{
				if(!lstrArrOperands[22].equals(""))
				{
					if((lstrArrOperands[5].equals("K") || lstrArrOperands[5].equals("C")))
					{
						lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
					}
				}
			}

			if(!lstrChangedValues[1].equals(lstrArrOperands[5]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[1].equals("XX"))
				{
					if(!lstrChangedValues[1].equals(""))
					{
						
						for(int j=0;j < l_Sku_type_lov.size();j++)
						{
							wds_ro_pair strType = (wds_ro_pair)l_Sku_type_lov.get(j);
							if(strType.first().equals(lstrChangedValues[1]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strType.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_5", lstrArrOperands[5]));
		}
System.out.println("====================10");		
		if(v_Security_Data.get("DEPARTMENT").equals("Y"))
		{
			multiForm.add(lobjElement =  new wds_sel_query(l_form, false, "Department", "OPERAND_6", lstrArrOperands[6], false, l_department_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("DEPARTMENT").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!(lstrChangedValues[2].trim()).equals(lstrArrOperands[6].trim()) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[2].equals("XX"))
				{
					if(!lstrChangedValues[2].equals(""))
					{
						for(int j=0;j < l_department_lov.size();j++)
						{
							wds_ro_pair strType = (wds_ro_pair)l_department_lov.get(j);
							if(strType.first().equals(lstrChangedValues[2].trim()))				
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strType.second()+"&nbsp;&nbsp;</label>");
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
System.out.println("====================11");		
		if(v_Security_Data.get("UM").equals("Y"))
		{
			multiForm.add(lobjElement =  new wds_sel_query(l_form, false, "Unit of Measure", "OPERAND_7", lstrArrOperands[7], false, l_unitmeasure_lov));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("UM").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			
			if(!lstrChangedValues[3].equals(lstrArrOperands[7]) && !strMode.equals("VIEW"))
			{
				if(!lstrChangedValues[3].equals("XX"))
				{
					if(!lstrChangedValues[3].equals(""))
					{
						for(int j=0;j < l_unitmeasure_lov.size();j++)
						{
							wds_ro_pair strType = (wds_ro_pair)l_unitmeasure_lov.get(j);
							if(strType.first().equals(lstrChangedValues[3]))
								lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+strType.second()+"&nbsp;&nbsp;</label>");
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_7", lstrArrOperands[7]));
		}
System.out.println("====================12");		
		if(v_Security_Data.get("UM_QTY").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_text(l_form, false, "UOM Quantity", "OPERAND_8", lstrArrOperands[8], false, 5, 4)); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("UM_QTY").toString());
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
			multiForm.add(new wds_hidden(l_form, "OPERAND_8", lstrArrOperands[8]));
		}
System.out.println("====================13");
		
		if(v_Security_Data.get("UM_DESC").equals("Y"))
		{
			if(v_Security_Data.get("DISPLAY_APPROVE_BTN").equals("N"))
				multiForm.add(lobjElement=new wds_text(l_form, true, "UOM Description", "OPERAND_9", lstrArrOperands[9], false, 40, 240)); 
			else
				multiForm.add(lobjElement=new wds_text(l_form, false, "UOM Description", "OPERAND_9", lstrArrOperands[9], false, 40, 240)); 

			lobjElement.setPopupHelpText(v_Bubble_Help.get("UM_DESC").toString());
			lobjElement.setNet47Compatible(false);	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[5].equals("XX"))
			{
				if(!lstrChangedValues[5].equals(lstrArrOperands[9]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[5].equals(""))?l_value_changed:lstrChangedValues[5])+"&nbsp;&nbsp;</label>");
			}			
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_9", lstrArrOperands[9]));
		}
System.out.println("====================14");		
		if(v_Security_Data.get("UPC").equals("Y"))
		{
			if(v_Security_Data.get("DISPLAY_APPROVE_BTN").equals("N"))
				multiForm.add(lobjElement=new wds_text(l_form, true, "UPC", "OPERAND_22", lstrArrOperands[23], false, 40, 240));
			else
				multiForm.add(lobjElement=new wds_text(l_form, false, "UPC", "OPERAND_22", lstrArrOperands[23], false, 40, 240));

			lobjElement.setPopupHelpText(v_Bubble_Help.get("UPC").toString());
			lobjElement.setNet47Compatible(false);	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[12].equals("XX"))
			{
				if(!lstrChangedValues[12].equals(lstrArrOperands[23]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[12].equals(""))?l_value_changed:lstrChangedValues[12])+"&nbsp;&nbsp;</label>");
			}			
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_22", lstrArrOperands[23]));
		}
System.out.println("====================15");
		if(v_Security_Data.get("POD").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_checkbox(l_form, false, "POD SKU", "OPERAND_10", lstrArrOperands[10], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("POD").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[6].equals("XX"))
			{
				if(!lstrChangedValues[6].equals(lstrArrOperands[10]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[6].equals(""))?l_value_changed:lstrChangedValues[6])+"&nbsp;&nbsp;</label>");
			}
			
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_10", lstrArrOperands[10]));
		}
System.out.println("====================16");		
		if(v_Security_Data.get("DROPSHIP").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_checkbox(l_form, false, "Dropship SKU", "OPERAND_11", lstrArrOperands[11], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("DROPSHIP").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			if(!lstrChangedValues[7].equals("XX"))
			{
				if(!lstrChangedValues[7].equals(lstrArrOperands[11]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[7].equals(""))?l_value_changed:lstrChangedValues[7])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_11", "N"));
			//multiForm.add(new wds_hidden(l_form, "OPERAND_11", lstrArrOperands[11]));
		}
System.out.println("====================17 : " +v_Security_Data.get("FULFILLABLE") );
System.out.println("====================17 : " +v_Bubble_Help.get("FULFILLABLE"));
System.out.println("====================17 : " +lstrArrOperands[24] );
/***************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 06/30/2011
   PDS		:	97176
*/
		if(v_Security_Data.get("FULFILLABLE").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_checkbox(l_form, false, "Archway Fulfillable SKU", "OPERAND_23", lstrArrOperands[24], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("FULFILLABLE").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("disabled class=\"ro-value\"");
			}
			/*if(!lstrChangedValues[13].equals("XX"))
			{
				if(!lstrChangedValues[13].equals(lstrArrOperands[24]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[7].equals(""))?l_value_changed:lstrChangedValues[7])+"&nbsp;&nbsp;</label>");
			}*/
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_23", "N"));
		}

/* Ends
*/
/***************************************************************************/
  	
System.out.println("====================18");

		if(v_Security_Data.get("SKU_COMMENTS").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_textarea(l_form, false, "Comments", "OPERAND_12", lstrArrOperands[12], false, 4000, 5,90,"Soft")); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("SKU_COMMENTS").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[8].equals("XX"))
			{
				if(!lstrChangedValues[8].equals(lstrArrOperands[12]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp; "+((lstrChangedValues[8].equals(""))?l_value_changed:lstrChangedValues[8])+"&nbsp;&nbsp;</label>");
			}
			
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_12", lstrArrOperands[12]));
		}
System.out.println("====================19");
/********************************************************************************************************************/
/* Start
   Added by : 	Shrinivas Jagtap on 07/19/2011
   PDS		:	Vendor to client email (second SSM)
*/
		if(v_Security_Data.get("VENDOR_ADDRESS").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_text(l_form, false, "Vendor Email Address", "OPERAND_24", lstrArrOperands[25], false, 40, 500)); 		
			lobjElement.setPopupHelpText(v_Bubble_Help.get("VENDOR_ADDRESS").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			/*if(!lstrChangedValues[9].equals("XX"))
			{
				if(!lstrChangedValues[9].equals(lstrArrOperands[13]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[9].equals(""))?l_value_changed:lstrChangedValues[9])+"&nbsp;&nbsp;</label>");
			}*/
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_24", lstrArrOperands[25]));
		}
	
System.out.println("====================20");		
		if(v_Security_Data.get("CONTACT_ADDRESS").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_text(l_form, false, "Client Email Address", "OPERAND_13", lstrArrOperands[13], false, 40, 500)); 		
			lobjElement.setPopupHelpText(v_Bubble_Help.get("CONTACT_ADDRESS").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[9].equals("XX"))
			{
				if(!lstrChangedValues[9].equals(lstrArrOperands[13]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[9].equals(""))?l_value_changed:lstrChangedValues[9])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_13", lstrArrOperands[13]));
		}
/* Ends
*/
/********************************************************************************************************************/			
System.out.println("====================21");
		if(v_Security_Data.get("CONTACT_COMMENTS").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_textarea(l_form, false, "Comments to Approver", "OPERAND_14", lstrArrOperands[14], false, 4000, 5,90,"Soft")); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("CONTACT_COMMENTS").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[10].equals("XX"))
			{
				if(!lstrChangedValues[10].equals(lstrArrOperands[14]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[10].equals(""))?l_value_changed:lstrChangedValues[10])+"&nbsp;&nbsp;</label>");
			}
			
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_14", lstrArrOperands[14]));
		}


// Start 30 May 2014

System.out.println("====================21.1");
		if(v_Security_Data.get("RECEIVING_COMMENTS").equals("Y"))
		{
			multiForm.add(lobjElement = new wds_textarea(l_form, false, "Receiving Comments", "OPERAND_25", lstrArrOperands[26], false, 4000, 5,90,"Soft")); 
			lobjElement.setPopupHelpText(v_Bubble_Help.get("RECEIVING_COMMENTS").toString());	
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			if(!lstrChangedValues[14].equals("XX"))
			{
				if(!lstrChangedValues[14].equals(lstrArrOperands[26]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[14].equals(""))?l_value_changed:lstrChangedValues[14])+"&nbsp;&nbsp;</label>");
			}
			
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_25", lstrArrOperands[26]));
		}
		System.out.println("====================21.2");


		
		if(v_Security_Data.get("SSM_OPEN_DATE").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement=new wds_text(l_form, false, "SSM Open Date / User", "OPERAND_15", lstrArrOperands[15], false, 10, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
				
				wds_element l_e_openDate = null;
				l_e_openDate = new wds_text(l_form, false, "", "OPERAND_16", lstrArrOperands[16], false,15,40);
				l_e_openDate.setM_text_hidden("SSM Open Date");
				l_e_openDate.setAppend();
				l_e_openDate.setMoreAttrib("readonly=readonly class=\"view-value\"");				
				multiForm.add(l_e_openDate);
			}
			else
			{
				multiForm.add(lobjElement=new wds_text(l_form, true, "SSM Open Date / User", "OPERAND_15", lstrArrOperands[15], false, 10, 40));
				lobjElement.setNet47Compatible(false);	
				
				wds_element l_e_openDate = null;
				l_e_openDate = new wds_text(l_form, true, "", "OPERAND_16", lstrArrOperands[16], false,15,40);
				l_e_openDate.setNet47Compatible(false);
				l_e_openDate.setM_text_hidden("SSM Open Date");
				l_e_openDate.setAppend();
				
				multiForm.add(l_e_openDate);
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_15", lstrArrOperands[15]));
			multiForm.add(new wds_hidden(l_form, "OPERAND_16", lstrArrOperands[16]));
		}

		if(v_Security_Data.get("SSM_SENT_DATE").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement=new wds_text(l_form, false, "SSM Sent Date / User", "OPERAND_17", lstrArrOperands[17], false, 10, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
				
				wds_element l_e_sentDate = null;
				l_e_sentDate = new wds_text(l_form, false, "", "OPERAND_18", lstrArrOperands[18], false,15,40);				
				l_e_sentDate.setM_text_hidden("SSM Sent Date");
				l_e_sentDate.setAppend();
				l_e_sentDate.setMoreAttrib("readonly=readonly class=\"ro-value\"");				
				multiForm.add(l_e_sentDate);		
			}
			else
			{
				
				multiForm.add(lobjElement=new wds_text(l_form, true, "SSM Sent Date / User", "OPERAND_17", lstrArrOperands[17], false, 10, 40));
				lobjElement.setNet47Compatible(false);				

				wds_element l_e_sentDate = null;
				l_e_sentDate = new wds_text(l_form, true, "", "OPERAND_18", lstrArrOperands[18], false,15,40);
				l_e_sentDate.setNet47Compatible(false);
				l_e_sentDate.setM_text_hidden("SSM Sent Date");
				l_e_sentDate.setAppend();
				multiForm.add(l_e_sentDate);		
			}

		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_17", lstrArrOperands[17]));
			multiForm.add(new wds_hidden(l_form, "OPERAND_18", lstrArrOperands[18]));
		}	
		
		if(v_Security_Data.get("SSM_REJECT_DATE").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement=new wds_text(l_form, false, "SSM Rejected Date / User", "OPERAND_19", lstrArrOperands[19], false, 10, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");

				wds_element l_e_rejectDate = null;
				l_e_rejectDate = new wds_text(l_form, false, "", "OPERAND_20", lstrArrOperands[20], false,15,40);				
				l_e_rejectDate.setM_text_hidden("SSM Rejected Date");
				l_e_rejectDate.setAppend();
				if(strMode.equals("VIEW"))
				{
					l_e_rejectDate.setMoreAttrib("readonly=readonly class=\"view-value\"");
				}
				multiForm.add(l_e_rejectDate);		
			}
			else
			{
				multiForm.add(lobjElement=new wds_text(l_form, true, "SSM Rejected Date / User", "OPERAND_19", lstrArrOperands[19], false, 10, 40));
				lobjElement.setNet47Compatible(false);
				
				wds_element l_e_rejectDate = null;
				l_e_rejectDate = new wds_text(l_form, true, "", "OPERAND_20", lstrArrOperands[20], false,15,40);
				l_e_rejectDate.setNet47Compatible(false);
				l_e_rejectDate.setM_text_hidden("SSM Rejected Date");
				l_e_rejectDate.setAppend();
				multiForm.add(l_e_rejectDate);		
			}

		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "OPERAND_19", lstrArrOperands[19]));
			multiForm.add(new wds_hidden(l_form, "OPERAND_20", lstrArrOperands[20]));
		}	
		

		if(strMode.equals("VIEW"))
		{
			multiForm.add(lobjElement=new wds_text(l_form, false, "SKU Creation Date", "OPERAND_21", lstrArrOperands[21], false, 10, 40));
			lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
		}
		else
		{
			multiForm.add(lobjElement=new wds_text(l_form, true, "SKU Creation Date", "OPERAND_21", lstrArrOperands[21], false, 10, 40));
			lobjElement.setNet47Compatible(false);	
	
		}
	

System.out.println("====================22");


		multiForm.add(new wds_hidden(l_form, "CLIENT_ID", l_client));
		multiForm.add(new wds_hidden(l_form, "SSM_NOM_ID", strSSM_Nom_Id));		
		multiForm.add(new wds_hidden(l_form, "ACTION", ""));
		multiForm.add(new wds_hidden(l_form, "MODULEID", strModuleId));
		multiForm.add(new wds_hidden(l_form, "MODE", strMode));

		session.setAttribute("SSM_STATUS", strSsmStatus);		
		session.setAttribute("ACTIONLOV",l_screenAction_lov);
		session.setAttribute("SCREENLOV",l_screen_lov);				

		if( curPage.parameterExists( "self"))
			l_form.load_request( request);	

		multiForm.render_all();
		
//		DISPLAY_SEND_CLIENT_BTN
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

		//output.println("<script language=\"JavaScript\"> document.f1.OPERAND_4.disabled = true;</script>"); 
//=====================Added the Buttons ===================================	
	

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
			document.pstf1.action = "action_custom_ssm_item_setup_request_p.jsp";
			document.pstf1.submit(); 
		}
	}	

	function processExit()
	{
			document.pstf1.action = "action_custom_ssm_search_request.jsp";
			document.pstf1.submit(); 
	}
	
</script>