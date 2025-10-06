<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	wds_oracle_sp   l_sp1          = null;
	mde_custom_page l_db = null;
	wds_query l_sp1_query = null;
	
	try 
	{
		//out.println("I Value: "+request.getParameter("I"));

		String lstrDecryptedVal = wds_utils.decrypt(request.getParameter("I"));
		//out.println("                    Decrypted I Value: "+lstrDecryptedVal);
		String[] lstrSplit = lstrDecryptedVal.split("\\|");
		
		String lstrOrderNum = "";
	    String lstrOrderDate = "";
	    String lstrCompany = "";
	    String lstrAddress = "";
	    String lstrCity = "";
	    String lstrState = "";
	    String lstrZip = "";
		
		for(int i=0; i<lstrSplit.length; i++)
		{
			if(lstrSplit[i].toUpperCase().indexOf("ZIP") > 0)
				lstrZip = lstrSplit[i].split("\\=")[1].trim();
			if(lstrSplit[i].toUpperCase().indexOf("STATE_PROVINCE") > 0)
				lstrState = lstrSplit[i].split("\\=")[1].trim();
			if(lstrSplit[i].toUpperCase().indexOf("CITY") > 0)
				lstrCity = lstrSplit[i].split("\\=")[1].trim();
			if(lstrSplit[i].toUpperCase().indexOf("DATE") > 0)
				lstrOrderDate = lstrSplit[i].split("\\=")[1].trim();
			if(lstrSplit[i].toUpperCase().indexOf("NUMBER") > 0)
				lstrOrderNum = lstrSplit[i].split("\\=")[1].trim();
			if(lstrSplit[i].toUpperCase().indexOf("COMPANY") > 0)
				lstrCompany = lstrSplit[i].split("\\=")[1].trim();
			if(lstrSplit[i].toUpperCase().indexOf("ADDRESS") > 0)
				lstrAddress = lstrSplit[i].split("\\=")[1].trim();
		}
		
		int lintCount = 0;
		// javascript
		output.println("<script type='text/javascript'>");
		output.println("function validateForm() {");
		output.println(" var lintCount = document.getElementById('orderitemcount').value;");
		output.println("if(lintCount == 0)");
		output.println("	return false;");

		// check for valid tracking info
		output.println("	validTrackingCount = 0;");
		output.println("	for(i = 0; i < 20; i++) {");
		output.println("		trackNum = eval('document.f2.TRACKINGNO_' + i).value;");
		output.println("		pkgwt = eval('document.f2.PKGWT_' + i).value;");
		output.println("		transcost = eval('document.f2.TRANSCOST_' + i).value;");
		output.println("		shipdate = eval('document.f2.SHIPDATE_' + i).value;");

		output.println("			if( (trackNum != null && trackNum != 'null' && trackNum != '' && trackNum != 'undefined' ) ");
		output.println("			|| (pkgwt != null && pkgwt != 'null' && pkgwt != '' && pkgwt != 'undefined' ) ");
		output.println("			|| (transcost != null && transcost != 'null' && transcost != '' && transcost != 'undefined' ) ");
		output.println("			|| (shipdate != null && shipdate != 'null' && shipdate != '' && shipdate != 'undefined' ) ");
		output.println(" ) {"); 
		output.println("			if( trackNum == null || trackNum == 'null' || trackNum == '' || trackNum == 'undefined' ) {");
		output.println("	alert('Please enter a Tracking Number'); eval('document.f2.TRACKINGNO_' + i).focus(); return false; } "); 
		output.println("			if( pkgwt == null || pkgwt == 'null' || pkgwt == '' || pkgwt == 'undefined' ) {");
		output.println("	alert('Please enter a Package Wt. (lbs)'); eval('document.f2.TRACKINGNO_' + i).focus(); return false; } "); 
		output.println("			if( transcost == null || transcost == 'null' || transcost == '' || transcost == 'undefined' ) {");
		output.println("	alert('Please enter a Trans Cost'); eval('document.f2.TRACKINGNO_' + i).focus(); return false; } "); 
		output.println("			if( shipdate == null || shipdate == 'null' || shipdate == '' || shipdate == 'undefined' ) {");
		output.println("	alert('Please enter a Ship Date'); eval('document.f2.TRACKINGNO_' + i).focus(); return false; } "); 		
		output.println("	}");
		
		

 		output.println("			if( trackNum != null && trackNum != 'null' && trackNum != '' && trackNum != 'undefined' ) { ");
		output.println("			validTrackingCount++; ");
		output.println("		} ");
 		output.println("	}");
		output.println("	if(validTrackingCount == 0 && eval('document.f4.qtyshipped').value>0) {");
		output.println("		alert('At least one package information must be entered');");
		output.println("		return false;");
		output.println("	}");
		//check for valid item info
		output.println(" for(var i=0; i<lintCount; i++) { ");
		output.println("var istrqtyCancelled; ");
		output.println("var istrqtyShipped; ");
		output.println(" if(lintCount == 1) { ");
		output.println("istrqtyCancelled = eval('document.f4.qtycancelled').value;");
	    output.println("istrqtyShipped = eval('document.f4.qtyshipped').value;");
		output.println(" } else {          ");
		output.println("istrqtyCancelled = eval('document.f4.qtycancelled['+i+']').value;");
	    output.println("istrqtyShipped = eval('document.f4.qtyshipped['+i+']').value;");
		output.println(" } ");
	    output.println("var istrqtyOrdered = eval('document.pstf1.QTYORDERED_' + i).value;");
	    output.println(" if( parseInt(istrqtyOrdered) !=  (parseInt(istrqtyShipped)+parseInt(istrqtyCancelled)) ) { ");
	    output.println("		alert('All Qty Shipped and Qty Cancelled fields must be entered and must add up to the qty ordered for each item.');");
	    output.println(" if(lintCount == 1) { ");
	    output.println("		eval('document.f4.qtyshipped').focus() ");
	    output.println(" } else {          ");
	    output.println("		eval('document.f4.qtyshipped['+i+']').focus() }");
	    output.println("		return false;");
	    output.println("	}");
	    output.println("  eval('document.pstf1.QUANTITYSHIPPED_' + i).value = istrqtyShipped; ");
	    output.println("  eval('document.pstf1.QUANTITYCANCELLED_' + i).value = istrqtyCancelled; ");
	    output.println("	}");
 		output.println("	return true;");
		output.println("}");
		output.println("</script>");
		// customize the page with style sheet.
		output.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} </style>");
		//=============================================================================
	    // Page Header
		//=============================================================================
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		l_db = new mde_custom_page (curPage, output);
		
	    Vector vOrderDetail  = l_db.db().selectNameValueVector( "select o.SHIP_TO_COMPANY, o.SHIP_TO_ADDRESS1 from orders o where o.client = '"+curPage.session().getValue("CLIENT")+"' and o.order_number = '" + lstrOrderNum+"'");
		//out.println(" 1 2 "+vOrderDetail.size()+" "+((wds_ro_pair)vOrderDetail.get(0)).first()+" "+((wds_ro_pair)vOrderDetail.get(0)).second());
		lstrCompany = ((wds_ro_pair)vOrderDetail.get(0)).first();
	    lstrAddress = ((wds_ro_pair)vOrderDetail.get(0)).second();
	    
	   	curPage.isDebug();
	    if( curPage.isDebug()) curPage.dump( output);
	 	if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
   
	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_dropship_order_processing_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();
		
		// print header
	    output.println("<div class=\"screen-description\">Dropship Order Processing</div>"); 	
	         
   	   /**
		 * Begin Form1
		 */
	    wds_form form1 = multiForm.push_form("f1");   
        multiForm.add(new wds_text(form1, true, "Order Number","order_number",lstrOrderNum, false, 10,40));    
	    multiForm.add(new wds_text(form1, true, "Order Date","order_date",lstrOrderDate, false, 10,40));    
		multiForm.add(new wds_text(form1, true, "Ship To Company","ship_company",lstrCompany, false, 30,100));    
		multiForm.add(new wds_text(form1, true, "Ship To Address","ship_address",lstrAddress, false, 30,100));    
		multiForm.add(new wds_text(form1, true, "Ship To City","ship_city",lstrCity, false, 30,40));    
		multiForm.add(new wds_text(form1, true, "Ship To State","ship_state",lstrState, false, 5,20));    
		multiForm.add(new wds_text(form1, true, "Ship To Zip","ship_zip",lstrZip, false, 10,40));    
  

        //=================================================================
    	// Load the grid
        //=================================================================
        l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "DROPSHIP_LOAD_DATA",6);
		l_sp1.setString(curPage.session().getValue("CLIENT" )); //1
		l_sp1.setString(lstrOrderNum); //2 (Order Number)
		l_sp1.setString(curPage.session().getValue( "USER_ID")); //3 (USER ID)
		l_sp1.setOutCursor(); //4 cursor
    	l_sp1.setOutString(); //5 Sql code
		l_sp1.setOutString(); //6 Sql message
		l_sp1.execute();

		String errorCode = l_sp1.getOutString(5);
	 	String errorMsg = l_sp1.getOutString(6);
		//out.println("Error code "+errorCode);
		if(!errorCode.trim().equalsIgnoreCase("S"))
		{
			throw new Exception(errorMsg);
			//out.println("Error code "+errorCode);
 		} 
 		else 
 		{
	        l_sp1_query = l_sp1.getQuery(0,0,4);
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
       	 	lintCount = l_sp1_query.num_rows();
	        //out.println("Size: "+lintCount);
   
   			output.println("<input type=\"hidden\" name=\"orderitemcount\" id=\"orderitemcount\" value=\""+String.valueOf(lintCount)+"\"/>");		            		
    		for( int i = 0; i < lintCount; ++i)
	        {
	            multiForm.add(new wds_hidden(form1, "qtyordered_"+i ,l_sp1_query.col( i, 2).getString()));
	            multiForm.add(new wds_hidden(form1, "quantityshipped_"+i ,""));
	            multiForm.add(new wds_hidden(form1, "quantitycancelled_"+i ,""));
	            multiForm.add(new wds_hidden(form1, "stocknum_"+i ,l_sp1_query.col( i, 0).getString()));          
	        }
            multiForm.add(new wds_hidden(form1, "count" ,String.valueOf(lintCount))); 
	   		multiForm.render_all(); 

	  		if( lintCount == 0)
        	{ 
        		 if( curPage.isDebug()) output.println( "<h2>No Records Found</h2>"); 
        	}
    		else
    		{    
        		output.println("<form name=\"f4\"");
        		wds_xml_query l_grid_query     = new wds_xml_query( l_sp1_query);  
        		wds_xml_doc   l_grid_query_doc = l_grid_query.get_wds_xml_doc();
    
	    		Element  l_root          = l_grid_query_doc.getDocumentElement();
                l_root.setAttribute( "nomn_upload_url", curPage.properties().nomn_upload_url());
	    		NodeList l_root_children = l_root.getChildNodes();
	    		Element  l_columns     	 = (Element)l_root_children.item(0);
	    		NodeList l_columns_list  = l_columns.getChildNodes();
    			Element l_column = (Element)l_columns_list.item(0); Node l_text = l_column.getFirstChild(); l_text.setNodeValue("Stock Number");
    		    l_column = (Element)l_columns_list.item(1);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Description");
    		    l_column = (Element)l_columns_list.item(2);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Qty Ordered");
    		    //l_column = (Element)lobjText; l_text = l_column.getFirstChild(); l_text.setNodeValue("Qty Shipped");
    		    
    		    l_column = (Element)l_columns_list.item(3);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Qty Shipped");
                l_column.setAttribute( "widget", "QTYSHIPPED");
    
    			l_column = (Element)l_columns_list.item(4);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Qty Cancelled");
                l_column.setAttribute( "widget", "QTYCANCELLED");
    
	    		Element l_rows = (Element)l_root_children.item( 1);
	    		l_rows.setAttribute( "startrow", "0");
	    		l_rows.setAttribute( "more", "false" );
    		
            	if( curPage.isDebug()) l_grid_query_doc.htmlXmlOut( output);
	    
	            String l_tx_xlt = curPage.properties().http_base() + "/xlt/action_custom_dropship_order_processing.xlt";
        	    if( curPage.isDebug())
            	{
                	output.println( "<h4>Grid Transformation Stylesheet</h4>");
	                output.println( "<pre>" + l_tx_xlt + "</pre><br/>");
        	    }
            	l_grid_query_doc.transform( l_tx_xlt, output.getWriter());
            	output.println("</form>");
			}
		} 	
	 	
	    if(lintCount > 0)
	    {
		    /**
	 		 * Begin Form2
	 		 */
		  	wds_form l_form2 = multiForm.push_form("f2");
			String shipcolumns [] = new String [] {"trackingno_","pkgwt_","transcost_","shipdate_"};
			//String shipcolumns [] = new String [] {"trackingno_"};
			// load matrix
			Vector shipValues = new Vector(4);
			for(int i = 0; i < 4; i++) {
				shipValues.add("");
			}
	
		    wds_query shipdetails = new wds_query(shipValues, 20);	  
		 
		    for(int l_idx = 0; l_idx < shipdetails.num_rows(); ++l_idx) {
		    	//multiForm.add(new wds_div(l_form2, false, "<td>test</td>", "count_" + l_idx, "", false, "index_" + l_idx));
		    	//out.println("<td>test</td>");
/***************************************************************************************/
// Added by Shrinivas for Heat Ticket # 144103 
// Length for tracking# should be equals to 20
/***************************************************************************************/
				/*multiForm.add(new wds_text(l_form2, false, "Tracking #", shipcolumns[0] + l_idx, "", false, 30, 40));*/
				multiForm.add(new wds_text(l_form2, false, "Tracking #", shipcolumns[0] + l_idx, "", false, 30, 20));
/***************************************************************************************/
// End of Heat Ticket# 144103
/***************************************************************************************/
				multiForm.add(new wds_float(l_form2, false, "Package Wt.(lbs)", shipcolumns[1] + l_idx, "", false, 15, 15));
				multiForm.add(new wds_float(l_form2, false, "Trans Cost", shipcolumns[2] + l_idx, "", false, 15, 15));
				multiForm.add(new wds_date(l_form2, false, "Ship Date", shipcolumns[3] + l_idx, "", false));
			}	 
		    l_form2.load_grid_values(shipdetails);
		     
		    output.println("<div style='margin-left:3px'>");
	 	    output.println("<table class=\"four-to-five-cols-table\" border=0 style=\"height: 150; width: 600\" ><tr><td>");
			output.println("<div class=\"four-to-five-cols-box\" style=\"height:150; width: 600\">");
		    multiForm.render_all(shipdetails, shipcolumns.length);
			output.println("</div>");
		    output.println("</td></tr></table>");
		    output.println("</div>");	    	
 		}
 		else
 		{
 			 output.println("<input type=\"hidden\" name=\"orderitemcount\" id=\"orderitemcount\" value=\"0\" />");
 			 output.println( "<div class=\"known-exception-text\">"
                         + "No order items found."
                         + "</div>");
 		}	
 		
 		/**
		 * Main Form
		*/ 	 
		mainForm.addButton("savedata", "Save", "", "", "if(!validateForm()) return false; if(setButtonPresses('main', 'BTN_PRESSED', 'savedata')) processmain(this);");
	    mainForm.addExtraBackButton();		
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
	finally
	{
		if( l_db != null )
 	   		l_db.close();
	    if( l_sp1 != null)
    	   l_sp1.closeStmt();
	}
%>
