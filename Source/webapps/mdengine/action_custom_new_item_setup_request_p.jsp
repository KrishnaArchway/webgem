<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,java.io.FileInputStream
,java.io.FileOutputStream
,java.io.*" %> 

<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out);
	wds_oracle_sp sp = null;
	wds_oracle_sp sp1 = null;
	mde_custom_page custPage = null;
	
	
	
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		
		custPage            =	new mde_custom_page (curPage, output);



		String		strClient			=		curPage.getParameterString("CLIENT");
		String		strMode				=		curPage.getParameterString("MODE");
		String		strAsnNomId			=		curPage.getParameterString("ASN_NOM_ID");	
		String		strAction			=		curPage.getParameterString("ACTION");

		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};	
		String		strURL				=		"";	
		String		errorMsg			=		"";
		ArrayList	a_list				=		new ArrayList();
		Vector		lstrArrOperands		=		new Vector();

		String		strImageFlag		=		"N";

		if(strAsnNomId.equals("") || strAsnNomId==null)
			strAsnNomId="";
				
		lstrArrOperands.add(curPage.getParameterString("CLIENT" ));			
		lstrArrOperands.add(curPage.getParameterString("OPERAND_1"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_2"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_3"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_4"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_5"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_6"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_7"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_8"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_9"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_10"));
//Start - Added by Shrinivas on 29-Oct -2008		
		if(curPage.parameterExists("OPERAND_11"))
		{
			lstrArrOperands.add(curPage.getParameterString("OPERAND_11"));
		}
		else
		{
			lstrArrOperands.add(session.getAttribute("SUPPLIER"));
		}
	//	lstrArrOperands.add(curPage.getParameterString("OPERAND_11"));
//End - Added by Shrinivas on 29-Oct -2008		
		lstrArrOperands.add(curPage.getParameterString("OPERAND_12"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_13"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_14"));
		
		//if(curPage.getParameterString("OPERAND_15").length() > 0)
			//strImageFlag="Y";

		lstrArrOperands.add(strImageFlag);	

		
		if(curPage.parameterExists("OPERAND_16"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_16"));
		else
			lstrArrOperands.add("N");

		if(curPage.parameterExists("OPERAND_17"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_17"));
		else
			lstrArrOperands.add("N");

		if(curPage.parameterExists("OPERAND_18"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_18"));
		else
			lstrArrOperands.add("N");

		if(curPage.parameterExists("OPERAND_19"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_19"));
		else
			lstrArrOperands.add("N");

		if(curPage.parameterExists("OPERAND_20"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_20"));
		else
			lstrArrOperands.add("N");

		if(curPage.parameterExists("OPERAND_21"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_21"));
		else
			lstrArrOperands.add("N");
		

		if(curPage.getParameterString("OPERAND_22").equals("-null-"))
			lstrArrOperands.add("");
		else
			lstrArrOperands.add(curPage.getParameterString("OPERAND_22"));
		
		if(curPage.parameterExists("OPERAND_23"))
			lstrArrOperands.add(curPage.getParameterString("OPERAND_23"));
		else
			lstrArrOperands.add("N");

		lstrArrOperands.add(curPage.getParameterString("OPERAND_24"));
		lstrArrOperands.add(curPage.getParameterString("OPERAND_25"));
		
		
		for(int j=26;j<50;j++)
		{
			lstrArrOperands.add("null");
		}
		
		a_list.add(lstrArrOperands);
		
		/*for(int i=1;i<26;i++)
		{
				if(i!=15)
				session.setAttribute("OPERAND_"+i,curPage.getParameterString("OPERAND_"+i));
		}*/
		
		String l_SQLMsg   = "";
		
		if(strAction.equals("SENDFORAUTHORIZATION"))
		{
			
			//Create oracle stored procedure object
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.SAVE_SKU_INFO",6,false);
			sp.setString(strClient);		//1   		
			sp.setArray(a_list,strDiscriptorParam); //2	
			sp.setString(strMode);			//3
			sp.setString(strAsnNomId);	//4		
			sp.setOutInt();					//5 error code
			sp.setOutString();				//6 error msg
			sp.execute();		
			
			int errorCode	= sp.getOutInt(5);
			errorMsg		= sp.getOutString(6);

			String asn_nom_id="";
			if(errorCode == 0)
			{
				sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.SEND_FOR_AUTHORIZATION",4,false);
				sp1.setString(strClient);		//1   		
				sp1.setString(strAsnNomId);		//2		
				sp1.setOutInt();					//3 error code
				sp1.setOutString();				//4 error msg
				sp1.execute();
				int errorCode1	=	sp1.getOutInt(3);
				errorMsg		=	sp1.getOutString(4);

				if(errorCode1 == 0)
				{
						session.setAttribute("ASN_NOM_ID",strAsnNomId);			
						session.setAttribute("MODE","EDIT");
										
						strURL	=	"action_custom_new_item_setup_request.jsp";				
				}	
				else
				{					
					strURL	=	"";							
				}	
			}
		 }
		else if(strAction.equals("APPROVE"))
		{
			//Create oracle stored procedure object
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.SAVE_SKU_INFO",6,false);
			sp.setString(strClient);		//1   		
			sp.setArray(a_list,strDiscriptorParam); //2	
			sp.setString(strMode);			//3
			sp.setString(strAsnNomId);	//4		
			sp.setOutInt();					//5 error code
			sp.setOutString();				//6 error msg
			sp.execute();		
			
			int errorCode	= sp.getOutInt(5);
			errorMsg		= sp.getOutString(6);

			String asn_nom_id="";
			if(errorCode == 0)
			{
					sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.APPROVED",4,false);
					sp1.setString(strClient);		//1   		
					sp1.setString(strAsnNomId);		//2		
					sp1.setOutInt();					//3 error code
					sp1.setOutString();				//4 error msg
					sp1.execute();
					int errorCode1		=	sp1.getOutInt(3);
					errorMsg			=	sp1.getOutString(4);
				
					if(errorCode1 == 0)
					{
							session.setAttribute("ASN_NOM_ID",strAsnNomId);			
							session.setAttribute("MODE","EDIT");			
							
							strURL	=	"action_custom_new_item_setup_request.jsp";				
					}	
					else
					{					
						strURL	=	"";			
					}
			}
			else
			{
				strURL	=	"";	
			}
		}
		else if(strAction.equals("REJECT"))
		{
			//Create oracle stored procedure object
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.SAVE_SKU_INFO",6,false);
			sp.setString(strClient);		//1   		
			sp.setArray(a_list,strDiscriptorParam); //2	
			sp.setString(strMode);			//3
			sp.setString(strAsnNomId);	//4		
			sp.setOutInt();					//5 error code
			sp.setOutString();				//6 error msg
			sp.execute();		
			
			int errorCode	= sp.getOutInt(5);
			errorMsg		= sp.getOutString(6);

			String asn_nom_id="";
			if(errorCode == 0)
			{
				sp1 = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.REJECT_REQUEST",4,false);
				sp1.setString(strClient);		//1   		
				sp1.setString(strAsnNomId);		//2		
				sp1.setOutInt();					//3 error code
				sp1.setOutString();				//4 error msg
				sp1.execute();
				int errorCode1		=	sp1.getOutInt(3);
				errorMsg			=	sp1.getOutString(4);
			
				if(errorCode1 == 0)
				{
						session.setAttribute("ASN_NOM_ID",strAsnNomId);			
						session.setAttribute("MODE","EDIT");			
						
						strURL	=	"action_custom_new_item_setup_request.jsp";				
				}	
				else
				{					
					strURL	=	"";			
				}
			}
			else
			{
				strURL	=	"";	
			}
		}
		else if(strAction.equals("CANCEL"))
		{
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.CANCEL_REQUEST",4,false);
			sp.setString(strClient);		//1   		
			sp.setString(strAsnNomId);		//2		
			sp.setOutInt();					//3 error code
			sp.setOutString();				//4 error msg
			sp.execute();
			int errorCode		=	sp.getOutInt(3);
			errorMsg			=	sp.getOutString(4);

			if(errorCode == 0)
			{
					session.setAttribute("ASN_NOM_ID",strAsnNomId);			
					session.setAttribute("MODE","EDIT");		
				
					strURL	=	"action_custom_new_item_setup_request.jsp";				
			}	
			else
			{					
				strURL	=	"";			
			}
		}
		else if(strAction.equals("SAVE"))
		{

			//Create oracle stored procedure object
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMITEMSETUP.SAVE_SKU_INFO",6,false);
			sp.setString(strClient);		//1   		
			sp.setArray(a_list,strDiscriptorParam); //2	
			sp.setString(strMode);			//3
			if(strAsnNomId.equals(""))
				sp.setOutString();			//4		
			else
				sp.setString(strAsnNomId);	//4		
			sp.setOutInt();					//5 error code
			sp.setOutString();				//6 error msg
			sp.execute();		
			
			int errorCode = sp.getOutInt(5);
			errorMsg = sp.getOutString(6);

			String asn_nom_id="";
			if(errorCode == 0)
			{
				if(strAsnNomId.equals(""))
				{
					asn_nom_id	=	sp.getOutString(4);
				}
				else
				{
					asn_nom_id= strAsnNomId;
				}			
				
				session.setAttribute("ASN_NOM_ID",asn_nom_id);			
				session.setAttribute("MODE","EDIT");
				
				strURL	=	"action_custom_new_item_setup_request.jsp";
				
			}	
			else
			{		
				strURL	=	"";
			
			}
		}
	
		/*if(curPage.getParameterString("OPERAND_15").length()>0)
		{
			strImageFlag = "Y";
			File img_file = new File(curPage.getParameterString("OPERAND_15"));

			String l_file_path = custPage.properties().nomn_upload_dir();						
			
			FileInputStream fin = null;
			FileOutputStream fos = null;
			try {
				fin = new FileInputStream(img_file);

				File fileToSave = new File(l_file_path + "\\"+ img_file.getName());
				fos = new FileOutputStream(fileToSave);
				byte sizefile[] = new byte[Integer.parseInt(String.valueOf(img_file.length()))];
				fin.read(sizefile);
				fos.write(sizefile);				
			} catch (Exception e) {
				 e.printStackTrace();	
			} finally {
				try {
					fos.close();
					fin.close();

				} catch (Exception e1) {
					 e1.printStackTrace();
				}
			}

			File sourceFile = new File(l_file_path + "\\"+ img_file.getName());
			sourceFile.renameTo(new File(l_file_path + "\\" +curPage.getParameterString("OPERAND_1")+".jpg"));
		}*/	





		if(!strURL.equals(""))
		{
	%>
		<jsp:forward page="<%=strURL%>"/>
	<%
		}
		else
		{
			output.println("<div class=\"screen-description\">New Item Setup</div>"); 		
			output.println("<div class=\"known-exception-text\">"
					 + (errorMsg == null ? "Contact Your System Administrator" : errorMsg)
					 + "</div>");
			output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
				
		}
		
		curPage.bottom();
	    output.add_skin(curPage.session());
 
	} 
	catch(wds_xml_session_exception e) 
	{
	   	
		
		output.println("<h2>Session Terminated</h2>");
	    wds_html_page.clientSideTimedRedirect(output, mde_action_base.m_logon_page, 2);
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h2>wds_xml_session_exception</h2>");
	        output.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
		output.println("<div class=\"screen-description\">New Item Setup</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
		
	} 
	catch(Exception e) 
	{ 
	
		output.println("<div class=\"screen-description\">New Item Setup</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'\">");
		e.printStackTrace();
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
		
	} finally {
	    if(sp != null) {
	        sp.closeStmt();
		}
		if(sp1 != null) {
	        sp1.closeStmt();
		}
	    if(custPage != null) {
	        custPage.close();
		}		
	}
%>
 