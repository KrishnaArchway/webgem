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
	String qtyonhand = "";
	String qtyavail = "";
	String lastdate = "";
	String cost = "";
	String price = "";
	String unitmeasure = "";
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
		html += "<input type=\"hidden\" id=\"_sentUrl\" value=\"action_custom_get_itemdetail_by_sku_request.jsp?" + request.getQueryString() + "\">";
		
		sp = new wds_oracle_sp(custPage.get_base_connection(),
								"FrmGMScrapRequest.mdescreen1", 4);
 
  		String sku = curPage.getParameterString("SKU");			
  		if(sku != null && sku.trim().length() > 0)
		{  							
			sp.setString(sku);  // 1       	      	
			sp.setOutInt();				// 2
			sp.setOutString();			// 3
	 		sp.setOutCursor();			// 4 	
	 		sp.execute();
		 		
			int errorCode = sp.getOutInt(2);
		 	if(errorCode != 0) 
                throw new Exception("Failed to get item");
	 		
	 		wds_query l_rs = sp.getQuery();
	 		for(int i=0; i<l_rs.num_rows(); i++)
	 		{
	 			if(l_rs.col(i, 1).getString() != null)
	 			{
		 			if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psStockDescr"))
				 		desc = l_rs.col(i, 1).getString();
				 	if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psQtyonHand"))
				 		qtyonhand = l_rs.col(i, 1).getString();
				 	if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psQtyAvailable"))
				 		qtyavail = l_rs.col(i, 1).getString();
				 	if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psLastUsageDate"))
				 		lastdate = l_rs.col(i, 1).getString();
				 	if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psCost"))
				 		cost = l_rs.col(i, 1).getString();
				 	if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psSellPrice"))
				 		price = l_rs.col(i, 1).getString();
				 	if(l_rs.col(i, 0).getString().trim().equalsIgnoreCase("psUofM"))
				 		unitmeasure = l_rs.col(i, 1).getString();
				}	
			}
		
			String descLimit = desc;
			int sizeLimit = 50;
			if(desc.length() > sizeLimit) 
				descLimit = desc.substring(0, sizeLimit) + "...";
			descLimit = descLimit.replaceAll("'","");
			if(lastdate != null && lastdate.trim().length() == 0)
				lastdate = "-";
			html += "<input type='hidden' id='_destVal0' value='" + descLimit + "'>";
			html += "<input type='hidden' id='_destVal1' value='" + qtyonhand + "'>";
			html += "<input type='hidden' id='_destVal2' value='" + qtyavail + "'>";
			html += "<input type='hidden' id='_destVal3' value='" + lastdate+ "'>";
			html += "<input type='hidden' id='_destVal4' value='" + cost + "'>";
			html += "<input type='hidden' id='_destVal5' value='" + price + "'>";
			html += "<input type='hidden' id='_destVal6' value='" + unitmeasure + "'>";
		} 
		else
		{
			html += "<input type='hidden' id='_destVal0' value=''>";
			html += "<input type='hidden' id='_destVal1' value=''>";
			html += "<input type='hidden' id='_destVal2' value=''>";
			html += "<input type='hidden' id='_destVal3' value=''>";
			html += "<input type='hidden' id='_destVal4' value=''>";
			html += "<input type='hidden' id='_destVal5' value=''>";
			html += "<input type='hidden' id='_destVal6' value=''>";
		}
		out.println(html);
	} 
	catch(Exception e) 
	{  
 		String html = "<ERROR>" + errorMsg + "</ERROR>";		
		html += "<ERRORFIELDNAME>" + request.getParameter("itemNumberFieldName") + "</ERRORFIELDNAME>";
		//html += "<DESTDIVID>" + request.getParameter("destDivID") + "</DESTDIVID>";
        
		
		out.println(html); 
		return;
	} 
	finally 
	{
	    if(sp != null) { sp.closeStmt(); sp = null; }
	    if(custPage == null) { custPage.close(); custPage = null; }
	}
	
%>
