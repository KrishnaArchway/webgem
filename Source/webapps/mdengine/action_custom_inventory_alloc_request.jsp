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
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");

	try 
	{	
		m_log = Logger.getLogger(wds_logging.class);	
		
		String pattern =  "Date in ISO8601 format: %d{ISO8601} %n";
        pattern += "Location of log event: %l %n";
        pattern += "Message: %m %n %n"; 
        
        PatternLayout layout = new PatternLayout(pattern);
        FileAppender appender = null;
        appender = new FileAppender(layout,"webgem05.app.log",false);
        m_log.addAppender(appender);
        m_log.setLevel((Level) Level.DEBUG);
        
	
		output.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		output.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");

		output.println("<div id=\"tempDiv\" style=\"display:none\"></div>");
		
		// customize the page with style sheet.

		output.println("<script type='text/javascript'>");
		output.println("window.onLoad = setupDynaRequest();");
		
		output.println("function setValues(invId, invAllocationId, fromAllocType, fromAllocTypeName, fromAllocValue, fromAllocValueName, fromQty)");
		output.println("{");		
		output.println("	document.pstmain1.INVID.value = invId;");
		output.println("	document.pstmain1.INVALLOCATIONID.value = invAllocationId;");
		output.println("	document.pstmain1.ALLOCATIONTYPE.value = fromAllocType;");
		output.println("	document.pstmain1.ALLOCATIONTYPENAME.value = fromAllocTypeName;");
		output.println("	document.pstmain1.ALLOCATIONVALUE.value = fromAllocValue;");
		output.println("	document.pstmain1.ALLOCATIONVALUENAME.value = fromAllocValueName;");
		output.println("	document.pstmain1.QTYNETALLOCATED.value = fromQty;");
		output.println("}");


		output.println("function validateForm(str) {");						
		output.println(" if(str=='Search')");
		output.println(" {");
			output.println("document.pstmain1.SEARCH_FLAG.value = 'Y';");	
			output.println("document.pstmain1.action = 'action_custom_inventory_alloc_request.jsp';");	
			output.println(" processmain1(this);");
		output.println(" }");
		output.println(" else if(str=='TRANSFER')");
		output.println(" {");		
		output.println("   if(document.pstmain1.QTYNETALLOCATED.value == 0)");		
		output.println("	{");		
		output.println("		alert('Net Allocated Qty must be greater than zero to transfer')");		
		output.println("		return false;");		
		output.println("	}");		
			output.println("document.pstmain1.action = 'action_custom_inventory_alloc_request_transfer.jsp';");	
			output.println(" processmain1(this);");
			output.println(" }");	
		output.println("}");	
	
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		

		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();
		
		if( curPage.isDebug()) curPage.dump( output);
    	
		l_db = new mde_custom_page (curPage, output);
		
		
		//==============================================================================

	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">Inventory Allocation</div><br><br>");	
	    // create form
		
		wds_form l_form1 = new wds_form( output, "main1", "action_custom_inventory_alloc_request.jsp");
		String l_onChange = " onChange=\"document.pst" + l_form1.form_name() + ".action = 'action_custom_inventory_alloc_request.jsp?self=Y'; "
  					  + "process" + l_form1.form_name() + "(this.form, true); dalert('x3');\" "
					  ;
		//wds_form l_form2 = new wds_form( output, "main2", "");
	    

//=============================================================================
// Declaration and Initialize of parameters 
//=============================================================================
	    
		Vector l_client_lov				=	new Vector();
		Vector l_DC_lov					=	new Vector();		
		Vector l_job_lov					=	new Vector();		

		String	user_id					=	"";
		String	l_client				=	"";
		String	l_DC					=	""; 
		String	l_JobNo					=	""; 
		String	l_StockNo				=	""; 
		String	strSearch_flag			=	"";

		
		String[]	lstrArrOperands		=	new String[4];
		

				
		
		user_id					=	curPage.session().getValue("USER_ID");			
		l_client				=	curPage.session().getValue( "CLIENT");
		l_DC					=	curPage.getParameter( "DC");
		l_JobNo					=	curPage.getParameter( "JOBNUMBER");
		l_StockNo				=	curPage.getParameter( "STOCK_NUMBER_LOV");

		strSearch_flag			=	curPage.getParameter("SEARCH_FLAG");		

		if(curPage.getParameter("br") == null || curPage.getParameter("br").trim().length() == 0)
		{
			session.removeAttribute("STKNO");
			session.removeAttribute("DCNO");
			session.removeAttribute("JOBNO");
		}
		else
		{
			if(session.getAttribute("STKNO") != null)
			{
				l_StockNo	= (String)session.getAttribute("STKNO");
			}

			if(session.getAttribute("DCNO") != null)
			{			
				l_DC		= (String)session.getAttribute("DCNO");
			}

			if(session.getAttribute("JOBNO") != null)
			{			
				l_JobNo		= (String)session.getAttribute("JOBNO");
			}
		}

		l_client = curPage.session().getValue( "CLIENT");
		
		if( curPage.isDebug()) 
		{
			output.println( "<h3>Stock Number </h3> : " + l_StockNo);
			output.println( "<h3>SEARCH_FLAG1 </h3> : " + curPage.getParameter("SEARCH_FLAG"));
			output.println( "<h3>SEARCH_FLAG2</h3> : " + request.getParameter("SEARCH_FLAG"));
		}

		if( curPage.parameterExists( "self"))
			l_client = curPage.getParameterString( "CLIENT_LOV");
		
//=====================================================================================
	// Creating Client LOV

		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);

	// DC LOV ========================================================================================================
		
		if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMVIS_INV_ALLOC.DC_LOV",4);
    	
		l_sp1.setString(l_client);								//1    	Client ID
    	int l_iIdxCur1			= l_sp1.setOutCursor(); 	//2		
    	l_sp1.setOutInt();									//3
    	l_sp1.setOutString();								//4	
    	l_sp1.execute();

        wds_query l_sp1_query	= l_sp1.getQuery(0,0,l_iIdxCur1);
        l_sp1.closeStmt();

		if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
        {
           l_DC_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
        }

	//Job# ========================================================================================================
		
		if( curPage.isDebug()) output.println( "<h3>Getting Security Data</h3>");
    	//l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "JOB_NUMBER_API_PKG.GetJobNbrDescriptions",5);
		l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMVIS_INV_ALLOC.JOB_LOV",4);
    	
		l_sp2.setString(l_client);								//1    	Client ID
    	int l_iIdxCur2			= l_sp2.setOutCursor(); 	//2		
    	l_sp2.setOutInt();									//3
    	l_sp2.setOutString();								//4
		//l_sp2.setOutString();								//5
    	l_sp2.execute();

        wds_query l_sp2_query	= l_sp2.getQuery(0,0,l_iIdxCur2);
        l_sp1.closeStmt();

		if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp2.exec_str());
        for( int i = 0; i < l_sp2_query.num_rows(); ++i)
        {
           l_job_lov.add( new wds_ro_pair(l_sp2_query.col( i, 0).getString(),l_sp2_query.col( i, 1).getString()));
        }
		   
//=================== End of Getting Client =============================================	

		/**
		 * Begin Form1
		 */
		
		
		
		
		
		wds_element lobjElement		=	null;			
		wds_element l_e1			=	null;
				

		wds_element l_e2 = null;
		wds_sel_query l_Client = new wds_sel_query(l_form1, false, "Client", "CLIENT_LOV",l_client, true, l_client_lov);
		l_Client.setM_text_hidden("Client1");
		l_e2 = l_Client;
		l_e2.setAppend();
		l_form1.add(l_e2);

		l_form1.add( l_e2= new wds_sel_query(l_form1, false, "DC", "DC", l_DC, true, l_DC_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		
		l_form1.add( l_e2= new wds_sel_query(l_form1, false, "Job Number", "JOBNUMBER", l_JobNo, true, l_job_lov));
		l_e2.setMoreAttrib("style=\"width: 140px\"");
		
		l_form1.add(new wds_srch_text( l_form1, false, "SKU Number", "STOCK_NUMBER_LOV",l_StockNo, true, 40, "392", "504", "", "CLIENT_LOV->CLIENT"));


		if( curPage.parameterExists( "self"))
			l_form1.load_request( request);



		l_form1.add( new wds_hidden(l_form1, "SEARCH_FLAG", strSearch_flag));

		l_form1.add( new wds_hidden(l_form1, "INVID", ""));
		l_form1.add( new wds_hidden(l_form1, "INVALLOCATIONID", ""));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONTYPE", ""));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONTYPENAME", ""));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONVALUE", ""));
		l_form1.add( new wds_hidden(l_form1, "ALLOCATIONVALUENAME", ""));
		l_form1.add( new wds_hidden(l_form1, "QTYNETALLOCATED", ""));	
		
		
		l_form1.addButton("Search", "Search", "", "", "validateForm(this.name);");
		l_form1.addButton("Back", "Back", "", "", "history.go( -1);");

		l_form1.render_all();

		
		
		if(!curPage.parameterExists( "self") && (curPage.getParameter("SEARCH_FLAG").equals("Y") || session.getAttribute("STKNO") != null) )
		{
			
			if( curPage.isDebug()) 
			{
				output.println("l_client : " + l_client);
				output.println("l_DC : " + l_DC);
				output.println("l_JobNo : " + l_JobNo);
				output.println("l_StockNo : " + l_StockNo);
			}

			l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMVIS_INV_ALLOC.INV_ALLOC_DISPLAY",5,false);
			l_sp3.setString(l_client);							//1
			l_sp3.setString(l_DC);								//2
			l_sp3.setString(l_JobNo);							//3			
			l_sp3.setString(l_StockNo);							//4
			l_sp3.setOutCursor();								//5 Cursor
			l_sp3.execute();
			


			int l_start_row = ( (curPage.getParameter( "br") == null || curPage.getParameter( "br").trim().length() == 0)? 0 : Integer.parseInt( curPage.getParameter( "br")));

			l_start_row = ( l_start_row < 0 ) ? 0 : l_start_row;


						
			wds_query l_sp3_query = l_sp3.getQuery(l_start_row,l_start_row+200,5);
			l_sp3.closeStmt();

			if( curPage.isDebug()) l_sp3_query.dump( output);
		
			if( l_sp3_query.num_rows() == 0)
			{  
				   output.println( "<h2>No Records Found</h2>"); 
			}
			else
			{   
				session.setAttribute("STKNO",l_StockNo);
				session.setAttribute("DCNO",l_DC);
				session.setAttribute("JOBNO",l_JobNo);

				wds_xml_query l_grid_query     = new wds_xml_query( l_sp3_query); 				
				wds_xml_doc   l_grid_query_doc = l_grid_query.get_wds_xml_doc();
				
				//=================================================================
				// Load the grid
				//=================================================================
				Element  l_root				=	l_grid_query_doc.getDocumentElement();				
			
				NodeList l_root_children	=	l_root.getChildNodes();
				Element  l_columns     		=	(Element)l_root_children.item(0);
				
				NodeList l_columns_list		=	l_columns.getChildNodes();

				Element l_column			=	(Element)l_columns_list.item(0); 					
				Node l_text					=	l_column.getFirstChild(); 
				l_text.setNodeValue("Business partner / Business Partner Category");				

				l_column = (Element)l_columns_list.item(1);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Allocated Qty");

				l_column = (Element)l_columns_list.item(2);  				
				l_text = l_column.getFirstChild(); 				
				l_text.setNodeValue("Unshipped Qty");

				l_column = (Element)l_columns_list.item(3);  				
				l_text = l_column.getFirstChild();				
				l_text.setNodeValue("Shipped Qty");

				l_column = (Element)l_columns_list.item(4);  				
				l_text = l_column.getFirstChild();				
				l_text.setNodeValue("Net Allocated Qty");

				l_column = (Element)l_columns_list.item(5);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(6);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(7);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(8);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(9);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(10);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(11);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				l_column = (Element)l_columns_list.item(12);  				
				l_text = l_column.getFirstChild(); 								
				l_column.setAttribute("hidden","true");

				
				String lstrCount			=	"200";
				Element l_rows				=	(Element)l_root_children.item(1);
				
				if( curPage.isDebug())
				{
						output.println( "<h4>Row counts==== </h4>");
						output.println( "<pre>" + l_sp3_query.num_rows() + "</pre><br/>");
				}

				if(l_sp3_query.num_rows() < 200)
					  lstrCount = String.valueOf(l_sp3_query.num_rows());
				
				/*l_rows.setAttribute("count", lstrCount);
				l_rows.setAttribute("startrow", String.valueOf(l_start_row));
				l_rows.setAttribute("endbefore", String.valueOf(l_sp3_query.num_rows() + l_start_row));
				l_rows.setAttribute( "more", "true" );				
				*/
				if( curPage.isDebug()) l_grid_query_doc.htmlXmlOut( output);

				String l_tx_xlt = curPage.properties().http_base() + "/xlt/action_custom_inventory_alloc_request.xlt";
				if( curPage.isDebug())
				{
						output.println( "<h4>Grid Transformation Stylesheet</h4>");
						output.println( "<pre>" + l_tx_xlt + "</pre><br/>");
				}
				l_grid_query_doc.transform( l_tx_xlt, output.getWriter());
					
			} //end else
			
			output.println("<input class=\"form-button\" type=\"button\" name=\"TRANSFER\" value=\"Transfer\" onclick=\"validateForm(this.name);\">");			
		}


		

	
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
    	if( l_db != null)
        	l_db.close();
		if(l_sp3 != null)
			l_sp3.closeStmt();
        if( l_sp2 != null)
        	l_sp2.closeStmt();
    	if( l_sp1 != null)
        	l_sp1.closeStmt();
		
	}
%>
