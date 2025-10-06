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
	
	String destDivID = "";
	String desc = "";
	String qty = "";
	String errorMsg = "Item number is not valid.";
	
	try {
		
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		
		destDivID = curPage.getParameterString("destDivID");
		
		sp = new wds_oracle_sp(custPage.get_base_connection(),
								"frmMFScrapRequest.ITEM_INFO_CSR", 5);
 
  		sp.setString(curPage.session().getValue("CLIENT" ));	// 1	
  		
  		String sku = curPage.getParameterString("SKU");							
		if(sku.trim().length() > 0) {
			sp.setString(sku);  // 2       
	      	
	 		sp.setOutCursor();			// 3
			sp.setOutInt();				// 4
			sp.setOutString();			// 5
	 	
	 		sp.execute();
	 		
			String errorCode = sp.getOutString(4);

	 		if(errorCode != null) {
				throw new Exception("Failed to get item");
	 		} 	 	
 			
 			wds_query l_rs = sp.getQuery();
 		  	
 		  	desc = l_rs.col(0, 0).getString();
 		  	qty = l_rs.col(0, 1).getString();
 		 	
 		  	String status = l_rs.col(0, 2).getString();
 
 		  	if(status.equals("Deleted")) {
 		  		errorMsg = "Item is deleted.";
 		  		throw new Exception("Item is deleted.");
 		  	} else if(status.equals("Inactive")) {
 		  		errorMsg = "Item is inactive.";
 		  		throw new Exception("Item is inactive.");
 		  	}
 		   
 		}
	} catch(Exception e) {  
 		String html = "<ERROR>" + errorMsg + "</ERROR>";		
		html += "<ERRORFIELDNAME>" + request.getParameter("itemNumberFieldName") + "</ERRORFIELDNAME>";
		html += "<DESTDIVID>" + request.getParameter("destDivID") + "</DESTDIVID>";
		
		out.println(html); 
		return;
	} finally {
	    if(sp != null) {
	        sp.closeStmt();
		}
	    if(custPage == null) {
	        custPage.close();
		}
	}
 
	String html = "";
	html += "<input type='hidden' id='_destDivID' value='" + destDivID + "'>";
	html += "<input type=\"hidden\" id=\"_sentUrl\" value=\"action_get_description_and_qty_by_sku_request.jsp?" + request.getQueryString() + "\">";

	html += "<table border='0' cellpadding='0' cellspacing='0' width='100%'><tr><td style='border:0px'>";
	
	String descLimit = desc;
	int sizeLimit = 35;

	if(desc.length() > sizeLimit) {
		descLimit = desc.substring(0, sizeLimit) + "...";
	}

	html += "<div style='height:14px;overflow:hidden;' title=\"" + desc.replaceAll("\"", "'") + "\">" + descLimit + "</div>";
	
	html += "</td><td width='40px' style='border:0px;width:40px'>";
	html += "<div style='height:14px;width:40px;overflow:hidden;' title='" + qty + "'>&nbsp;" + qty + "</div>";
	html += "</td></tr></table>";
	
	out.println(html); 
%>
