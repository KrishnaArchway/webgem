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
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);
    
    wds_dateobj l_now = new wds_dateobj ();
    
    //wds_html_page.printParameters( session, request, l_out);
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    
    if(    (l_page.parameterExists( wds_form.f_button_field)) //cancel was selected
        && (!l_page.parameterExists("SELF")))
    {        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
        wds_form l_form = new wds_form (l_out, "main", "action_custom_asn_main_page_p.jsp");
        l_form.create_from_request( request);
        l_form.add( new wds_hidden( l_form, "self", "Y"));
    	l_form.addButton( "cancel", "Yes", "", "", "document.pst"+ l_form.form_name() +".encoding='multipart/form-data'; if( setButtonPresses( 'pst"+ l_form.form_name() +"', 'BTN_PRESSED', 'cancel')) process"+ l_form.form_name() +"( this);");
    	l_form.addButton( "cancel", "No",  "", "", "history.go( -1);");
        l_form.m_table_class = "form-table-hide";
        l_out.println( "<p class=\"message-verifify\">If this is a new ASN (has not been approved by ACS) the entire ASN will be deleted.</p>");
        l_out.println( "<p class=\"message-verifify\">If this ASN is a change to an existing SKU, only the changes will be deleted.</p><br/>");
        l_out.println( "<p class=\"message-verifify\">Are you sure you wish to cancel this ASN?</p>");
        l_form.render_all();      
    }        
    else
    {                                    
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
        // Now, take the form input from the previous page
        // ARCHGM 862
        l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                                  , "frmASNMainPage.wg_save"
                                  , 43
                                  );
                                  
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
        
        //=========================================================================
        // Since this is a multiform, we will get our form objects so that they are
        // available for the objects.
        //=========================================================================
        try{
			
        Hashtable l_table = l_page.saveFiles( request
                                        , l_page.properties().upload_dir()
                                        , "JPG"
                                        );
		}   
		catch( wds_form_exception e)
		{
			String l_buttonText = "Back";
			String l_buttonJS = "javascript:history.go( -1)";
			
		    l_out.println( "<h2>System Error</h2>");
		    l_out.println( "<div class=\"known-exception-text\">"
		                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
		                 + "</div><br>");
			l_out.println( "<input class=\"form-button\" type=\"button\" value=\"" + l_buttonText + "\" onClick=\"" + l_buttonJS + "\"/>&nbsp;&nbsp;");		                 
			
		    if( wds_properties.GetProperties().show_unknown_exceptions())
		    {
		        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
		        l_out.println( "<pre>");
		        l_out.dumpStackTrace( e);
		        l_out.println( "</pre>");
		    }
		    l_out.add_skin();
		    //wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
		}
		if( l_page.isDebug()) l_out.println( "<h4>GM Store flag "  + (l_page.getParameterExists( "GM_STORE_FLAG") ? "Y" : "N") + "</h4>");
		if( l_page.isDebug()) l_out.println( "<h4>ACD Store Flag " + (l_page.getParameterExists( "ACD_ESTORE_SKU") ? "Y" : "N") + "</h4>");		
        if( l_page.isDebug()) l_out.println( "<h4>Push Only flag " + (l_page.getParameterExists( "PUSH_ONLY_FLAG") ? "Y" : "N") + "</h4>");
        String l_mode = l_page.getParameterString( "MODE");
        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
        l_sp2.setString(     l_page.getParameterString( "STOCK_NUMBER"));           // 01
        l_sp2.setStringDrop( l_page.getParameterString( "STATUS"),        wds_form.f_null_option);   // 02
        l_sp2.setString(     l_page.getParameterString( "ASN_NOMENCLATURE_ID"));    // 03
        l_sp2.setString(     l_page.getParameterString( "DESCRIPTION"));            // 04
        l_sp2.setStringDrop( l_page.getParameterString( "UNIT_OF_MEASURE"), wds_form.f_null_option); // 05
        l_sp2.setString(     l_page.getParameterString( "UOFM_QUANTITY"));          // 06
        l_sp2.setString(     l_page.getParameterString( "UOFM_DESCRIPTION"));       // 07
        l_sp2.setString(     l_page.getParameterString( "LOW_WATER"));              // 08
        l_sp2.setString(     l_page.getParameterString( "LEAD_TIME"));              // 09
        l_sp2.setString(     l_page.getParameterString( "IDEAL_MAX_QUANTITY"));     // 10
        l_sp2.setString(     l_page.getParameterString( "REVIEW_FOR_SCRAP_DATE"));  // 11
        l_sp2.setStringDrop( l_page.getParameterString( "SKU_TYPE"),      wds_form.f_null_option);  // 12
        l_sp2.setStringDrop( l_page.getParameterString( "IPC_ITEM_TYPE"), wds_form.f_null_option);  // 13
        l_sp2.setStringDrop( l_page.getParameterString( "STAKEHOLDER"),   wds_form.f_null_option);  // 14
        l_sp2.setStringDrop( l_page.getParameterString( "BUSINESS_UNIT"), wds_form.f_null_option);  // 15
        l_sp2.setString(     l_page.getParameterString( "OWNER"));                                  // 16
        l_sp2.setString(     (l_page.getParameterExists( "REGULAR_FREQUENCY") ? "Y" : "N"));                      // 17
        l_sp2.setString(     (l_page.getParameterExists( "SUBSCRIPTION_ITEM") ? "Y" : "N"));                      // 18
        l_sp2.setString(     l_page.getParameterString( "COMMENTS"));                               // 19

        l_sp2.setString(     (l_page.getParameterExists( "GM_STORE_FLAG") ? "Y" : "N"));                          // 20
		l_sp2.setString(     (l_page.getParameterExists( "ACD_ESTORE_SKU") ? "Y" : "N"));                    // 21
        // ARCHGM 862
        //l_sp2.setString(     (l_page.getParameterExists( "CONSUMER_STORE_FLAG") ? "Y" : "N"));                    // 21
        l_sp2.setString(     (l_page.getParameterExists( "PUSH_ONLY_FLAG") ? "Y" : "N"));                         // 22
        l_sp2.setString(     (l_page.getParameterExists( "PRINTED_POD_FLAG") ? "Y" : "N"));                       // 23
        l_sp2.setString(     (l_page.getParameterExists( "EFULFILLMENT_FLAG") ? "Y" : "N"));                      // 24
        l_sp2.setString(     (l_page.getParameterExists( "DROPSHIP_FLAG") ? "Y" : "N"));                          // 25
        l_sp2.setString(     (l_page.getParameterExists( "KIT_FLAG") ? "Y" : "N"));                               // 26
            
        l_sp2.setString(     l_page.getParameterString( "LENGTH"));                                 // 27
        l_sp2.setString(     l_page.getParameterString( "WIDTH"));                                  // 28
        l_sp2.setString(     l_page.getParameterString( "HEIGHT"));                                 // 29
        l_sp2.setString(     l_page.getParameterString( "WEIGHT"));                                 // 30
        l_sp2.setString(     (l_page.getParameterExists( "DISPLAY_ON_WEB") ? "Y" : "N"));                         // 31
        l_sp2.setStringDrop( l_page.getParameterString( "NOMN_STATUS"), wds_form.f_null_option);    // 32
        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");
        l_sp2.setString( l_page.getParameterButton( wds_form.f_button_field));      // 33
        l_sp2.setString( l_page.getParameterString( "MODE"));                       // 34

        //l_sp2.setStringDrop( l_page.getParameterString( "I_IMAGE_REQUIRED"),   wds_form.f_null_option); //35
        l_sp2.setString(     l_page.getParameterString( "IMAGE_FILE_NAME"));       // 36
        
        l_sp2.setString(     (l_page.getParameterString("THUMBNAIL_REMOVE_FLAG")));  //37
		l_sp2.setString(     (l_page.getParameterString("BACKORDER_ALLOWED")));  //38
		l_sp2.setString(     (l_page.getParameterExists( "AUTOSHIP_FLAG") ? "Y" : "N"));  //39
		l_sp2.setString(     (l_page.getParameterExists( "PERSONALIZED_FLAG") ? "Y" : "N"));  //40
//Added by Shrinivas for job# 45239
		 l_sp2.setString(     l_page.getParameterString( "APPROVAL_KEEP_UNTIL"));  // 41
//Ended by Shrinivas for job# 45239		

        int l_iIdxCode = l_sp2.setOutInt();     // 42
        int l_iIdxMsg  = l_sp2.setOutString();  // 43       
        int l_iIdxImage = l_sp2.setOutString();  // 44

        if( l_page.isDebug()) l_sp2.dump( l_out);
        l_sp2.execute();
        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5.5: " + l_page.getParameterString("THUMBNAIL_REMOVE_FLAG") + "</h4>");
        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");
        int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 39
        String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 40
        String l_image_id = l_sp2.getOutString( l_iIdxImage);//41
        
        if( l_page.isDebug())
            l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");
        
        if( l_page.isDebug())
            l_out.println( "<h2>Image ID: (" + l_image_id + ")</h2>");
        
        if( l_page.isDebug())
            l_out.println( "<h2>button: (" + l_page.getParameterString( wds_form.f_button_field) + ")</h2>");
                
        l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
        
        //=========================================================================
        // Forward the page
        //=========================================================================
        if( l_iSQLCode == 0)
        {
            //=========================================================================
            // Move the files
            //=========================================================================
            if( l_page.getParameterString( wds_form.f_button_field).equals( "approve")){
				if( l_page.isDebug())
            		l_out.println( "<h2>approve block:</h2>");            
            
            	l_page.moveFilesAndRename( l_cust_page.db(), l_image_id, "edit", l_out);
            }
            else {
            	l_page.moveFilesAndRename( l_cust_page.db(), l_image_id, l_mode, l_out);
            }	
            
            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 8: " + l_now.elapsed() + "</h4>");
            Vector l_vecPages = new Vector ();
            //=====================================================================
            // Build a list of valid pages based on the flags chosen in the main
            // page.  Then, all of the other pages in the wizard can refer to this
            // list to decide how to proceed forward or backwards.
            //
            // With this strategy, we can easily implement a previous button
            // without conditional logic on the pages.
            //=====================================================================
            l_vecPages.add( "action_custom_asn_main_page.jsp");
            if((l_page.getParameterExists( "GM_STORE_FLAG"))
              || (l_page.getParameterExists( "ACD_ESTORE_SKU"))
            //|| (l_page.getParameterExists( "CONSUMER_STORE_FLAG"))	// vw ARCHGM 862
               ) {
                l_vecPages.add( "action_custom_asn_estore_page.jsp");
            }

            if( l_page.getParameterExists( "AUTOSHIP_FLAG"))
                l_vecPages.add( "action_custom_asn_new_dealer_page.jsp");
            if( l_page.getParameterExists( "PERSONALIZED_FLAG"))
                l_vecPages.add( "action_custom_asn_personalization_page.jsp");
            if( l_page.getParameterExists( "KIT_FLAG"))
                l_vecPages.add( "action_custom_asn_kit_page.jsp");
            l_vecPages.add( "action_custom_asn_pricing_page.jsp");
            if( l_page.getParameterExists( "PRINTED_POD_FLAG"))
                l_vecPages.add( "action_custom_asn_pod_page.jsp");
            if( l_page.getParameterExists( "EFULFILLMENT_FLAG"))
                l_vecPages.add( "action_custom_asn_efulfillment_page.jsp");
            l_vecPages.add( "action_custom_asn_email_page.jsp");
            if( !l_page.getParameterString( "MODE").equals( "edit"))
            {
                if(!(  (l_page.getParameterExists( "PRINTED_POD_FLAG"))
                    || (l_page.getParameterExists( "EFULFILLMENT_FLAG"))
                    || (l_page.getParameterExists( "KIT_FLAG")))) // none of the boxes were checked
                    l_vecPages.add( "action_custom_asn_supplier_page.jsp");
                /* Commented as per the PDS 46635 */
               /* if((l_page.getParameterExists( "SUBSCRIPTION_ITEM"))&& (!l_page.getParameterExists( "DROPSHIP_FLAG"))) 
                    l_vecPages.add( "action_custom_asn_subscription_page.jsp");
               */
            }        
            
            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 9: " + l_now.elapsed() + "</h4>");
            //=====================================================================
            // These are the values that we are advancing forward.
            //=====================================================================
            wds_hash l_values = new wds_hash ();
            l_values.add( "MODE", l_page.getParameterString( "MODE").equals( "new")
                                ? "continue"
                                : l_page.getParameterString( "MODE"));
            l_values.add( "STOCK_NUMBER", l_page.getParameterString( "STOCK_NUMBER"));
        
            //=====================================================================
            // Get the next page
            //=====================================================================
            String l_next_page = l_page.nextPage( l_vecPages, "action_custom_asn_main_page.jsp");

            //=====================================================================
            // Set an environment variable so we know the order of the pages.
            //=====================================================================
            String l_pageList = wds_utils.join( l_vecPages, "|");
            if( l_page.isDebug()) l_out.println( "<p>l_pageList: " + l_pageList + "</p>");
            session.setAttribute( "asn_wiz", l_pageList);

            //=====================================================================
            // We need to account for escapes back to the search screen
            //=====================================================================
            if( l_page.getParameterString( wds_form.f_button_field).equals( "save_exit"))
                //l_next_page = "action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + l_page.getParameterString( "STOCK_NUMBER");
                l_next_page = "action_custom_asn_sku_search.jsp?I=" + l_values.encrypt();
            else if(    (l_page.getParameterString( wds_form.f_button_field).equals( "hold"))
                     || (l_page.getParameterString( wds_form.f_button_field).equals( "send"))
                     || (l_page.getParameterString( wds_form.f_button_field).equals( "approve"))
                   )
                l_next_page = "action_custom_asn_sku_search.jsp?x=x";
            else if(    (l_page.getParameterString( wds_form.f_button_field).equals( "cancel"))
                   )  
                //l_next_page = "action_custom_asn_main_page.jsp?I=" + l_values.encrypt();
                l_next_page = "action_custom_asn_sku_search.jsp?x=x";

            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10: " + l_now.elapsed() + "</h4>");
            //=====================================================================
            // Append parameters and forward URL
            //=====================================================================
            l_next_page += "&I=" + l_values.encrypt();
            if( l_page.isDebug()) l_out.println( "next page: " + l_next_page);

            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11: " + l_now.elapsed() + "</h4>");
           
			if( l_page.getParameterString( wds_form.f_button_field).equals( "approve"))
            {
                l_out.println( "<div class=\"action-add-response-success-text\">" 
                           //+ "Advanced Shipping Notice (ASN) was posted successfully for Item "
                             + l_SQLMsg // l_page.getParameterString( "STOCK_NUMBER")
                             + "</div>");
                l_out.println( "<form name=\"dummy\">");
                l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Continue\" onClick=\"location.href = '" + l_next_page + "';\"/>&nbsp;&nbsp;");
                l_out.println( "</form>");
            }
            else
                wds_html_page.forwardURL( session, request, response, out, l_next_page);

            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 12: " + l_now.elapsed() + "</h4>");
        }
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
