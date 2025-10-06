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
		
		session.removeAttribute("v_security_group_label");
		session.removeAttribute("v_category_label");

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
			output.println("<div class=\"screen-description\">Pricing</div>");	
		
		wds_multi_form multiForm = new wds_multi_form (output, "main", "");
	    wds_form mainForm = multiForm.main_form();

		wds_form l_form =  multiForm.push_form("f1");	
		l_form.setM_form_width("650");
    
    	
	//=============================================================================
	// Initialize the vectors
	//=============================================================================
	    
		Vector		l_screen_lov			=	new Vector ();

		String[]	lstrArrOperands			=	new String[7];	
		
		
		Map			v_Security_Data			=	new HashMap();
		Map			v_Bubble_Help			=	new HashMap();
		String[]	lstrChangedValues		=	new String[5];	

		String		strStatus				=	"";	
		String		user_id					=	"";
		String		l_client				=	"";
		String		strSSM_NOM_ID			=	"";
		String		strSKU					=	"";
		String		strClient				=	"";
		String		strModuleId				=	"";
		String		strMode					=	"";
		
		user_id				=	curPage.session().getValue("USER_ID");			
		l_client			=	curPage.session().getValue( "CLIENT");

		strClient			=	curPage.getParameterString("CLIENT_ID");
		strSSM_NOM_ID		=	curPage.getParameterString("SSM_NOM_ID");
		strModuleId			=	curPage.getParameterString("MODULEID");
		strMode				=	curPage.getParameterString("MODE");

		l_screen_lov		=	(Vector)session.getAttribute("SCREENLOV");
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
		


//=================== Loading Form===================================	
		if( curPage.isDebug()) output.println( "<h3>Getting Saved Data</h3>");
		
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMSSM_PRICING.LOAD_FORM",5,false);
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
				for( int i = 0; i < l_sp1_query.num_cols(); ++i)
				{					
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
//===================================================================================	
	String sqlQuery = "SELECT "       
				  +" N.unit_cost \"Unit Cost\","
				  +" N.pick_cost \"Pick Cost\","
				  +" Decode(NF.taxable,'T','Y',NULL,'N',NF.taxable) \"Taxable\","
				  +" Decode(NF.billable,'B','Y',NULL,'N',NF.billable) \"Billable\","
				  +" P.price \"Unit Price\""
			  +" FROM ssm_nomenclature       N,"
			  +" ssm_nomenclature_flags NF,"
			  +" ssm_price P"   
			 +" WHERE N.ssm_nomenclature_id = NF.ssm_nomenclature_id"
			 +"  AND N.ssm_nomenclature_id = P.ssm_nomenclature_id(+)"
			 +"  AND N.ssm_nomenclature_id = "
			 +" (SELECT ssm_snapshot_id FROM ssm_nomenclature WHERE ssm_nomenclature_id = '"+strSSM_NOM_ID+"')";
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

//===================================================================================	
		

		String		l_class				=	"class=\"help-button\" ";	
		String		l_value_changed 	= 	"Data Changed";
		/**
		 * Begin Form1
		 */	  
		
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
		
		if(v_Security_Data.get("SKU").equals("Y"))
		{
			if(strMode.equals("VIEW"))
			{
				multiForm.add(lobjElement = new wds_text(l_form, false, "SKU#", "SKUNUMBER", lstrArrOperands[1], false, 45, 40));
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}
			else
			{
				multiForm.add(lobjElement = new wds_text(l_form, true, "SKU#", "SKUNUMBER", lstrArrOperands[1], false, 45, 40));
				lobjElement.setNet47Compatible(false);					
			}

		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "SKUNUMBER", lstrArrOperands[1]));
		}
		
		if(v_Security_Data.get("UNIT_COST").equals("Y"))
		{	
			multiForm.add(lobjElement = new wds_money(l_form, false , "Unit Cost ($)","UNIT_COST",lstrArrOperands[2], false, 40));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("UNIT_COST").toString());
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
			multiForm.add(new wds_hidden(l_form, "UNIT_COST", lstrArrOperands[2]));
		}

		if(v_Security_Data.get("PICK_COST").equals("Y"))
		{	
			multiForm.add(lobjElement = new wds_money(l_form, false , "Pick Cost ($)","PICK_COST",lstrArrOperands[3], false, 40));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("PICK_COST").toString());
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
			multiForm.add(new wds_hidden(l_form, "PICK_COST", lstrArrOperands[3]));
		}

		if(v_Security_Data.get("TAXABLE").equals("Y"))
		{	
			multiForm.add(lobjElement = new wds_checkbox(l_form, false, "Taxable", "TAXABLE", lstrArrOperands[4], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("TAXABLE").toString());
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
			multiForm.add(new wds_hidden(l_form, "TAXABLE", lstrArrOperands[4]));
		}
		
		if(v_Security_Data.get("BILLABLE").equals("Y"))
		{	
			multiForm.add(lobjElement = new wds_checkbox(l_form, false, "Billable", "BILLABLE", lstrArrOperands[5], false));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("BILLABLE").toString());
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
			multiForm.add(new wds_hidden(l_form, "BILLABLE", lstrArrOperands[5]));
		}

		if(v_Security_Data.get("UNIT_PRICE").equals("Y"))
		{	
			multiForm.add(lobjElement = new wds_money(l_form, false , "Unit Price ($)","UNIT_PRICE",lstrArrOperands[6], false, 40));
			lobjElement.setPopupHelpText(v_Bubble_Help.get("UNIT_PRICE").toString());
			if(strMode.equals("VIEW"))
			{
				lobjElement.setMoreAttrib("readonly=readonly class=\"view-value\"");
			}

			if(!lstrChangedValues[4].equals("XX"))
			{
				if(!lstrChangedValues[4].equals(lstrArrOperands[6]) && !strMode.equals("VIEW"))
					lobjElement.setHelpText("<label style=\"background-color:yellow;font-size:8pt;\">&nbsp;&nbsp;"+((lstrChangedValues[4].equals(""))?l_value_changed:lstrChangedValues[4])+"&nbsp;&nbsp;</label>");
			}
		}
		else
		{
			multiForm.add(new wds_hidden(l_form, "UNIT_PRICE", lstrArrOperands[6]));
		}
			
		
		multiForm.add(new wds_hidden(l_form, "CLIENT_ID", strClient));
		multiForm.add(new wds_hidden(l_form, "SSM_NOM_ID", strSSM_NOM_ID));		
		multiForm.add(new wds_hidden(l_form, "ACTION", ""));		
		multiForm.add(new wds_hidden(l_form, "MODULEID", strModuleId));		
		multiForm.add(new wds_hidden(l_form, "MODE", strMode));		
				

		if( curPage.parameterExists( "self"))
			l_form.load_request( request);	
		
		l_form.render_all();
				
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
			document.pstf1.action = "action_custom_ssm_pricing_request_p.jsp";
			document.pstf1.submit(); 
		}
	}	

function processExit()
	{
			document.pstf1.action = "action_custom_ssm_search_request.jsp";
			document.pstf1.submit(); 
	}	


</script>