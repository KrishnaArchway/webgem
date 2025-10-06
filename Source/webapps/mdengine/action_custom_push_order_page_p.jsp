<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
String l_SrchSNAid  = "581";
int    l_num_rows   = 10;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, ( request.getParameter( wds_form.f_button_field).equals( "upload")
                                                  ? " multi_form=\"Y\" "
                                                  : ""
                                                  ));
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    

    //=========================================================================
	// Check to make sure that a valid SKU was defined.
    // DAE 8/25/05: This should be done on the client side.
    //=========================================================================
	//boolean l_found_sku = false;
	//int 	l_sku_name_index = 0;
    //
	//while( !l_found_sku	)
	//{
	//	String l_sku         = "V_SKU_"  + l_sku_name_index;
	//	String l_disposition = "V_DISP_" + l_sku_name_index++;
    //
	//	if( !l_page.parameterExists(l_sku)               ) break;
	//	if( !l_page.getParameter(l_sku).equals(wds_form.f_null_option) ) 
	//		if( !l_page.getParameter(l_disposition).equals(wds_form.f_null_option) ) l_found_sku = true;
    //}
    //
    //if( l_page.isDebug()) l_out.println( "<h2>" + l_found_sku + "</h2>");
	//if( !l_found_sku ) 
	//{
    //	l_page.process_error( l_out, 1, "At least one SKU and Disposition must be chosen");
	//}
    //=========================================================================
    	
    int    l_iIdxCode = 0;
    int    l_iIdxMsg  = 0;
    int    l_iSQLCode = 0;
    String l_SQLMsg   = "";
    
	if( l_page.getParameterString( wds_form.f_button_field ).equals( "unapprove") )
    {
    	l_sp2 = new wds_oracle_sp( l_cust_page.get_base_connection()
    	                         , "frmPushOrderPage.UNAPPROVE_PUSH_REQUEST"
    	                         , 4
    	                         );
    	l_sp2.setString( l_page.getParameterString( "IM_PUSH_REQUEST_ID")); // 01
    	l_sp2.setString( l_page.session().getValue( "USER_ID")			 ); // 02
    	    l_iIdxCode = l_sp2.setOutInt();                                 // 03
    	    l_iIdxMsg  = l_sp2.setOutString();                              // 04
    	
    	if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    	l_sp2.execute();
    	
    	       l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    	       l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);
		
    	if( l_page.isDebug())
		{
    	    l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
		    l_out.println( "<h2>Button Pressed Returns: (" + l_page.getParameterString( wds_form.f_button_field) + ")</h2>");
		}
		
    	l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    }
    else
    {
    	// Now, take the form input from the previous page
    	l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
    	                          , "frmPushOrderPage.wg_save"
    	                          , 37
    	                          );
		
    	l_sp2.setString(     l_page.getParameterString( "IM_PUSH_REQUEST_ID"));                         // 01
    	l_sp2.setString(     l_page.getParameterString( "PUSH_DESCRIPTION"));                           // 02
    	l_sp2.setString(     l_page.getParameterString( "CONTACT_NAME"));                               // 03
    	l_sp2.setString(     l_page.getParameterString( "CONTACT_EMAIL"));                              // 04
    	l_sp2.setString(     l_page.getParameterString( "CONTACT_PHONE"));                              // 05
    	l_sp2.setString(     l_page.getParameterString( "OWNER"));                                      // 06
    	l_sp2.setStringDrop( l_page.getParameterString( "OWNER_STAKEHOLDER"),  wds_form.f_null_option); // 07
    	l_sp2.setStringDrop( l_page.getParameterString( "OWNER_BUSINESSUNIT"), wds_form.f_null_option); // 08
    	l_sp2.setString(     l_page.getParameterString( "COST_CENTER"));                                // 09
    	l_sp2.setString(     l_page.getParameterString( "JOB_DESCRIPTION"));                            // 10
    	l_sp2.setStringDrop( l_page.getParameterString( "JOB_NUMBER"),  wds_form.f_null_option);        // 11
    	l_sp2.setStringDrop( l_page.getParameterString( "INVOICESHIPTO"), wds_form.f_null_option);      // 12
    	l_sp2.setStringDrop( l_page.getParameterString( "CONSOLIDATE"), wds_form.f_null_option);        // 13
    	l_sp2.setString(     l_page.getParameterString( "EARLIEST_ARRIVE_DATE"));                       // 14
    	l_sp2.setString(     l_page.getParameterString( "LATEST_ARRIV_DATE"));                          // 15
    	l_sp2.setStringDrop( l_page.getParameterString( "WEEK_YEAR"),   wds_form.f_null_option);        // 16
    	l_sp2.setStringDrop( l_page.getParameterString( "WEEK_NUMBER"), wds_form.f_null_option);        // 17
    	l_sp2.setString(     l_page.getParameterString( "COMMENTS"));                                   // 18
		
    	l_sp2.setArray(      l_page.getParameterArray(  "V_SKU_", wds_form.f_null_option));             // 19
    	l_sp2.setArray(      l_page.getParameterArray(  "V_DISP_", wds_form.f_null_option));            // 20
    	l_sp2.setArray(      l_page.getParameterArray(  "V_STFN_", wds_form.f_null_option));            // 21
    	l_sp2.setArray(      l_page.getParameterArray(  "V_STLN_", wds_form.f_null_option));            // 22
    	l_sp2.setArray(      l_page.getParameterArray(  "V_STCO_", wds_form.f_null_option));            // 23
    	l_sp2.setArray(      l_page.getParameterArray(  "V_ADDR_", wds_form.f_null_option));            // 24
    	l_sp2.setArray(      l_page.getParameterArray(  "V_ADDR2_", wds_form.f_null_option));           // 25
    	l_sp2.setArray(      l_page.getParameterArray(  "V_CITY_", wds_form.f_null_option));            // 26
    	l_sp2.setArray(      l_page.getParameterArray(  "V_STATE_", wds_form.f_null_option));           // 27
    	l_sp2.setArray(      l_page.getParameterArray(  "V_ZIP_", wds_form.f_null_option));             // 28
    	l_sp2.setArray(      l_page.getParameterArray(  "V_COUNTRY_", wds_form.f_null_option));         // 29
    	l_sp2.setArray(      l_page.getParameterArray(  "V_PHONE_", wds_form.f_null_option));           // 30
    	l_sp2.setArray(      l_page.getParameterArray(  "V_ID_", wds_form.f_null_option));              // 31
		
    	l_sp2.setString(     l_page.getParameterString( wds_form.f_button_field));                      // 32
    	l_sp2.setString(     l_page.getParameterString( "MODE"));                                       // 33
		
    	l_sp2.setString(     l_page.parameterExists( "force") ? "Y" : "N");                             // 34
    	    l_iIdxCode = l_sp2.setOutInt();                                                             // 35
    	    l_iIdxMsg  = l_sp2.setOutString();                                                          // 36
    	int l_iDupFlag = l_sp2.setOutString();                                                          // 37
    	
    	if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    	l_sp2.execute();
    	
    	       l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    	       l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);
        String l_DupFlag  = l_sp2.getOutString( l_iDupFlag);
		
    	if( l_page.isDebug())
		{
    	    l_out.println( "<h2>SQL Returns: (" + l_DupFlag + ":" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
		    l_out.println( "<h2>Button Pressed Returns: (" + l_page.getParameterString( wds_form.f_button_field) + ")</h2>");
		}
		
        if( l_iSQLCode == 0)
        {
            if( l_page.isDebug()) l_out.println( "<h4>l_DupFlag: " + l_DupFlag + "</h4>");
            if( l_DupFlag.equals( "Y"))
            {
                l_out.println( "<h4>You have already created a push called " + l_page.getParameterString( "PUSH_DESCRIPTION") + " today.</h4>");
                l_out.println( "<p class=\"error-instructions\">Press <b>Continue</b> to create a new Push with this "
                             + "duplicate name, or <b>Back</b> to return to the previous page."
                             + " To re-edit this Push Order, please choose \"Push Order Review\" from the main menu.</p>");
                l_out.println( "<form name=\"dup_error\" action=\"action_custom_push_order_page_p.jsp\" method=\"POST\">");
                l_out.println( "<input type=\"submit\" class=\"form-button\" name=\"ok\" value=\"Continue\" onClick=\"dalert( 'Clicked OK'); return true;\"/>");
                l_out.println( "&nbsp;&nbsp;");
                l_out.println( "<input type=\"button\" class=\"form-button\" name=\"Go Back\" value=\"Back\" onClick=\"dalert( 'Clicked Back'); this.form.action = 'action_custom_push_order_page.jsp?self=Y'; this.form.submit();\"/>");
                Enumeration l_enum = l_page.getParameterEnum();
                while( l_enum.hasMoreElements())
                {
                    String l_arg_name  = (String)l_enum.nextElement();
                    String l_arg_value = l_page.getParameterString( l_arg_name);
                    l_out.println( "<input type=\"hidden\" name=\"" + l_arg_name + "\" value=\"" + l_arg_value + "\"/>");
                }
                l_out.println( "<input type=\"hidden\" name=\"force\" value=\"Y\"/>");
                l_out.println( "</form>");
            }
            else
            {
                //=============================================================
                // Forward to the correct page based on the button press
                //=============================================================
                if( l_page.isDebug()) l_out.println( "<h4>CP_p 1</h4>");    
            	String l_next_page = "";    

                if( l_page.isDebug()) l_out.println( "<h4>CP_p 2</h4>");    
				
				wds_hash l_values = new wds_hash ();
				
				// If there was an add we need to get the ID from wg_save which was passed back through l_SQLMsg

				String l_id = ( l_SQLMsg == null || l_SQLMsg.equals("0") ) ? l_page.getParameterString( "IM_PUSH_REQUEST_ID" )
				                                                           : l_SQLMsg;

                if( l_page.isDebug()) l_out.println( "<h4>IM_PUSH_REQUEST_ID = " + l_id + "</h4>");    
				l_values.add( "IM_PUSH_REQUEST_ID", l_id );

				if( l_page.getParameterString( wds_form.f_button_field).equals("ship_to_page")) 
					l_next_page = "action_custom_push_order_ship_page.jsp?I=" + l_values.encrypt();
				else if( l_page.getParameterString( wds_form.f_button_field).equals("unapprove")) 
					l_next_page = "action_custom_push_order_page.jsp?I=" + l_values.encrypt();
				else if( l_page.getParameterString( wds_form.f_button_field).equals( "upload_file"))
				{
					// To be written
                    wds_form l_form = new wds_form (l_out, "main", "action_custom_push_order_page_upl_p.jsp");
                    
                    l_form.add( new wds_file(   l_form, false, "File", "upload_file", "", true, 60));
                    
                    l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
                    l_form.form_header();
                    l_form.render_table();
                    l_out.println( "<input type=\"hidden\" name=\"IM_PUSH_REQUEST_ID\" value=\"" + l_id + "\"/>");
                    l_form.form_footer();
                    l_form.client_js();
                    l_form.post_form();
				}
				else if(    (l_page.getParameterString( wds_form.f_button_field).equals( "back"))
                         || (l_page.getParameterString( wds_form.f_button_field).equals( "approve"))
				         || (l_page.getParameterString( wds_form.f_button_field).equals( "cancel")))
					l_next_page = "action_menu_request.jsp?x=x&PRES_ID=0";
				else
                    throw new wds_form_exception ("**UNEXPECTED: action_custom_push_order_page_p.jsp: Unrecognized button name: " + l_page.getParameterString( wds_form.f_button_field));

				if( l_next_page.length() > 0)
                    wds_html_page.forwardURL( session, request, response, out, l_next_page);
            }
        }
        else
    	    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    }

    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_cust_page != null)
        l_cust_page.close();
}
%>
