<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*	
,java.util.*
,java.text.*
,org.w3c.dom.*
,java.io.*" %>
<%
mde_custom_page l_db   = null;
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
wds_oracle_sp   l_sp1          = null;
wds_oracle_sp   l_sp2          = null;

try
{
    // Status options
    Vector statusOptions = new Vector();
	  statusOptions.add(new wds_ro_pair("A", "Active"));
	  statusOptions.add(new wds_ro_pair("I", "Inactive"));
	  
	  //Order By Options
	  Vector orderByOptions = new Vector();
	  orderByOptions.add(new wds_ro_pair("bp.business_partner", "Business Partner Number"));
	  orderByOptions.add(new wds_ro_pair("bp_type_description", "Business Partner Type"));
	  orderByOptions.add(new wds_ro_pair("bp.bill_to_city", "City"));
	  orderByOptions.add(new wds_ro_pair("bp.company", "Company"));
	  orderByOptions.add(new wds_ro_pair("bp.bill_to_country", "Country"));
	  orderByOptions.add(new wds_ro_pair("bp.first_name", "First Name"));
	  orderByOptions.add(new wds_ro_pair("bp.last_name", "Last Name"));
	  orderByOptions.add(new wds_ro_pair("bp.bill_to_state_province", "State Code"));
	  orderByOptions.add(new wds_ro_pair("bp.status", "Status"));
	  orderByOptions.add(new wds_ro_pair("bp.bill_to_zip", "Zip Code"));
	       
    //Sort By Options
    Vector sortByOptions = new Vector(2);
	  sortByOptions.add(new wds_ro_pair("ASC", "Ascending"));
	  sortByOptions.add(new wds_ro_pair("DESC", "Descending"));
	  
	  //Preview options
	  Vector previewOptions = new Vector(2);
	  previewOptions.add(new wds_ro_pair("SCR", "On Screen"));
	  previewOptions.add(new wds_ro_pair("PDF", "PDF Output"));
	  previewOptions.add(new wds_ro_pair("XLS", "Excel Output"));
	  
	  //Param Descriptions
	  String lstrArrCols[] = new String[14];
	  lstrArrCols[0] =  "BP_NUMBER";
	  lstrArrCols[1] =  "BP_COMPANY";
	  lstrArrCols[2] =  "BP_FIRST_NAME";
	  lstrArrCols[3] =  "BP_LAST_NAME";
	  lstrArrCols[4] =  "BP_ADDRESS1";
	  lstrArrCols[5] =  "BP_CITY";
	  lstrArrCols[6] =  "BP_STATE_CODE";
	  lstrArrCols[7] =  "BP_ZIPCODE";
	  lstrArrCols[8] =  "BP_COUNTRY";
	  lstrArrCols[9] =  "BP_STATUS";
	  lstrArrCols[10] = "BP_TYPE";
	  lstrArrCols[11] = "BP_USER_REPORTING_LEVEL";
	  lstrArrCols[12] = "BP_ORDER_JOB_NUMBER";
	  lstrArrCols[13] = "BP_ORDER_STOCK_NUMBER";
 
    l_out.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} table{width:100%}</style>");
    l_out.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
		l_out.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");
		
	  //=============================================================================
    // Page Header
    //=============================================================================
	  wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
	  l_page.isDebug();
	  l_db = new mde_custom_page (l_page, l_out);
	  if( l_page.isDebug()) l_page.dump( l_out);
	    
	  //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Screen Title" + ":</h3>");
    l_out.println( "<div class=\"screen-description\">" + "Business Partner Search" + "</div>");
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    //l_page.addCustomPageBreadCrumbs( l_out, "bpsearch", "Business Partner Search", "action_custom_bp_search.jsp?x=x");
    
    //=========================================================================
    // Create the search form
    //=========================================================================
    wds_form l_form = new wds_form( l_out, "main", "action_custom_bp_search.jsp");
	  String l_onChange = " onChange=\"document.pst" + l_form.form_name() + ".action = 'action_custom_bp_search.jsp?self=Y'; "
  					  + "process" + l_form.form_name() + "(this.form, true); dalert('x3');\" "
					  ;

    String l_client = l_page.session().getValue( "CLIENT");
    if( l_page.parameterExists( "CLIENT_LOV"))
    {
        l_client = l_page.getParameterString( "CLIENT_LOV");
        session.setAttribute("SELECTEDCLIENT",l_client);
    }
    else if(session.getAttribute("SELECTEDCLIENT") != null)
    {
        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
    }  
    
    Vector l_client_lov = l_db.db().selectNameValueVector( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");
    Vector l_dc_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "rptInventorySummary.DC_LOV", l_client);
    Vector l_bptype_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "FRMBPSearch.getValidBPType", l_client);
    Vector l_jobnum_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "FRMBPSearch.getOpenJobNumbers", l_client);
    Vector l_rptlevel_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "FRMBPSearch.getValidReportingLevels", l_client);
    
    //Client
    l_form.add( new wds_sel_operator( l_form, false, "Client", "CLIENT_OPERATOR",       "EQ", false, "STR"));
    wds_element l_e = null;
    l_e = new wds_sel_query( l_form, false, "", "CLIENT_LOV",       l_client, true, l_client_lov);
    l_e.setMoreAttrib( l_onChange );
    l_e.setAppend();
	  l_form.add(l_e);
    
    //Initialize Operator and Operand Values
    String[] lstrArrOperators = new String[14];
    lstrArrOperators[0] = "EQ";
    lstrArrOperators[1] = "CT";
    lstrArrOperators[2] = "CT";
    lstrArrOperators[3] = "CT";
    lstrArrOperators[4] = "CT";
    lstrArrOperators[5] = "CT";
    lstrArrOperators[6] = "EQ";
    lstrArrOperators[7] = "EQ";
    lstrArrOperators[8] = "EQ";
    lstrArrOperators[9] = "EQ";
    lstrArrOperators[10] = "EQ";
    lstrArrOperators[11] = "EQ";
    lstrArrOperators[12] = "EQ";
    lstrArrOperators[13] = "EQ";
    String[] lstrArrOperands = new String[14];
    
    for(int i=0; i<14; i++)
    {
        if(i == 9)
          lstrArrOperands[i] = "A";  //Status
        else
          lstrArrOperands[i] = "";
        if(l_page.parameterExists("OPERAND_"+(i+1)))
    	    lstrArrOperands[i] = l_page.getParameter("OPERAND_"+(i+1));
        if(l_page.parameterExists("OPERATOR_"+(i+1)))
    	    lstrArrOperators[i] = l_page.getParameter("OPERATOR_"+(i+1));
    }
    
   
    l_form.add( new wds_sel_operator( l_form, false, "Business Partner#", "OPERATOR_1",       lstrArrOperators[0], false, "STR"));
    wds_text lobjBP = new wds_text(l_form, false, "", "OPERAND_1", lstrArrOperands[0], false, 40, 100);
    lobjBP.setAppend();
	  l_form.add(lobjBP);
	  
	  //Company
    l_form.add( new wds_sel_operator( l_form, false, "Company", "OPERATOR_2",       lstrArrOperators[1], false, "STR"));
    wds_text lobjCompany = new wds_text(l_form, false, "", "OPERAND_2", lstrArrOperands[1], false, 40, 100);
    lobjCompany.setAppend();
	  l_form.add(lobjCompany);
	  
	  //First Name
    l_form.add( new wds_sel_operator( l_form, false, "First Name", "OPERATOR_3",       lstrArrOperators[2], false, "STR"));
    wds_text lobjFirstName = new wds_text(l_form, false, "", "OPERAND_3", lstrArrOperands[2], false, 40, 50);
    lobjFirstName.setAppend();
	  l_form.add(lobjFirstName);
	  
	  //Last Name
    l_form.add( new wds_sel_operator( l_form, false, "Last Name", "OPERATOR_4",       lstrArrOperators[3], false, "STR"));
    wds_text lobjLastName = new wds_text(l_form, false, "", "OPERAND_4", lstrArrOperands[3], false, 40, 50);
    lobjLastName.setAppend();
	  l_form.add(lobjLastName);
	  
	  //Address 1
    l_form.add( new wds_sel_operator( l_form, false, "Address 1", "OPERATOR_5",       lstrArrOperators[4], false, "STR"));
    wds_text lobjAddress1 = new wds_text(l_form, false, "", "OPERAND_5", lstrArrOperands[4], false, 40, 50);
    lobjAddress1.setAppend();
	  l_form.add(lobjAddress1);
	  
	  //City
    l_form.add( new wds_sel_operator( l_form, false, "City", "OPERATOR_6",       lstrArrOperators[5], false, "STR"));
    wds_text lobjCity = new wds_text(l_form, false, "", "OPERAND_6", lstrArrOperands[5], false, 40, 50);
    lobjCity.setAppend();
	  l_form.add(lobjCity);
	  
	  //State Code
    l_form.add( new wds_sel_operator( l_form, false, "State Code", "OPERATOR_7",       lstrArrOperators[6], false, "STR"));
    wds_text lobjState = new wds_text(l_form, false, "", "OPERAND_7", lstrArrOperands[6], false, 40, 50);
    lobjState.setAppend();
	  l_form.add(lobjState);
	  
	  //Zip Code
    l_form.add( new wds_sel_operator( l_form, false, "Zip Code", "OPERATOR_8",       lstrArrOperators[7], false, "STR"));
    wds_text lobjZip = new wds_text(l_form, false, "", "OPERAND_8", lstrArrOperands[7], false, 40, 40);
    lobjZip.setAppend();
	  l_form.add(lobjZip);
	  
	  //Country
    l_form.add( new wds_sel_operator( l_form, false, "Country", "OPERATOR_9",       lstrArrOperators[8], false, "STR"));
    wds_text lobjCountry = new wds_text(l_form, false, "", "OPERAND_9", lstrArrOperands[8], false, 40, 50);
    lobjCountry.setAppend();
	  l_form.add(lobjCountry);
	  
	  //Status
    l_form.add( new wds_sel_operator( l_form, false, "Status", "OPERATOR_10",       lstrArrOperators[9], false, "LOVM"));
    wds_sel_query lobjStatus = new wds_sel_query(l_form, false, "", "OPERAND_10", lstrArrOperands[9], false, statusOptions);
    lobjStatus.setAppend();
	  l_form.add(lobjStatus);
	  
	  //BP Type
    l_form.add( new wds_sel_operator( l_form, false, "Business Partner Type", "OPERATOR_11",       lstrArrOperators[10], false, "LOVM"));
    wds_sel_query lobjBPType = new wds_sel_query(l_form, false, "", "OPERAND_11", lstrArrOperands[10], false, l_bptype_lov);
    lobjBPType.setAppend();
	  l_form.add(lobjBPType);
	  
	  //User Reporting Level
    l_form.add( new wds_sel_operator( l_form, false, "User Reporting Level", "OPERATOR_12",       lstrArrOperators[11], false, "LOVM"));
    wds_sel_query lobjRptLevel = new wds_sel_query(l_form, false, "", "OPERAND_12", lstrArrOperands[11], false, l_rptlevel_lov);
    lobjRptLevel.setAppend();
	  l_form.add(lobjRptLevel);
	  
	  //Job Number
    l_form.add( new wds_sel_operator( l_form, false, "Job Number", "OPERATOR_13",       lstrArrOperators[12], false, "LOVM"));
    wds_sel_query lobjJobNum = new wds_sel_query(l_form, false, "", "OPERAND_13", lstrArrOperands[12], false, l_jobnum_lov);
    lobjJobNum.setAppend();
	  l_form.add(lobjJobNum);
	  
	  //Item Number
    l_form.add( new wds_sel_operator( l_form, false, "Item Number", "OPERATOR_14",       lstrArrOperators[13], false, "LOVM"));
    wds_srch_text lobjItemNum = new wds_srch_text(l_form, false, "", "OPERAND_14", lstrArrOperands[13], false, 40, "392", "662", "", "");
    lobjItemNum.setMoreAttrib("onchange=\"this.value=this.value.toUpperCase();\"");
    lobjItemNum.setAppend();
	  l_form.add(lobjItemNum);
	  
	  //Order By
	  String lstrOrderBy = "bp.business_partner";
	  if(l_page.parameterExists("ORDERBY"))
	    lstrOrderBy = l_page.getParameter("ORDERBY");
	  wds_element l_e1 = null;
    l_form.add( l_e1 = new wds_sel_query(l_form, false, "Order By", "ORDERBY", lstrOrderBy, true, orderByOptions));
    l_e1.setMoreAttrib(" style=\"width: 140px;\" ");
    
    //Sort Order
    String lstrSortBy = "ASC";
	  if(l_page.parameterExists("SORTBY"))
	    lstrSortBy = l_page.getParameter("SORTBY");
    wds_sel_query lobjSortBy = new wds_sel_query(l_form, false, "", "SORTBY", lstrSortBy, true, sortByOptions);
    lobjSortBy.setAppend();
	  l_form.add(lobjSortBy);
	  
	  //Preview 
	  String lstrPreview = "SCR";
	  if(l_page.parameterExists("PREVIEW"))
	    lstrPreview = l_page.getParameter("PREVIEW");
	  l_form.add( new wds_sel_query(l_form, false, "Preview", "PREVIEW", lstrPreview, true, previewOptions));
	 
    if( l_page.parameterExists( "self"))
        l_form.load_request( request);

    // Add Hidden Parameters
    l_form.add( new wds_hidden(l_form, "OPERAND10_SELECTED_TEXT", ""));
    l_form.add( new wds_hidden(l_form, "OPERAND11_SELECTED_TEXT", ""));
    l_form.add( new wds_hidden(l_form, "OPERAND12_SELECTED_TEXT", ""));
    l_form.add( new wds_hidden(l_form, "OPERAND13_SELECTED_TEXT", ""));
    l_form.add( new wds_hidden(l_form, "SORTORDER_SELECTED_TEXT", ""));

    l_form.addExtraButtons();
    
    //Hint for Operators button
    l_form.addButton("HINT","Hint for Operators","","","javascript:window.open('action_custom_hint_for_operators.jsp','','width=1000,height=650,scrollbars=yes,addressbar=no,toolbar=no,menubar=no,resizable=yes,maximize=true');");
  
    l_form.addButton("SEARCH","Search","","","setValues();processmain(this);");

  // render form
	l_form.render_all();
	
	
	/**********************************************************************************************************
	* Below Code is to execute user search criteria and display search results
	* If Preview Type is SCR (Screen) Results will be displayed on screen. Else PDF/Excel Report will be opened
	***********************************************************************************************************/
	//out.println(" Search : "+l_page.parameterExists("OPERATOR_1"));	
	//out.println(" Search vALUE : "+l_page.getParameter("OPERATOR_1"));	
  if(l_page.getParameter("br") == null || l_page.getParameter("br").trim().length() == 0)
  {
    session.removeAttribute("REPORTINSTANCEID");
    //session.removeAttribute("SELECTEDCLIENT");
  }

	//Perform search (Assuming when search button is clicked)	
  if(!l_page.parameterExists( "self") && ((l_page.getParameter("OPERATOR_1") != null && l_page.getParameter("OPERATOR_1").trim().length() > 0)
  	  || session.getAttribute("REPORTINSTANCEID") != null))
  {	          
  			long llonReportInstanceId = 0;
  			//Get report instance id from session
  			if(session.getAttribute("REPORTINSTANCEID") != null)
  			    llonReportInstanceId = Long.parseLong((String)session.getAttribute("REPORTINSTANCEID"));
  			
  			if(llonReportInstanceId == 0)
  			{
  			    Vector searchConditions = new Vector();
  			    Vector paramDesc = new Vector();
  			    Vector operatorDesc = new Vector();
  			    Vector operandVals = new Vector();
  			    Vector operandDescs = new Vector();
  			      			    
  			    // Build search criteria arraylist
  			    for(int i=1; i<=14; i++)
  			    {
  			    	String lstrVal = l_page.getParameter("OPERAND_"+i).trim().toUpperCase();
  			    	String lstrOperatorVal = l_page.getParameter("OPERATOR_"+i);
  			    	String lstrDesc = lstrVal;
  			    	if(  i == 10 || i == 11 || i == 12 || i == 13 )
  			    	    lstrDesc = l_page.getParameter("OPERAND"+i+"_SELECTED_TEXT");
                    //out.println(" Desc: "+lstrDesc);
                    // If operator is empty or is not empty, ignore whatever user enters in value field.
                    if(lstrOperatorVal.trim().equalsIgnoreCase("SE") || lstrOperatorVal.trim().equalsIgnoreCase("SN"))
                    {
                        lstrVal = "";
                        lstrDesc = "";
                    }
  			    	if( (lstrVal != null && lstrVal.trim().length() > 0 && !lstrVal.trim().equalsIgnoreCase("-null-")) || 
  			    	    (lstrOperatorVal != null &&
  			    	    (lstrOperatorVal.trim().equalsIgnoreCase("SE") || lstrOperatorVal.trim().equalsIgnoreCase("SN"))))
  			    	{
  			    	    String lstrCondition = wds_sel_operator.getOperatorValueStmt(lstrOperatorVal,lstrVal,"STR");
  			    	    searchConditions.add(lstrCondition);
  			    	    paramDesc.add(lstrArrCols[i-1]);
  			    	    operatorDesc.add(wds_sel_operator.getOperatorDescription(lstrOperatorVal));
  			    	    operandVals.add(lstrVal);
  			    	    operandDescs.add(lstrDesc);
  			    	    //out.println(" Condition: "+lstrCondition);
  			    	} //end if
  			    }   //end for 
  			    
  			    // Create Report Instance Id
  			    l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "awc_report_pkg.createReportInstance",11,false);
	   		    l_sp2.setString("AWC_BP_SEARCH");	//1 Report Definition
	   	      l_sp2.setArray(paramDesc); // 2 Parameter Desc
	   	      l_sp2.setArray(operatorDesc); // 3 Operator Desc
	   	      l_sp2.setArray(operandVals); // 4 Operand Value
	   	      l_sp2.setArray(operandDescs); // 5 Operand Value Description
	   		    l_sp2.setArray(searchConditions); // 6 Condition array (criteria in db format)
	   		    l_sp2.setString(l_page.getParameter("ORDERBY")+" "+l_page.getParameter("SORTBY")); //7 sort column (order by) and sort order
	   		    l_sp2.setString(l_page.getParameter("SORTORDER_SELECTED_TEXT")); //8 sort order desc 
	   		    l_sp2.setOutDouble(); // 9 Report Instance Id
	  		    l_sp2.setOutString(); //10 error code
	  		    l_sp2.setOutString(); //11 error msg
	  		    if( l_page.isDebug()) l_sp2.dump( l_out);
	  		    l_sp2.execute();
            
		        String lstrErrorCode = l_sp2.getOutString(10);
		        String lstrErrorMsg = l_sp2.getOutString(11);
		        if( l_page.isDebug()) 
		        	l_out.println(" Error Code "+lstrErrorCode+" Error Message: "+lstrErrorMsg);
  			    	
  		      if(!lstrErrorCode.equalsIgnoreCase("S")) 
  			        throw new Exception(lstrErrorMsg);
  	 		    else 
                llonReportInstanceId = (new Double(l_sp2.getOutDouble(9))).longValue();
        } //end if
        
			  //Create oracle stored procedure object to perform search
		    l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMBPSearch.getBPList",7,false);
	   		l_sp1.setString(l_client);	//1
	   		l_sp1.setLong(llonReportInstanceId); // 2 Report Instance Id
	   		String lstrPreviewType = l_page.getParameter("PREVIEW");
	   		l_sp1.setString(lstrPreviewType); //3 preview type
	   		l_sp1.setOutCursor(); // 4 Cursor
	   		l_sp1.setOutString(); // 5 Redirect URL (Used if preview type is not screen)
	  		l_sp1.setOutInt(); //6 error code
	  		l_sp1.setOutString(); //7 error msg
	  		if( l_page.isDebug()) l_sp1.dump( l_out);
        l_sp1.execute();

		    int errorCode = l_sp1.getOutInt(6);
		    String errorMsg = l_sp1.getOutString(7);
		    if( l_page.isDebug()) 
		    	l_out.println(" Error Code "+errorCode+" Error Message: "+errorMsg);
          
        if(errorCode != 0) 
  			{
  			    throw new Exception(errorMsg);
  	 		} 
  	 		else if(lstrPreviewType == null || lstrPreviewType.trim().length() == 0 || lstrPreviewType.equalsIgnoreCase("SCR"))
  	 		{
  		        int l_start_row = ( (l_page.getParameter( "br") == null || l_page.getParameter( "br").trim().length() == 0)? 0 : Integer.parseInt( l_page.getParameter( "br")));
              l_start_row = ( l_start_row < 0 ) ? 0 : l_start_row;
  		        //out.println(" Start Row: "+l_start_row);
  		        
  		        wds_query l_sp1_query = l_sp1.getQuery(l_start_row,l_start_row + 200,4);
              if( l_page.isDebug()) l_sp1_query.dump( l_out);
  		  		  if( l_sp1_query.num_rows() == 0)
              {  
                   l_out.println( "<h2>No Records Found</h2>"); 
              }
          		else
          		{    	
          		    // Store search criteria in form of report instance id in session
              		session.setAttribute("REPORTINSTANCEID",String.valueOf(llonReportInstanceId));
              		wds_xml_query l_grid_query     = new wds_xml_query( l_sp1_query); 
              		wds_xml_doc   l_grid_query_doc = l_grid_query.get_wds_xml_doc();
  	    			
  	    			    //=================================================================
  			          // Load the grid
  	    		      //=================================================================
      		    	  Element  l_root          = l_grid_query_doc.getDocumentElement();
      		    	  String lstrURL = l_db.db().selectValueString( "SELECT  DECODE(substr(lower(global_name),1,30),'egemdev','http://uxdev.archway.com/pls/webapp','egemqa','http://uxdev.archway.com/pls/webapp_qa','egem','http://webgem.archway.com/pls/webapp','http://uxdev.archway.com/pls/webapp') FROM global_name");
     		    	    l_root.setAttribute( "rptlevel_url", "action_custom_bp_user_report_levels.jsp?bp=");
     		    	    
     		    	    SimpleDateFormat formatter = new SimpleDateFormat("dd-MMM-yyyy");
                  formatter.applyPattern("dd-MMM-yyyy");

                  Calendar cal = GregorianCalendar.getInstance();
		              Date ldtEnd = new Date(); 						// Current date
		              String lstrToDate = formatter.format(ldtEnd);
		              cal.setTime(ldtEnd);                        // Set it in the Calendar object
		              cal.add(Calendar.MONTH, -2);                // Substract 2 months
		              Date ldtStart = cal.getTime();					//Start Date
		              String lstrStartDate = formatter.format(ldtStart);
		     		    	
		     		    	String lstrDetailURL = "/frmBPDetail.Open?psMODE=2ESCANDESCpsBUSINESS_PARTNER_ID=";
     		    	    String lstrOrdersURL = "/frmOrderList.Open?psClient="+l_client+"ESCANDESCpsDateStart="+lstrStartDate+"ESCANDESCpsDateEnd="+lstrToDate+"ESCANDESCpsBusinessPartner=";
     		    	    l_root.setAttribute( "orders_url", "WebGemLink?loginURL="+lstrURL+"/frmlogin.submit&reportURL="+lstrURL+lstrOrdersURL);
     		    	    l_root.setAttribute( "detail_url", "WebGemLink?loginURL="+lstrURL+"/frmlogin.submit&reportURL="+lstrURL+lstrDetailURL);
        		    	NodeList l_root_children = l_root.getChildNodes();
        		    	Element  l_columns     	 = (Element)l_root_children.item(0);
        		    	NodeList l_columns_list  = l_columns.getChildNodes();
  	    
  	    			    Element l_column = (Element)l_columns_list.item(0); Node l_text = l_column.getFirstChild(); l_text.setNodeValue("Business Partner#");
  	    		      l_column = (Element)l_columns_list.item(1);      l_text = l_column.getFirstChild(); l_text.setNodeValue("First Name");
  	    		      l_column = (Element)l_columns_list.item(2);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Last Name");
  	    		      l_column = (Element)l_columns_list.item(3);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Company");
     	    		    l_column = (Element)l_columns_list.item(4);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Business Partner Type");
     	    		    l_column = (Element)l_columns_list.item(5);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Status");
     	    		    l_column = (Element)l_columns_list.item(6);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Address 1");
  	    		      l_column = (Element)l_columns_list.item(7);      l_text = l_column.getFirstChild(); l_text.setNodeValue("City");
  	    		      l_column = (Element)l_columns_list.item(8);      l_text = l_column.getFirstChild(); l_text.setNodeValue("State");
  	    		      l_column = (Element)l_columns_list.item(9);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Zip Code");
  	    		      l_column = (Element)l_columns_list.item(10);     l_text = l_column.getFirstChild(); l_text.setNodeValue("Country");
  	    		    
      	    			for (int k=11; k <=43; k++)
      	    			{
      	    				l_column = (Element)l_columns_list.item(k);
      	    				l_column.setAttribute("hidden","true");
      	    			}
  	    		
  		    		    Element l_rows = (Element)l_root_children.item( 1);
  		    		    String lstrCount = "200";
  		    		    if(l_sp1_query.num_rows() < 200)
  		    		      lstrCount = String.valueOf(l_sp1_query.num_rows());
              		
				/*l_rows.setAttribute("count", lstrCount);
  	            l_rows.setAttribute("startrow", String.valueOf(l_start_row));
  	            l_rows.setAttribute("endbefore", String.valueOf(l_sp1_query.num_rows() + l_start_row));
  		    	l_rows.setAttribute( "more", "true" );
  	    		*/
  	            	if( l_page.isDebug()) l_grid_query_doc.htmlXmlOut( l_out);
  		    
  		            String l_tx_xlt = l_page.properties().http_base() + "/xlt/action_custom_bp_search_results.xlt";
  	        	    if( l_page.isDebug())
  	            	{
  	                	l_out.println( "<h4>Grid Transformation Stylesheet</h4>");
  		                l_out.println( "<pre>" + l_tx_xlt + "</pre><br/>");
  	        	    }
  		           	l_grid_query_doc.transform( l_tx_xlt, l_out.getWriter());
  				    } //end else
    		} //end else
    		else
    		{
    		    String lstrReportURL = l_sp1.getOutString(5);
    		    //l_out.println(" Report URL: "+lstrReportURL);
    		    l_out.println("<script language=\"JavaScript\">window.open('"+lstrReportURL+"','','width=800,height=650,scrollbars=yes,addressbar=yes,toolbar=yes,menubar=yes,resizable=yes,maximize=true');</script>");
    		}
 	}  //end if
   	
	//=========================================================================
	// Close the page up
	//=========================================================================  
	l_out.println("<script language=\"JavaScript\"> document.main.CLIENT_OPERATOR.disabled = true; document.body.scrollTop=window.screen.availHeight-50;</script>"); 
  l_out.println("<script language=\"JavaScript\"> function setValues() { document.pstmain.OPERAND10_SELECTED_TEXT.value = document.main.OPERAND_10.options[document.main.OPERAND_10.selectedIndex].text; document.pstmain.OPERAND11_SELECTED_TEXT.value = document.main.OPERAND_11.options[document.main.OPERAND_11.selectedIndex].text; document.pstmain.OPERAND12_SELECTED_TEXT.value = document.main.OPERAND_12.options[document.main.OPERAND_12.selectedIndex].text; document.pstmain.OPERAND13_SELECTED_TEXT.value = document.main.OPERAND_13.options[document.main.OPERAND_13.selectedIndex].text; document.pstmain.SORTORDER_SELECTED_TEXT.value = document.main.ORDERBY.options[document.main.ORDERBY.selectedIndex].text+' '+document.main.SORTBY.options[document.main.SORTBY.selectedIndex].text;}</script>");
	
	l_page.bottom();
	l_out.add_skin(l_page.session());
} //end try
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    wds_html_page.clientSideTimedRedirect( l_out, mde_action_base.m_logon_page, 2);
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h2>wds_xml_session_exception</h2>");
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    l_out.add_skin();
}
catch( Exception e)
{
    l_out.println( "<h2>System Error</h2>");
    l_out.println( "<div class=\"known-exception-text\">"
                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                 + "</div>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    l_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
}

finally
{
  if( l_db != null)
  {
      l_db.close();
      l_db = null;
  }
 	if( l_sp2 != null)
 	{
       l_sp2.closeStmt();
       l_sp2 = null;
  }
  if( l_sp1 != null)
  {
       l_sp1.closeStmt();
       l_sp1 = null;
  }
}
%>









































																							