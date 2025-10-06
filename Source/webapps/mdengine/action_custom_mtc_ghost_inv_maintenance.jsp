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
	
	Vector ghost_inv_id=new Vector();
    Vector oem=new Vector();
    Vector device_serial_number=new Vector();
    Vector device_asset_tag=new Vector();
    Vector number_of_units=new Vector();
    Vector allocation_location=new Vector();
    Vector expiration_date=new Vector();
    Vector type_of_asset=new Vector();
    Vector io_number_of_shipping_chgs=new Vector();
    Vector owner=new Vector();
    Vector product_arriving_from=new Vector();
    Vector tracking=new Vector();
	int noRows=1;
	Logger m_log					=	null;

	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream l_out = new mde_skinstream (out, " multi_form=\"Y\" ");
	
	String errorMsg 	 =  "";	
	String msg 			 = 	"";
	
	if(request.getParameter("msg") != null)
		msg = request.getParameter("msg");
	if(request.getParameter("errorMsg") != null)
		errorMsg = request.getParameter("errorMsg");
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
        
	
        l_out.println("<script src=\"csjs/fetch.js\" type=\"text/javascript\"></script>");
        l_out.println("<script src=\"csjs/util.js\" type=\"text/javascript\"></script>");	
		l_out.println("<script src=\"csjs/client.js\" type=\"text/javascript\"></script>");
		
        l_out.println("<script type='text/javascript'>");
        l_out.println("window.onLoad = setupDynaRequest();");
        l_out.println("var changeValue = '';");
        
        l_out.println("function validate(obj)");
        l_out.println("{");
        l_out.println("	//NOUNITS_ EXPDATE_ NOSHIPCHARGES_");
        l_out.println("	var strName = obj.name");
        l_out.println("	var objName = strName.split('_');");
        l_out.println("	if(objName[0] == 'NOUNITS' || objName[0] == 'NOSHIPCHARGES') ");
        l_out.println("	{ ");
        l_out.println("		if(!isNumeric(obj.value)) ");
        l_out.println("		{");
        l_out.println("		 	alert('Please eneter a valid numeric value.');");
        l_out.println("		 	obj.focus(); ");
        l_out.println("		 	return false;");
        l_out.println("		 }");
        l_out.println("		 else");
        l_out.println("		 { ");
        l_out.println("		 	return true; ");
        l_out.println("		 }");
        l_out.println("	} else if(objName[0] == 'EXPDATE') { ");
        l_out.println("		if(!isValidDateStr(obj.value,'Expiration Date')) { obj.focus(); }");
        l_out.println("	} else { ");
        l_out.println("		return true;");
        l_out.println("} }");
        
        l_out.println("function setchange(ct,obj) { ");   
        l_out.println("if(validate(obj)) { ");
       	l_out.println("	var valFound = false;");
        l_out.println("changeValue = document.pstmain2.CHANGED_VAL.value;");
        l_out.println("	if(changeValue!='')");
        l_out.println("	{");      
        l_out.println("		var strVal   = changeValue.split('_');");        
        l_out.println("		for(var n=0;n<strVal.length;n++)");
        l_out.println("		{");
        l_out.println("		  if(strVal[n]==ct)");
        l_out.println("			valFound = true;");
        l_out.println("		}");
        l_out.println("	}");        
        l_out.println("	if(!valFound)");
        l_out.println("	{");        
        l_out.println("		if(changeValue == '') ");
        l_out.println("			changeValue = ct; ");
        l_out.println("		else ");
        l_out.println("			changeValue = changeValue +'_' + ct;");
        l_out.println("	}");
        l_out.println("document.pstmain2.CHANGED_VAL.value=changeValue;");
        l_out.println("}");
        l_out.println("}");
        
        l_out.println("function getData(str)");						
        l_out.println(" {");        
        l_out.println("     document.pstmain1.DEVICE_DESCRIPTION.value=document.main1.DEVICE_TYPE.options[document.main1.DEVICE_TYPE.options.selectedIndex].text;");
        
        l_out.println(" 	if(str=='SEARCH')");
        l_out.println(" 	{");
        l_out.println("			document.pstmain1.SEARCH_FLAG.value = 'Y';");	
        l_out.println("			document.pstmain1.MODE.value = 'SEARCH';");	
        l_out.println("			document.pstmain1.action = 'action_custom_mtc_ghost_inv_maintenance.jsp';");	
        l_out.println(" 		processmain1(this);");
        l_out.println(" 	}");
        l_out.println(" 	else if(str=='NEW')");
        l_out.println(" 	{");
        l_out.println("			document.pstmain1.SEARCH_FLAG.value = 'Y';");	
        l_out.println("			document.pstmain1.MODE.value = 'NEW';");	
        l_out.println("			document.pstmain1.action = 'action_custom_mtc_ghost_inv_maintenance.jsp';");	
        l_out.println(" 		processmain1(this);");
        l_out.println(" 	}");
        l_out.println(" 	else if(str=='SAVE')");
        l_out.println(" 	{");
        l_out.println(" 		if(document.pstmain2.CHANGED_VAL.value != '')");
        l_out.println(" 		{");        
        l_out.println(" 			processmain2();");
        l_out.println(" 			document.pstmain2.action=\"action_custom_mtc_ghost_inv_maintenance_p.jsp\";");
        l_out.println(" 			document.pstmain2.submit();");        
        l_out.println(" 		}");
        l_out.println(" 		else");
        l_out.println(" 		{");
        l_out.println(" 			alert('No values changes to save.');");
        l_out.println(" 		}");
        l_out.println(" 	}");
        l_out.println("}");	
        
        l_out.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		

		wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
		l_page.isDebug();
		 
		if( l_page.isDebug()) l_page.dump( l_out);
		l_db = new mde_custom_page (l_page, l_out);
		
		
		//==============================================================================

	 	
		if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");
	 	// print header
	    l_out.println("<div class=\"screen-description\">Microsoft Ghost Inventory Maintenance</div><br><br></div>");	
		
	    if(msg.equals("Y"))
	 	{	 		
	 		l_out.println("<div class=\"savemsg-text\">"+errorMsg+"</div>");		    
	 	}
	    if(msg.equals("N"))
	 	{	 		
	 		l_out.println("<div class=\"known-exception-text\">"+errorMsg+"</div>");		    
	 	}
	 	
	 	wds_form l_form1 = new wds_form ( l_out, "main1", "");
	 	wds_form l_form2 = new wds_form ( l_out, "main2", "");
	 	
	 	//=============================================================================
		// Declaration and Initialize of parameters 
		//=============================================================================
	    
		Vector l_client_lov		=	new Vector();	
	 	Vector l_device_Type	=	new Vector();
	 	
		String	user_id			=	"";
		String	l_client		=	"";
		String	l_deviceType	=	"";
		String	strSearchFlag	=	"N";
		String	strMode			=	"";
		
		user_id					=	l_page.session().getValue("USER_ID");			
		l_client				=	l_page.session().getValue( "CLIENT");
		
		
		if( l_page.parameterExists( "MODE"))
		{
			strMode		=	l_page.getParameterString( "MODE");
		}
		if( l_page.parameterExists( "SEARCH_FLAG"))
		{
			strSearchFlag		=	l_page.getParameterString( "SEARCH_FLAG");
		}
		
		if( l_page.parameterExists( "DEVICE_TYPE"))
		{
			l_deviceType		=	l_page.getParameterString( "DEVICE_TYPE");
		}
		
		if( l_page.parameterExists( "CLIENT"))
		{
			l_client = l_page.getParameterString( "CLIENT");
			session.setAttribute("SELECTEDCLIENT",l_client);
		}
		else if(session.getAttribute("SELECTEDCLIENT") != null)
		{
	        l_client = (String)session.getAttribute("SELECTEDCLIENT"); 
		}  
		//=====================================================================================
		// Creating Client LOV

		wds_query     l_sp1_query1      = 	l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");		
      	l_client_lov 					= 	l_db.db().nameValueVector( l_sp1_query1);
      	
      	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "MCSFT_GHOST_INVENTORY_PKG.Device_desc_LOV",2,false);
		l_sp1.setString(l_client);						//1 Client
		int l_iIdxCur1 = l_sp1.setOutCursor(); 		//2 Out Cursor		
		l_sp1.execute();

		wds_query l_sp1_query = l_sp1.getQuery();
        l_sp1.closeStmt();
   	 	
        if( l_page.isDebug()) l_out.println( "Executed Procedure: " + l_sp1.exec_str());
       
   	 	for( int ii = 0; ii < l_sp1_query.num_rows(); ++ii)
        {
   	 		l_device_Type.add( new wds_ro_pair(l_sp1_query.col( ii, 0).getString(),l_sp1_query.col( ii, 0).getString()));
        }
	    if( l_page.isDebug()) l_page.dump( l_out, "Device Description", l_device_Type );
	    
	    
	    
		   
		//=================== End of Getting Client =============================================	
		wds_element CLIENT = null;		
		l_form1.add(CLIENT = new wds_sel_query(l_form1, false,"Client", "CLIENT",l_client, true, l_client_lov));
		
		wds_element deviceDesc = null;
		l_form1.add(deviceDesc = new wds_sel_query(l_form1, false,"Device Type/Device Description", "DEVICE_TYPE",l_deviceType, true, l_device_Type));
		deviceDesc.setMoreAttrib("onChange=\"javaScript:getData('SEARCH');\"");
		
		l_form1.add(new wds_hidden(l_form1, "SEARCH_FLAG", ""));
		l_form1.add(new wds_hidden(l_form1, "MODE", ""));
		l_form1.add(new wds_hidden(l_form1, "DEVICE_DESCRIPTION", ""));
				
		l_form1.setSubmitButtonText("");
		l_form1.render_all();

		if(strSearchFlag.equalsIgnoreCase("Y"))
		{
			l_out.println( "<form name=\"main2\">");
			
			l_out.println( "<input type=\"hidden\" name=\"CHANGED_VAL\" value=\"\">  ");
	        l_out.println( "<input type=\"hidden\" name=\"CLIENT\" value=\"\">  ");				
	        l_out.println( "<input type=\"hidden\" name=\"DEVICE_DESCRIPTION\" value=\"\">  ");
	        l_out.println( "<input type=\"hidden\" name=\"DEVICE_TYPE\" value=\"\">  ");
	        
	        l_out.println( "<input type=\"hidden\" name=\"MODE\" value=\""+strMode+"\">  ");
			
	        if(strMode.equalsIgnoreCase("SEARCH"))
			{
				l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "MCSFT_GHOST_INVENTORY_PKG.get_MCSFT_GHOST_INV",3,false);
				l_sp2.setString(l_client);						
				l_sp2.setString(l_deviceType);						
				int l_iIdxCur2 = l_sp2.setOutCursor(); 				
				l_sp2.execute();
	
				wds_query l_sp2_query = l_sp2.getQuery();
		        l_sp2.closeStmt();
		   	 	
		        if( l_page.isDebug()) l_out.println( "Executed Procedure: " + l_sp2.exec_str());
		        l_out.println( "<input type=\"hidden\" name=\"NO_ROWS\" value=\""+l_sp2_query.num_rows()+"\">  ");
		       
		        
		        
		        noRows = l_sp2_query.num_rows();
		        
		   	 	for( int k = 0; k < noRows; ++k)
		        {
		   	 				   	 			
		   	 		ghost_inv_id.add(l_sp2_query.col( k, 0).getString());		   	 		
		   	 		if(l_page.parameterExists("OEM_"+k))
						oem.add(l_page.getParameterString("OEM_"+k));
		   	 		else
		   	 			oem.add(l_sp2_query.col( k, 1).getString());
		   	 		
					if(l_page.parameterExists("DSNO_"+k))
						device_serial_number.add(l_page.getParameterString("DSNO_"+k));
					else
						device_serial_number.add(l_sp2_query.col( k, 2).getString());
					
					if(l_page.parameterExists("DASTAG_"+k))
						device_asset_tag.add(l_page.getParameterString("DASTAG_"+k));
					else
						device_asset_tag.add(l_sp2_query.col( k, 3).getString());
					
					if(l_page.parameterExists("NOUNITS_"+k))
						number_of_units.add(l_page.getParameterString("NOUNITS_"+k));
					else
						number_of_units.add(l_sp2_query.col( k, 4).getString());
					
					if(l_page.parameterExists("ALOC_"+k))
						allocation_location.add(l_page.getParameterString("ALOC_"+k));
					else
						allocation_location.add(l_sp2_query.col( k, 5).getString());
					
					if(l_page.parameterExists("EXPDATE_"+k))
						expiration_date.add(l_page.getParameterString("EXPDATE_"+k));
					else
						expiration_date.add(l_sp2_query.col( k, 6).getString());
					
					if(l_page.parameterExists("TYPEOFASSET_"+k))
						type_of_asset.add(l_page.getParameterString("TYPEOFASSET_"+k));
					else
						type_of_asset.add(l_sp2_query.col( k, 7).getString());
					
					if(l_page.parameterExists("NOSHIPCHARGES_"+k))
						io_number_of_shipping_chgs.add(l_page.getParameterString("NOSHIPCHARGES_"+k));
					else
						io_number_of_shipping_chgs.add(l_sp2_query.col( k, 8).getString());
					
					if(l_page.parameterExists("OWNER_"+k))
						owner.add(l_page.getParameterString("OWNER_"+k));
					else
						owner.add(l_sp2_query.col( k, 9).getString());
					
					if(l_page.parameterExists("ARRIVINGFFROM_"+k))
						product_arriving_from.add(l_page.getParameterString("ARRIVINGFFROM_"+k));
					else
						product_arriving_from.add(l_sp2_query.col( k, 10).getString());
					
					if(l_page.parameterExists("TRACKING_"+k))
						tracking.add(l_page.getParameterString("TRACKING_"+k));
					else
						tracking.add(l_sp2_query.col( k, 11).getString());	
					
		        }
			}
			else if(strMode.equalsIgnoreCase("NEW"))
			{
				noRows = 1;				
				int k = 0;
				ghost_inv_id.add("");
				
				if(l_page.parameterExists("OEM_"+k))
					oem.add(l_page.getParameterString("OEM_"+k));
	   	 		else
	   	 			oem.add("");
	   	 		
				if(l_page.parameterExists("DSNO_"+k))
					device_serial_number.add(l_page.getParameterString("DSNO_"+k));
				else
					device_serial_number.add("");
				
				if(l_page.parameterExists("DASTAG_"+k))
					device_asset_tag.add(l_page.getParameterString("DASTAG_"+k));
				else
					device_asset_tag.add("");
				
				if(l_page.parameterExists("NOUNITS_"+k))
					number_of_units.add(l_page.getParameterString("NOUNITS_"+k));
				else
					number_of_units.add("");
				
				if(l_page.parameterExists("ALOC_"+k))
					allocation_location.add(l_page.getParameterString("ALOC_"+k));
				else
					allocation_location.add("");
				
				if(l_page.parameterExists("EXPDATE_"+k))
					expiration_date.add(l_page.getParameterString("EXPDATE_"+k));
				else
					expiration_date.add("");
				
				if(l_page.parameterExists("TYPEOFASSET_"+k))
					type_of_asset.add(l_page.getParameterString("TYPEOFASSET_"+k));
				else
					type_of_asset.add("");
				
				if(l_page.parameterExists("NOSHIPCHARGES_"+k))
					io_number_of_shipping_chgs.add(l_page.getParameterString("NOSHIPCHARGES_"+k));
				else
					io_number_of_shipping_chgs.add("");
				
				if(l_page.parameterExists("OWNER_"+k))
					owner.add(l_page.getParameterString("OWNER_"+k));
				else
					owner.add("");
				
				if(l_page.parameterExists("ARRIVINGFFROM_"+k))
					product_arriving_from.add(l_page.getParameterString("ARRIVINGFFROM_"+k));
				else
					product_arriving_from.add("");
				
				if(l_page.parameterExists("TRACKING_"+k))
					tracking.add(l_page.getParameterString("TRACKING_"+k));
				else
					tracking.add("");
				
			}
			
	   	 	for( int i = 0; i < noRows; ++i)
	        {
	   	 		if(i == 0)
				    {
					    
						l_out.println( "<table style=\"height: 125;\" ><tr><td>");
							l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 200;width:1150;\" >");
						    l_out.println( "<span class=\"form-matrix\">");
							    l_out.println( "<table cellspacing=\"0\">");
							    
							    l_out.println( "<tr>");
									    l_out.println( "<th style=\"vertical-align: middle;\">OEM</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Device Serial Number</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Device Asset Tag</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Number of Units</th>");		    
									    l_out.println( "<th style=\"vertical-align: middle;\">Allocation Location</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Expiration Date</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Type of Asset</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">IO Number of Shipping charges</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Owner</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Product Arriving From</th>");
									    l_out.println( "<th style=\"vertical-align: middle;\">Tracking</th>");
								    l_out.println( "</tr>");
					    }
					    
					   
						    l_out.println( "<tr>");
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"hidden\" name=\"GOST_INV_ID_"+i+"\" value=\""+ghost_inv_id.get(i)+"\">  ");
					            l_out.println( "<input type=\"hidden\" name=\"COUNTER_"+i+"\" value=\""+i+"\">  ");
					            
					            
					            l_out.println( "<input type=\"text\" name=\"OEM_"+i+"\" value=\""+oem.get(i)+"\" size=\"6\" onblur=\"setchange("+i+",this)\">  ");					            
					            l_out.println( "</td>");
				
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"DSNO_"+i+"\" value=\""+device_serial_number.get(i)+"\" size=\"20\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");
					            
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"DASTAG_"+i+"\" value=\""+device_asset_tag.get(i)+"\" size=\"15\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");
					            
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"NOUNITS_"+i+"\" value=\""+number_of_units.get(i)+"\" size=\"5\" onblur=\"setchange("+i+",this)\">  ");            
					            l_out.println( "</td>");
				
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"ALOC_"+i+"\" value=\""+allocation_location.get(i)+"\" size=\"15\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");
				
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"EXPDATE_"+i+"\" value=\""+expiration_date.get(i)+"\" size=\"8\" onblur=\"setchange("+i+",this)\">  ");
					            //l_out.println( "&nbsp;<a href=\"javascript:popupCalendar( document.main1.SEARCH_FLAG);\"><img src=\"images/calendar.gif\" border=\"0\"></a>");

					            l_out.println( "</td>");
					            
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"TYPEOFASSET_"+i+"\" value=\""+type_of_asset.get(i)+"\" size=\"15\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");
					            
					            
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"NOSHIPCHARGES_"+i+"\" value=\""+io_number_of_shipping_chgs.get(i)+"\" size=\"6\" onblur=\"setchange("+i+",this)\">  ");            
					            l_out.println( "</td>");
				
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"OWNER_"+i+"\" value=\""+owner.get(i)+"\" size=\"15\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");
				
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"ARRIVINGFFROM_"+i+"\" value=\""+product_arriving_from.get(i)+"\" size=\"15\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");
					            
					            l_out.println( "<td>");
					            l_out.println( "<input type=\"text\" name=\"TRACKING_"+i+"\" value=\""+tracking.get(i)+"\" size=\"20\" onblur=\"setchange("+i+",this)\">  ");
					            l_out.println( "</td>");				
						    l_out.println( "</tr>");
						    
					if(i == noRows-1)	    
					{
						    	l_out.println( "</table>");
				    		l_out.println( "</span>");
						l_out.println( "</div>");
						l_out.println( "</td></tr></table><br/>");
					}
	        }
			l_out.println("<input class=\"form-button\" type=\"button\" name=\"Reset\" value=\"  Reset  \" onclick=\"location.href = 'action_custom_mtc_ghost_inv_maintenance.jsp?reset=Y';\">");	   
			l_out.println("<input class=\"form-button\" type=\"button\" name=\"Back\" value=\"  Back  \" onclick=\"location.href = \'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "\';\">");	
			l_out.println("<input class=\"form-button\" type=\"button\" name=\"New\" value=\"  New  \" onclick=\"getData('NEW');\">");	
			l_out.println("<input class=\"form-button\" type=\"button\" name=\"SAVE\" value=\"  SAVE  \" onclick=\"getData('SAVE');\">");
			l_out.println( "</form>");
			
			l_out.println( "<form name=\"pstmain2\" method=\"POST\">");
			l_out.println( "<input type=\"hidden\" name=\"NO_ROWS\" value=\""+noRows+"\">  ");
			l_out.println( "<input type=\"hidden\" name=\"CHANGED_VAL\" value=\"\">  ");
			l_out.println( "<input type=\"hidden\" name=\"CLIENT\" value=\"\">  ");				
		    l_out.println( "<input type=\"hidden\" name=\"DEVICE_DESCRIPTION\" value=\"\">  ");
		    l_out.println( "<input type=\"hidden\" name=\"DEVICE_TYPE\" value=\"\">  ");
		    l_out.println( "<input type=\"hidden\" name=\"MODE\" value=\"\">  ");
		    
			String scriptMain2 = "";
			
			scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.CLIENT\").value = eval(\"document.pstmain1.CLIENT\").value;";
			scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.DEVICE_DESCRIPTION\").value = eval(\"document.pstmain1.DEVICE_DESCRIPTION\").value;";
			scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.DEVICE_TYPE\").value = eval(\"document.pstmain1.DEVICE_TYPE\").value;";
			scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.MODE\").value = eval(\"document.main2.MODE\").value;";
			
			for( int i = 0; i < noRows; ++i)
	        {
	            l_out.println( "<input type=\"hidden\" name=\"GOST_INV_ID_"+i+"\" value=\""+ghost_inv_id.get(i)+"\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.GOST_INV_ID_"+i+"\").value = eval(\"document.main2.GOST_INV_ID_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"COUNTER_"+i+"\" value=\""+i+"\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.COUNTER_"+i+"\").value = eval(\"document.main2.COUNTER_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"OEM_"+i+"\" value=\""+oem.get(i)+"\" size=\"6\">  ");	
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.OEM_"+i+"\").value = eval(\"document.main2.OEM_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"DSNO_"+i+"\" value=\""+device_serial_number.get(i)+"\" size=\"20\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.DSNO_"+i+"\").value = eval(\"document.main2.DSNO_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"DASTAG_"+i+"\" value=\""+device_asset_tag.get(i)+"\" size=\"15\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.DASTAG_"+i+"\").value = eval(\"document.main2.DASTAG_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"NOUNITS_"+i+"\" value=\""+number_of_units.get(i)+"\" size=\"5\">  ");            
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.NOUNITS_"+i+"\").value = eval(\"document.main2.NOUNITS_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"ALOC_"+i+"\" value=\""+allocation_location.get(i)+"\" size=\"15\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.ALOC_"+i+"\").value = eval(\"document.main2.ALOC_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"EXPDATE_"+i+"\" value=\""+expiration_date.get(i)+"\" size=\"8\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.EXPDATE_"+i+"\").value = eval(\"document.main2.EXPDATE_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"TYPEOFASSET_"+i+"\" value=\""+type_of_asset.get(i)+"\" size=\"15\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.TYPEOFASSET_"+i+"\").value = eval(\"document.main2.TYPEOFASSET_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"NOSHIPCHARGES_"+i+"\" value=\""+io_number_of_shipping_chgs.get(i)+"\" size=\"6\">  ");            
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.NOSHIPCHARGES_"+i+"\").value = eval(\"document.main2.NOSHIPCHARGES_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"OWNER_"+i+"\" value=\""+owner.get(i)+"\" size=\"15\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.OWNER_"+i+"\").value = eval(\"document.main2.OWNER_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"ARRIVINGFFROM_"+i+"\" value=\""+product_arriving_from.get(i)+"\" size=\"15\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.ARRIVINGFFROM_"+i+"\").value = eval(\"document.main2.ARRIVINGFFROM_"+i+"\").value;";
	            
	            l_out.println( "<input type=\"hidden\" name=\"TRACKING_"+i+"\" value=\""+tracking.get(i)+"\" size=\"20\">  ");
	            scriptMain2 = scriptMain2 + "eval(\"document.pstmain2.TRACKING_"+i+"\").value = eval(\"document.main2.TRACKING_"+i+"\").value;";
	        }
			l_out.println( "</form>");
			 
			l_out.println("<script>");
			l_out.println("function processmain2()");						
	        l_out.println(" {");
	        l_out.println(scriptMain2);	        
	        l_out.println("}");	
	        l_out.println("</script>");
			
			
			
			
		}
     
        
        l_page.bottom();
        l_out.add_skin( l_page.session());
		

	} catch(wds_xml_session_exception e) {
		l_out.println("<h2>Session Terminated</h2>");
	    wds_html_page.clientSideTimedRedirect(l_out, mde_action_base.m_logon_page, 2);
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	    	l_out.println("<h2>wds_xml_session_exception</h2>");
	    	l_out.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	    	l_out.println("<pre>");
	    	l_out.dumpStackTrace(e);
	    	l_out.println("</pre>");
	    }
	    l_out.add_skin();
	} catch(Exception e) {
		l_out.println("<h2>System Error</h2>");
		l_out.println("<div class=\"known-exception-text\">"
	                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
	                 + "</div>");
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	    	l_out.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	    	l_out.println("<pre>");
	    	l_out.dumpStackTrace(e);
	    	l_out.println("</pre>");
	    }
	    l_out.add_skin();	 
	} 
	finally
	{
    	if( l_db != null)
        	l_db.close();       
	}
%>	