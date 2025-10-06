<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>


<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	wds_oracle_sp sp = null;
	mde_custom_page custPage = null;
	
	String desc = "";
	String descLimit ="";
	String itdesc = "";
 	String unit_cost = "";
 	String Unit_Of_Measure = "";
 	String Uofm_Quantity = "";
	String errorMsg = "Item number is not valid.";

	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		
		int destArrLen = Integer.valueOf(curPage.getParameterString("destArrLen")).intValue();
		
		String lstrDivId[] = new String[destArrLen];
		for(int i=0; i<destArrLen; i++)
			lstrDivId[i] = curPage.getParameterString("destArr"+i);
		
		String html = "";
		html += "<input type='hidden' id='_destArrLen' value='"+destArrLen+"'>";
		for(int j=0; j<destArrLen; j++)
		{
			html += "<input type='hidden' id='_destArr"+j+"' value='" + lstrDivId[j] + "'>";
		}	
		html += "<input type=\"hidden\" id=\"_sentUrl\" value=\"action_custom_item_replenishment_by_sku_request.jsp?" + request.getQueryString() + "\">";
		

		sp = new wds_oracle_sp(custPage.get_base_connection(),
								"frmMFInvReplenish.GetSKUInfo", 8);
 
  		sp.setString(curPage.session().getValue("CLIENT" ));	// 1	
  		
  		String sku = curPage.getParameterString("SKU");	
		if(sku != null && sku.trim().length() > 0)
		{ 
			sp.setString(sku);  // 2   	      	
	 		sp.setOutString();			// 3	-	Description
	 		sp.setOutString();			// 4	-	unit_cost
	 		sp.setOutString();			// 5	-	Unit_Of_Measure
	 		sp.setOutString();			// 6	-	Uofm_Quantity
			sp.setOutInt();				// 7	-	ovn_sqlcode
			sp.setOutString();			// 8	-	ovc_sqlmesg
	 	
	 		sp.execute();
	 		
			int errorCode = sp.getOutInt(7);


		/* 	if(errorCode != 0) 
				throw new Exception("Failed to get item");
		*/
			if(errorCode != 0) 
			{
				html += "<input type='hidden' id='_destVal0' value=''>";
				html += "<input type='hidden' id='_destVal1' value=''>";
				html += "<input type='hidden' id='_destVal2' value=''>";
				html += "<input type='hidden' id='_destVal3' value=''>";			
			}
			else
			{
				itdesc = sp.getOutString(3);
				unit_cost = sp.getOutString(4);
				Unit_Of_Measure = sp.getOutString(5);
				Uofm_Quantity = sp.getOutString(6);
				
				descLimit = itdesc;
				int sizeLimit = 50;
				if(itdesc.length() > sizeLimit) 
					descLimit = itdesc.substring(0, sizeLimit) + "...";
				descLimit = descLimit.replaceAll("'","");
				
				html += "<input type='hidden' id='_destVal0' value='"+descLimit+"'>";
				html += "<input type='hidden' id='_destVal1' value='"+Unit_Of_Measure+"'>";
				html += "<input type='hidden' id='_destVal2' value='"+Uofm_Quantity+"'>";
				html += "<input type='hidden' id='_destVal3' value='"+unit_cost+"'>";
			
			}
		}
		else
		{
			html += "<input type='hidden' id='_destVal0' value=''>";
			html += "<input type='hidden' id='_destVal1' value=''>";
			html += "<input type='hidden' id='_destVal2' value=''>";
			html += "<input type='hidden' id='_destVal3' value=''>";
			
		}
		
		out.println(html);
	} 
	catch(Exception e) 
	{  
 		String html = "<ERROR>" + errorMsg + "</ERROR>";		
		html += "<ERRORFIELDNAME>" + request.getParameter("itemNumberFieldName") + "</ERRORFIELDNAME>";
		out.println(html); 
		return;
	} 
	finally 
	{
	    if(sp != null) { sp.closeStmt(); sp = null; }
	    if(custPage == null) { custPage.close(); custPage = null; }
	}
	


%>
