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
	wds_oracle_sp sp2 = null;
	mde_custom_page custPage = null;
	
	
	
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");
		
		custPage						=	new mde_custom_page (curPage, output);

		String	strMsgType				=	"N";
		String	strMode					=	curPage.getParameterString("MODE");
		String	strClient				=	curPage.getParameterString("CLIENT");
		String	strDeviceType			=	curPage.getParameterString("DEVICE_TYPE");
		String	strDeviceDesc			=	curPage.getParameterString("DEVICE_DESCRIPTION");
		
		String	strChangedVal			=	curPage.getParameterString("CHANGED_VAL");
		int		intNoRows				=	Integer.parseInt(curPage.getParameterString("NO_ROWS"));
		
		/* output.println("strDeviceType : "+strDeviceType);
		output.println("strDeviceDesc : "+strDeviceDesc);
		output.println("CHANGED_VAL : "+strChangedVal);
		output.println(" NO_ROWS : "+intNoRows); */
		
		String  strChangedValues[]		=	strChangedVal.split("_");
		
		String	strURL					=	"";	
		String	errorMsg				=	"";
		
		Vector 	strGhostInvId			=	new Vector();
		Vector 	strOem					=	new Vector();
		Vector 	strDeviceSerialNumber	=	new Vector();
		Vector 	strDeviceAssetTag		=	new Vector();
		Vector 	strNumberOfUnits		=	new Vector();
		Vector 	strAllocationLocation	=	new Vector();
		Vector 	strExpirationDate		=	new Vector();
		Vector 	strTypeOfAsset			=	new Vector();
		Vector 	strIoNoOfShippingCharges=	new Vector();
		Vector 	strOwner				=	new Vector();
		Vector 	strProductArrivingFrom	=	new Vector();
		Vector	strTrackingNumber		=	new Vector();
		
		//for(int i=0;i<intNoRows;i++)
		for(int i=0;i<strChangedValues.length;i++)			
		{
		
			
			strGhostInvId.add(curPage.getParameterString("GOST_INV_ID_"+strChangedValues[i]));			
			strOem.add(curPage.getParameterString("OEM_"+strChangedValues[i]));
			strDeviceSerialNumber.add(curPage.getParameterString("DSNO_"+strChangedValues[i]));
			strDeviceAssetTag.add(curPage.getParameterString("DASTAG_"+strChangedValues[i]));
			strNumberOfUnits.add(curPage.getParameterString("NOUNITS_"+strChangedValues[i]));
			strAllocationLocation.add(curPage.getParameterString("ALOC_"+strChangedValues[i]));
			strExpirationDate.add(curPage.getParameterString("EXPDATE_"+strChangedValues[i]));
			strTypeOfAsset.add(curPage.getParameterString("TYPEOFASSET_"+strChangedValues[i]));
			strIoNoOfShippingCharges.add(curPage.getParameterString("NOSHIPCHARGES_"+strChangedValues[i]));
			strOwner.add(curPage.getParameterString("OWNER_"+strChangedValues[i]));
			strProductArrivingFrom.add(curPage.getParameterString("ARRIVINGFFROM_"+strChangedValues[i]));
			strTrackingNumber.add(curPage.getParameterString("TRACKING_"+strChangedValues[i]));
		}
		
		int interroCount = 0;
		for(int j=0;j<strGhostInvId.size();j++)
		{
			sp = new wds_oracle_sp(custPage.get_base_connection(), "MCSFT_GHOST_INVENTORY_PKG.MCSFT_GHOST_INV_MAINTENANCE",16,false);
			sp.setString((String)strGhostInvId.get(j));					//Ghost Inv Id	
			sp.setString(strClient);									//Clinet
			sp.setString(strDeviceDesc);								//Device Description
			sp.setString((String)strOem.get(j));						//OEM
			sp.setString(strDeviceType);								//Device Type
			sp.setString((String)strDeviceSerialNumber.get(j));			//Device Serial No
			sp.setString((String)strDeviceAssetTag.get(j));				//Device Asset Tag
			sp.setString((String)strNumberOfUnits.get(j));				//Number of Units 
			sp.setString((String)strAllocationLocation.get(j));			//Allocation Location
			sp.setString((String)strExpirationDate.get(j));				//Expiration Date
			sp.setString((String)strTypeOfAsset.get(j));				//Asset Type
			sp.setString((String)strIoNoOfShippingCharges.get(j));		//IO No of Shipping Charges
			sp.setString((String)strOwner.get(j));						//Owner
			sp.setString((String)strProductArrivingFrom.get(j));		//Arriving From 
			sp.setString((String)strTrackingNumber.get(j));				//Tracking Number 
			sp.setOutString();											//error msg
			sp.execute();		
			
			
			if(sp.getOutString(16) != null)
			{
				interroCount++;
			}
			
			sp.closeStmt();
		} 
		
		if(interroCount == 0)
		{
			errorMsg = "Succefully Inserted/Updated record(s).";
			strMsgType = "Y";
		}
		else
		{
			errorMsg = "Error while Inserting/Updating record(s).";
			strMsgType = "N";
		}
				
		strURL = "action_custom_mtc_ghost_inv_maintenance.jsp?msg="+strMsgType+"&errorMsg="+errorMsg+"&SEARCH_FLAG=Y&MODE="+strMode; //strURL+"?CLIENT_ID="+strClient+"&SSM_NOM_ID="+strSSM_NOM_ID+"&MODULEID="+strModuleId;
%>
		<jsp:forward page="<%=strURL%>"/>
<% 		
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
		output.println("<div class=\"screen-description\">Main SKU Attributes</div>");
 		output.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");
	    output.add_skin();
		
	} 
	catch(Exception e) 
	{ 
		output.println("<div class=\"screen-description\">Main SKU Attributes</div>");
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
 