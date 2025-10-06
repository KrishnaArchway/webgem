<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*,
org.apache.log4j.*" 
%>

<%
	mde_custom_page l_db   = null;
	wds_oracle_sp   l_sp1          = null;
	wds_oracle_sp   l_sp2          = null;
	wds_oracle_sp   l_sp3          = null;
	wds_oracle_sp   l_sp4          = null;
	wds_oracle_sp   l_sp5          = null;
	wds_oracle_sp   l_sp6          = null;
	Logger m_log = null;

	Vector dispositions = new Vector(3);
	
	String show = "";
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

		output.println("function validateForm() {");
		output.println("var emails;");
		output.println("emails = document.f1.EMAILID.value;");
		output.println("var emailSplit = emails.split(',');");
		output.println("for(var i=0;i<emailSplit.length;i++)");
		output.println("{");
		output.println("document.pstf1.EMAILADDRESS.value = emailSplit[i];");	
		output.println("var ptext = CheckElemEMail(document.pstf1.EMAILADDRESS,document.pstf1.EMAILADDRESS,'Contact Email Address',true);");
		output.println("if(ptext !='') { alert(ptext); return false; }");
		output.println("}");
	
		output.println("if(document.f1.WILLREORDER.checked==true && document.f1.REORDERQTYREACHES.value=='') {");
		output.println("alert('Please enter value in Reorder When Qty Reaches')");
		output.println("return false; ");
		output.println("} else if((document.f1.LEADDESC.value !='-null-' || document.f1.LEADDESC.value =='') && document.f1.LEADTIMES.value==''){ ");
		output.println(" alert('Please enter value in Lead Time')");
		output.println("return false; //}");
		output.println(" } else { processmain(this); }");
		
		output.println("}");
		
		output.println("</script>");

		//=============================================================================
	    // Page Header
    	//=============================================================================
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    	curPage.isDebug();
		/*show = (String)request.getParameter("show");
		if(show==null)
			show="N";
		String itemNo="";
		if(show.equals("Y"))
			itemNo= request.getParameter("ITEMNUMBER");
*/
	    if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	
		if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	    output.println("<div class=\"screen-description\">ARN</div>");	


	    // create form
	    wds_multi_form multiForm = new wds_multi_form (output, "main", "action_custom_arn_request_p.jsp");
	    wds_form mainForm = multiForm.main_form();

		String l_onChange = " onChange=\"document.pst"+mainForm.form_name()+".action = 'action_custom_arn_request.jsp?reload=Y'; "+ "process"+mainForm.form_name()+"(this.form,true); dalert('x3');\" ";

	    //=============================================================================
	    // Initialize the vectors
    	//=============================================================================
	    
		Vector l_brand_lov				=	new Vector ();
		Vector l_materialtype_lov		=	new Vector ();
		Vector l_invenownergroup_lov	=	new Vector ();
		Vector l_unitmeasure_lov		=	new Vector ();
		Vector l_itemorder_lov			=	new Vector ();
		Vector l_leadtime_lov			=	new Vector ();
		Vector l_before_push_lov		=	new Vector ();
		Vector l_department_lov			=	new Vector ();
		Vector l_client_lov				=	new Vector ();
		Vector l_invenowner_lov			=	new Vector ();

		//=================== Getting Client =============================
		
		String user_id	=	"";
		String l_client =	"";

		l_client		=	curPage.session().getValue( "CLIENT");
		user_id			=	curPage.session().getValue("USER_ID");	
		
		if( curPage.parameterExists( "reload"))
		{
			l_client				= 	curPage.getParameterString("CLIENT");
			user_id					=	l_db.db().selectValueString("select a.DESCRIPTION from CLIENT a where CLIENT='"+l_client+"'");
			System.out.println("User Id : " + user_id);

		}
		else if(session.getAttribute("WG_CLIENT") != null)
		{
			l_client = (String)session.getAttribute("WG_CLIENT");
			user_id					=	l_db.db().selectValueString("select a.DESCRIPTION from CLIENT a where CLIENT='"+l_client+"'");
		}

		if(l_client.equals("-null-") || l_client =="")
			l_client="0";

		 	
		wds_query     l_sp1_query1      = l_db.db().select( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");

		
      	l_client_lov = l_db.db().nameValueVector( l_sp1_query1);
		   
		//=================== End of Getting Client ======================

		//=================== Getting Brands =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Brands vector</h3>");
		
    	l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "FRMNFSSTOCKDETAIL.BRAND_LOV",4);
    	//l_sp1.setString(curPage.session().getValue("CLIENT" )); //1
		l_sp1.setString(l_client); //1
    	int l_iIdxCur1 = l_sp1.setOutCursor(); //2
    	l_sp1.setOutString();		//3
		l_sp1.setOutString();       //4
    	l_sp1.execute();

		String errorCode1 = l_sp1.getOutString(3);
	 	String errorMsg1 = l_sp1.getOutString(4);
		
		if(errorCode1 != null && !errorCode1.equals("0")) 
		{
			throw new Exception(errorMsg1);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp1.getQuery();
	        l_sp1.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp1.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); i++)
	        {
	            l_brand_lov.add( new wds_ro_pair(l_sp1_query.col( i, 1).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Brand", l_brand_lov );
		}	   
		//=================== End of Getting Brands =============================		
		//=================== Getting Department ================================
		if( curPage.isDebug()) output.println( "<h3>Getting Department vector</h3>");
		
    	l_sp6 = new wds_oracle_sp(l_db.get_base_connection(), "WG_COMMON_LOV_PKG.DEPARTMENT_LOV",4);
    	//l_sp6.setString(curPage.session().getValue("CLIENT" )+"|A"); //1
    	l_sp6.setString(l_client+"|A"); //1
    	int l_iIdxCur6 = l_sp6.setOutCursor(); //2
    	l_sp6.setOutString();		//3
		l_sp6.setOutString();       //4
    	l_sp6.execute();

		String errorCode6	= l_sp6.getOutString(3);
	 	String errorMsg6	= l_sp6.getOutString(4);
		
		if(errorCode6 != null && !errorCode6.equals("0")) 
		{
			throw new Exception(errorMsg6);
 		} 
 		else 
 		{
	        wds_query l_sp1_query = l_sp6.getQuery();
	        l_sp6.closeStmt();
       	 	if( curPage.isDebug()) output.println( "Executed Procedure: " + l_sp6.exec_str());
	        for( int i = 0; i < l_sp1_query.num_rows(); ++i)
	        {
	            l_department_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Department", l_department_lov );
		}	   
		//=================== End of Department ================================
		
		//=================== Getting Inventory Owner ================================
		if( curPage.isDebug()) output.println( "<h3>Getting Inventory Owner vector</h3>");
		
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMNFSSTOCKDETAIL.INVENTORY_LOV",4);
    	//l_sp3.setString(curPage.session().getValue("CLIENT")); //1
    	l_sp3.setString(l_client); //1
    	int l_iIdxCur3 = l_sp3.setOutCursor(); //2
    	l_sp3.setOutString();		//3
		l_sp3.setOutString();       //4
    	l_sp3.execute();

		String errorCode3	= l_sp3.getOutString(3);
	 	String errorMsg3	= l_sp3.getOutString(4);
		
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
	          //   m_log.debug("Inventory Owner -------------------- : " +l_sp1_query.col( i, 0).getString());
				l_invenowner_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 1).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Iventory Owner", l_invenowner_lov );
		}	   
		//=================== End of Inventory Owner ================================
		
		//=================== Unit of Measure ===================================		

		l_unitmeasure_lov.add(new wds_ro_pair ("SHEET", "SHEET"));
		l_unitmeasure_lov.add(new wds_ro_pair ("CASE", "CASE"));
		l_unitmeasure_lov.add(new wds_ro_pair ("BOX", "BOX"));
		l_unitmeasure_lov.add(new wds_ro_pair ("EACH", "EACH"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PACK", "PACK"));
		l_unitmeasure_lov.add(new wds_ro_pair ("PAD", "PAD"));
		l_unitmeasure_lov.add(new wds_ro_pair ("SET", "SET"));
		//=================== End Unit of Measure ===================================	
		
		//=================== Lead Time =======================================		

		l_leadtime_lov.add(new wds_ro_pair ("DAYS", "DAY(S)"));
		l_leadtime_lov.add(new wds_ro_pair ("WEEKS", "WEEK(S)"));
		l_leadtime_lov.add(new wds_ro_pair ("MONTHS", "MONTH(S)"));
		l_leadtime_lov.add(new wds_ro_pair ("YEARS", "YEAR(S)"));
		//=================== End Lead Time ===================================	
		
		//=================== Inventory Owner =======================================
		l_invenownergroup_lov.add(new wds_ro_pair ("DAY1", "DAY1"));
		l_invenownergroup_lov.add(new wds_ro_pair ("DAY2", "DAY2"));
		l_invenownergroup_lov.add(new wds_ro_pair ("DAY3", "DAY3"));
		//=================== End of Inventory Owner ================================


		//=================== Getting Material Type =============================
		/*if( curPage.isDebug()) output.println( "<h3>Getting Material Type vector</h3>");
		
    	l_sp2 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFSTOCKDETAIL.MAT_TYPE_LOV",4);
    	l_sp2.setString(curPage.session().getValue("CLIENT" )); //1
    	int l_iIdxCur2 = l_sp2.setOutCursor(); //2
    	l_sp2.setOutString();		//3
		l_sp2.setOutString();       //4
    	l_sp2.execute();

		String errorCode2 = l_sp2.getOutString(3);
	 	String errorMsg2 = l_sp2.getOutString(4);
		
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
	            l_materialtype_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Material Type", l_materialtype_lov );
		}
	    */
		//=================== End of Getting Material Type =============================
		
		/*
		//=================== Getting Inventory Owner Group =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Inventory Owner Group vector</h3>");
		    	
		wds_query     l_sp1_query1      = l_db.db().select( "select a.REPORTING_LEVEL_ID||'|'||CLIENT, a.DESCRIPTION from REPORTING_LEVELS a where 1=1 and a.CLIENT = "+curPage.session().getValue("CLIENT" )+" AND a.DESCRIPTION LIKE 'OWNER%' AND a.VALID_FLAG = 'Y' order by 1");

		
      	l_invenownergroup_lov = l_db.db().nameValueVector( l_sp1_query1);
	    
		//=================== End of Getting Inventory Owner Group =============================		
		 
		//=================== Getting Order Type =============================
		if( curPage.isDebug()) output.println( "<h3>Getting Order Type vector</h3>");
		
    	l_sp3 = new wds_oracle_sp(l_db.get_base_connection(), "FRMMFSTOCKDETAIL.REP_LVL_LOV2",4);
    	l_sp3.setString(curPage.session().getValue("CLIENT" ));  //1
    	int l_iIdxCur3 = l_sp3.setOutCursor(); //2
    	l_sp3.setOutString();		//3
		l_sp3.setOutString();       //4
    	l_sp3.execute();

		String errorCode3 = l_sp3.getOutString(3);
	 	String errorMsg3 = l_sp3.getOutString(4);
		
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
	            l_before_push_lov.add( new wds_ro_pair(l_sp1_query.col( i, 0).getString(),l_sp1_query.col( i, 0).getString()));
	        }
		    if( curPage.isDebug()) curPage.dump( output, "Material Type", l_before_push_lov );
		}
	    
		//=================== End of Getting Order Type =============================
		*/


		/**
		 * Begin Form1
		 */
	    wds_form form1 = multiForm.push_form("f1");
		wds_sel_query l_e = null;
		if(request.getParameter("source") == null || !request.getParameter("source").trim().equalsIgnoreCase("back"))
		{
			session.removeAttribute("WG_CLIENT");				//2
			session.removeAttribute("WG_SKUNUMBER");			//3	
			session.removeAttribute("WG_SKUDESC");				//4
			session.removeAttribute("WG_ESTORESKUDESC");		//5
			session.removeAttribute("WG_INVENTORYOWNER");		//6
			session.removeAttribute("WG_COSTCENTER");			//7
			session.removeAttribute("WG_BRAND");				//8
			session.removeAttribute("WG_DEPARTMENT");			//9
			session.removeAttribute("WG_UNITMEASURE");			//10
			session.removeAttribute("WG_UOMDESC");				//11
			session.removeAttribute("WG_MAXORDERQTY");			//12
			session.removeAttribute("WG_UNITCOST");				//13		
			session.removeAttribute("WG_SHIPPINGVENDOR");		//14
			session.removeAttribute("WG_MATERIALARRIVALDATE");	//15
			session.removeAttribute("WG_WILLREORDER");			//16
			session.removeAttribute("WG_REORDERQTYREACHES");	//17
			session.removeAttribute("WG_LEADTIMES");			//18
			session.removeAttribute("WG_LEADDESC");				//19
			session.removeAttribute("WG_OVERLIMITNOTIFICATION");//20
			session.removeAttribute("WG_RECEIVINGNOTIFICATION");//21
			session.removeAttribute("WG_LOWWATERNOTIFICATION");	//22
			session.removeAttribute("WG_DISPLAYESTORE");		//23
			session.removeAttribute("WG_ESOTRVIEWONLY");		//24
			session.removeAttribute("WG_BACKORDERALLOWED");		//25
			session.removeAttribute("WG_PROTECTED");			//26
			session.removeAttribute("WG_UPLOADIMAGE");			//27
			session.removeAttribute("WG_COMMENT");				//28
			session.removeAttribute("WG_EMAILID");				//29

		} //end if
		
		/*String l_client = curPage.session().getValue( "CLIENT");
		if( curPage.parameterExists( "self"))
			l_client = (String)session.getAttribute("WG_CLIENT");
		*/
		String lstrSkuNum = "";
		if(session.getAttribute("WG_SKUNUMBER") != null)
			lstrSkuNum = (String)session.getAttribute("WG_SKUNUMBER");			
		
		String lstrSkuDesc = "";
		if(session.getAttribute("WG_SKUDESC") != null)
			lstrSkuDesc = (String)session.getAttribute("WG_SKUDESC");

		String lstrEstoreSkuDesc = "";
		if(session.getAttribute("WG_ESTORESKUDESC") != null)
			lstrEstoreSkuDesc = (String)session.getAttribute("WG_ESTORESKUDESC");
	
		String lstrDepartment = "";
		if(session.getAttribute("WG_DEPARTMENT") != null)
			lstrDepartment = (String)session.getAttribute("WG_DEPARTMENT");			
		String lstrUnitCost = "";
		if(session.getAttribute("WG_UNITCOST") != null)
			lstrUnitCost = (String)session.getAttribute("WG_UNITCOST");
		String lstrLeadTimes = "";
		if(session.getAttribute("WG_LEADTIMES") != null)
			lstrLeadTimes = (String)session.getAttribute("WG_LEADTIMES");
		String lstrComment = "";
		if(session.getAttribute("WG_COMMENT") != null)
			lstrComment = (String)session.getAttribute("WG_COMMENT");
		String lstrUnitMeasure = "";
		if(session.getAttribute("WG_UNITMEASURE") != null)
			lstrUnitMeasure = (String)session.getAttribute("WG_UNITMEASURE");

		String lstrUmQty = "";
		if(session.getAttribute("WG_UNITMEASUREQTY") != null)
			lstrUmQty = (String)session.getAttribute("WG_UNITMEASUREQTY");
		
		
		String lstrShippingVend = "";
		if(session.getAttribute("WG_SHIPPINGVENDOR") != null)
			lstrShippingVend = (String)session.getAttribute("WG_SHIPPINGVENDOR");
		String lstrArrDt = "";
		if(session.getAttribute("WG_MATERIALARRIVALDATE") != null)
			lstrArrDt = (String)session.getAttribute("WG_MATERIALARRIVALDATE");
		
		String lstrWillReorder = "";
		if(session.getAttribute("WG_WILLREORDER") != null)
			lstrWillReorder = (String)session.getAttribute("WG_WILLREORDER");
		
		String lstrLeadDesc = "";
		if(session.getAttribute("WG_LEADDESC") != null)
			lstrLeadDesc = (String)session.getAttribute("WG_LEADDESC");
		String lstrUploadImg = "";
		if(session.getAttribute("WG_UPLOADIMAGE") != null)
			lstrUploadImg = (String)session.getAttribute("WG_UPLOADIMAGE");
		String lstrBrand = "";
		if(session.getAttribute("WG_BRAND") != null)
			lstrBrand = (String)session.getAttribute("WG_BRAND");
	
		String lstrReorderQty = "";
		if(session.getAttribute("WG_REORDERQTYREACHES") != null)
			lstrReorderQty = (String)session.getAttribute("WG_REORDERQTYREACHES");
		String lstrEmail = "";
		
		if(session.getAttribute("WG_EMAILID") != null)
			lstrEmail = (String)session.getAttribute("WG_EMAILID");
		else
			lstrEmail = l_db.db().selectValueString( "select bp.bill_to_e_mail from business_partner bp where bp.status = 'A' and bp.business_partner_type != 'CU' and bp.bill_to_e_mail is not null and rownum = 1 and bp.login_user_id = '" +user_id+"'" );																					
		//	lstrEmail = l_db.db().selectValueString( "select bp.bill_to_e_mail from business_partner bp where bp.status = 'A' and bp.business_partner_type != 'CU' and bp.bill_to_e_mail is not null and rownum = 1 and bp.login_user_id = '" +curPage.session().getValue("USER_ID")+"'" );																					
		
		String lstrOverLimitNotification ="";
		if(	session.getAttribute("WG_OVERLIMITNOTIFICATION") != null)
			lstrOverLimitNotification = (String)session.getAttribute("WG_OVERLIMITNOTIFICATION");
		String lstrLowWaterNotification ="";
		if(session.getAttribute("WG_LOWWATERNOTIFICATION") != null)
			lstrLowWaterNotification = (String)session.getAttribute("WG_LOWWATERNOTIFICATION");
		String lstrDisplayEstore="";
		if(session.getAttribute("WG_DISPLAYESTORE") != null)
			lstrDisplayEstore = (String)session.getAttribute("WG_DISPLAYESTORE");
		String lstrCC = "";
		if(session.getAttribute("WG_COSTCENTER") != null)
			lstrCC = (String)session.getAttribute("WG_COSTCENTER");

		String lstrUomDesc="";
		if(session.getAttribute("WG_UOMDESC") != null)
			lstrUomDesc = (String)session.getAttribute("WG_UOMDESC");

		String lstrInvOwner="";
		if(session.getAttribute("WG_INVENTORYOWNER") != null)
			lstrInvOwner = (String)session.getAttribute("WG_INVENTORYOWNER");

		String lstrMaxQty = "";
		if(session.getAttribute("WG_MAXORDERQTY") != null)
			lstrMaxQty = (String)session.getAttribute("WG_MAXORDERQTY");

		String lstrReceivingNotification="";
		if(session.getAttribute("WG_RECEIVINGNOTIFICATION") != null)
			lstrReceivingNotification = (String)session.getAttribute("WG_RECEIVINGNOTIFICATION");

		String lstrEstoreViewOnly="";
		if(session.getAttribute("WG_ESTOREVIEWONLY") != null)
			lstrEstoreViewOnly = (String)session.getAttribute("WG_ESTOREVIEWONLY");

		String lstrbackorder="";
		if(session.getAttribute("WG_BACKORDER") != null)
			lstrbackorder = (String)session.getAttribute("WG_BACKORDER");

		String lstrProtected="";
		if(session.getAttribute("WG_PROTECTED") != null)
			lstrProtected = (String)session.getAttribute("WG_PROTECTED");


	/*	String lstrInvGroup = "";
		if(session.getAttribute("WG_INVENTORYOWNERGROUP") != null)
			lstrInvGroup = (String)session.getAttribute("WG_INVENTORYOWNERGROUP");
		
		String lstrQty = "";
		if(session.getAttribute("WG_QUANTITY") != null)
			lstrQty = (String)session.getAttribute("WG_QUANTITY");
		String lstrBeforePush = "";
		if(session.getAttribute("WG_BEFORE_PUSH") != null)
			lstrBeforePush = (String)session.getAttribute("WG_BEFORE_PUSH");
		String lstrItemDist = "";
		if(session.getAttribute("WG_ITEMDISTRIBUTION") != null)
			lstrItemDist = (String)session.getAttribute("WG_ITEMDISTRIBUTION");																																													
		String lstrAfterPush = "";
		if(session.getAttribute("WG_AFTER_PUSH") != null)
			lstrAfterPush = (String)session.getAttribute("WG_AFTER_PUSH");			
		String lstrPromotion = "";
		if(session.getAttribute("WG_PROMOTIONCODE") != null)
			lstrPromotion = (String)session.getAttribute("WG_PROMOTIONCODE");	
		
		String lstrMatType = "";
		if(session.getAttribute("WG_MATERIALTYPE") != null)
			lstrMatType = (String)session.getAttribute("WG_MATERIALTYPE");
	*/	
		
		

		wds_element lobjElement = null;	

		//multiForm.add(new wds_sel_query(form1, false, "Client", "client", l_client, true, l_client_lov)); 
		multiForm.add(lobjElement=new wds_sel_query(form1, false, "Client", "client", l_client, true, l_client_lov)); 
		
		lobjElement.setMoreAttrib( l_onChange );

		multiForm.add(new wds_text(form1, false, "SKU #", "skuNumber", lstrSkuNum, true, 10, 40)); 
	    multiForm.add(new wds_text(form1, false, "SKU Description", "skuDesc", lstrSkuDesc, true, 40, 240));   
	    multiForm.add(lobjElement = new wds_text(form1, false, "eStore SKU Description", "estoreskuDesc", lstrEstoreSkuDesc, true, 40, 240)); 		
   	    lobjElement.setHelpText("(Max. 240 Chars)");  
		
		multiForm.add(new wds_sel_query(form1, false, "Inventory Owner", "inventoryowner", lstrInvOwner, true, l_invenowner_lov));   	
		multiForm.add(new wds_text(form1, false, "Cost Center", "costCenter", lstrCC, true, 40, 100));
		multiForm.add(new wds_sel_query(form1, false, "eStore Brand", "brand", lstrBrand, true, l_brand_lov));   	
		multiForm.add(new wds_sel_query(form1, false, "Department", "department", lstrDepartment, true, l_department_lov));   		
		multiForm.add(l_e= new wds_sel_query(form1, false, "Unit of Measure", "unitMeasure", lstrUnitMeasure, true, l_unitmeasure_lov));   
		multiForm.add(new wds_text(form1, false, "UOM Description", "uomDesc", lstrUomDesc, true, 10, 40));
		multiForm.add(new wds_int(form1, false, "Max. Order Quantity", "maxOrderQty", lstrMaxQty, true, 5, 100));
		multiForm.add(lobjElement = new wds_float(form1, false, "Unit Cost", "unitCost", lstrUnitCost, true, 10, 12));
		lobjElement.setHelpText("$");	
		multiForm.add(new wds_text(form1, false, "Shipping Vendor", "shippingVendor", lstrShippingVend, false, 40, 100));   
		multiForm.add(new wds_date(form1, false, "Material Arrival Date", "materialArrivalDate", lstrArrDt, true));
		multiForm.add(new wds_checkbox(form1, false, "Will This Item be Reordered", "willReorder", lstrWillReorder, false));
		multiForm.add(new wds_int(form1, false, "Reorder Quantity", "reorderQtyReaches", lstrReorderQty, false, 10, 100));		
		multiForm.add(new wds_int(form1, false, "Lead Time", "leadTimes", lstrLeadTimes, false, 10, 100));	
		wds_sel_query leadDesc = new wds_sel_query(form1, false, " ", "leadDesc", lstrLeadDesc, false, l_leadtime_lov);
	   	leadDesc.setAppend();
	   	multiForm.add(leadDesc);	
		multiForm.add(new wds_checkbox(form1, false, "Over limit Notification", "overlimitnotification", lstrOverLimitNotification, false));
		multiForm.add(new wds_checkbox(form1, false, "Receiving Notification", "receivingnotification", lstrReceivingNotification, false));
		multiForm.add(new wds_checkbox(form1, false, "Low Water Notification", "lowwaternotification", lstrLowWaterNotification, false));
		multiForm.add(new wds_checkbox(form1, false, "Display on eStore", "displayestore", lstrDisplayEstore, false));
		multiForm.add(new wds_checkbox(form1, false, "eStore View Only", "esotrviewonly", lstrEstoreViewOnly, false));
		multiForm.add(new wds_checkbox(form1, false, "Backorders Allowed", "backorderallowed", lstrbackorder, false));
		multiForm.add(new wds_checkbox(form1, false, "Is Item Restricted?", "protected", lstrProtected, false));
		multiForm.add(new wds_checkbox(form1, false, "Upload Image?", "uploadImage", lstrUploadImg, false));
		multiForm.add(new wds_textarea(form1, false, "Comment", "comment", lstrComment, false, 1000, 5,90,"Soft")); 
		multiForm.add(new wds_text(form1, false, "Contact Email Address", "emailid", lstrEmail, true, 40, 4000)); 
		multiForm.add(new wds_hidden(form1, "EmailAddress", "")); 
	//	multiForm.add( (Object)l_e);
		

		if( curPage.parameterExists( "self"))
			multiForm.load_request( request);

		multiForm.render_all();

//=====================Added the Buttons ===================================		

	    mainForm.addButton( "reset" ,  "Reset",        "", "", "location.href = '?reset=Y';");
		mainForm.addButton( "exit",	  "Back",         "", "", "location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
		mainForm.addButton("Save", "Submit", "", "", "validateForm();");

//=====================End of Buttons Section ===============================		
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
	 //   wds_properties.GetProperties().process_exception_email(e, "action_custom_action_view");
	} 
	finally
	{
    	if( l_db != null)
        	l_db.close();
		if( l_sp3 != null)
        	l_sp3.closeStmt();
        if( l_sp2 != null)
        	l_sp2.closeStmt();
    	if( l_sp1 != null)
        	l_sp1.closeStmt();
	}
%>
