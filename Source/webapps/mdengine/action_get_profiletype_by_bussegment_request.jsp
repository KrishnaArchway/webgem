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
	String index = "";
	String destDivID = "";
	String[] l_profileType = null;
	String[] l_profileTypeVals = null;
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		custPage              = new mde_custom_page (curPage, output);
		
		destDivID = curPage.getParameterString("destDivID");
		sp = new wds_oracle_sp(custPage.get_base_connection(),
								"FRMMFInvDistributeSpc.Profile_Type_Lov", 5);
 
  		sp.setString(curPage.session().getValue("CLIENT" ));	// 1	
   		index = curPage.getParameterString("index");
  		String bus_seg = curPage.getParameterString("bussegment");		
  		output.println("BUS SEGMENT VAL"+bus_seg);
		if(bus_seg.trim().length() > 0) 
		{
	        if( curPage.isDebug()) output.println( "<h3>Loading ProfileType data " + bus_seg + "</h3");
			sp.setString(bus_seg);  // 2       
	 		sp.setOutCursor();			// 3
			sp.setOutString();				// 4
			sp.setOutString();			// 5
	 	
			sp.execute();
	 		
			String errorCode = sp.getOutString(4);
			String errorMessage = sp.getOutString(5);
	 		if(errorCode != null && !errorCode.trim().equalsIgnoreCase("0")) {
				throw new Exception(errorMessage);
	 		} 	 	
 			
 			wds_query l_sp_query = sp.getQuery();
 		  	sp.closeStmt();
 		  	if( curPage.isDebug()) output.println( "Executed Procedure: " + sp.exec_str());
 		  	if(l_sp_query.num_rows() > 0)
 		  	{
	 		  	l_profileType = new String[l_sp_query.num_rows()];
	 		  	l_profileTypeVals = new String[l_sp_query.num_rows()];
	 		}
		    for( int i = 0; i < l_sp_query.num_rows(); i++)
	    	{
	        	l_profileType[i] = l_sp_query.col( i, 0).getString();
	        	l_profileTypeVals[i] = l_sp_query.col( i, 1).getString();
		    }
		}
	} catch(Exception e) {  
 		String html = "<ERROR>" + e.getMessage() + "</ERROR>";		
		html += "<ERRORFIELDNAME>" + request.getParameter("busSegmentFieldName") + "</ERRORFIELDNAME>";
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
	html += "<input type=\"hidden\" id=\"_sentUrl\" value=\"action_get_profiletype_by_bussegment_request.jsp?" + request.getQueryString() + "\">";

	html += "<table border='0' cellpadding='0' cellspacing='0' width='100%'><tr><td style='border:0px;height:14px;'>";
	
	if(l_profileType != null && l_profileType.length > 0 && l_profileTypeVals != null && l_profileTypeVals.length > 0)
	{
		html += "<select style='border:0px;' id=\"PROFILETYPE_"+index+"\" name=\"PROFILETYPE_"+index+"\">";
		for(int i=0; i<l_profileType.length; i++)
		 html += "<option value=\""+l_profileType[i]+"\">"+l_profileTypeVals[i]+"</option>";
		html += "</select>"; 

	}
	html += "</td></tr></table>";
	
	out.println(html); 
%>
