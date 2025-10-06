<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.* 
,java.util.*
,java.io.*" %>






<script >

	<!--
		function onKeyUp_f1_COST_CENTER( p_elem)
		{
			alert( 'onKeyUp_f1_COST_CENTER');
		}

		function moremainChecks( p_form, p_force)
		{
			dalert( 'action_custom_push_order_page::makemainChecks');
			if( p_force != null)
			{
				dalert( 'action_custom_push_order_page::makemainChecks forcing');
				return '';
			}    
			p_form = document.pstmain;
			
			p_form1 = document.f1;
			// p_form.COST_CENTER.value = p_form1.COST_CENTER0.value
			//                           + p_form1.COST_CENTER1.value
			//                           + p_form1.COST_CENTER2.value
			//                           + p_form1.COST_CENTER3.value
			//                           + p_form1.COST_CENTER4.value
			//                           + p_form1.COST_CENTER5.value
			//                           + p_form1.COST_CENTER6.value;
			
			var l_err = '';    
			var l_iErrNum = 1;
			if( p_form.CONSOLIDATE.value == 'Y')
			{
				dalert( 'action_custom_push_order_page::makemainChecks: consolidate = yes');
				if(    (p_form.WEEK_YEAR.value            == '<%= wds_form.f_null_option %>')
					|| (p_form.WEEK_NUMBER.value          == '<%= wds_form.f_null_option %>')
					|| (p_form.EARLIEST_ARRIVE_DATE.value != '')
					|| (p_form.LATEST_ARRIV_DATE.value    != '')
				  )
				{
						if( l_iErrNum != 1)
							l_err += '\r\n';
						l_err += (l_iErrNum++) + ') If "Ship in a Consolidated Box" is yes\r\n'
							   + 'then you must enter a value for:\r\n\r\n'
							   + '"Which One Box Year" and '
							   + '"One Box Week"\r\n'
							   + '    and you cannot have any values for\r\n'
							   + '"Requested Earliest Arrival Date" and '
							   + '"Requested Latest Arrival Date"'
							   ;
				}
			}
			else if( p_form.CONSOLIDATE.value == 'N')
			{
				dalert( 'action_custom_push_order_page::makemainChecks: consolidate = no');
				if(    (p_form.WEEK_YEAR.value != '<%= wds_form.f_null_option %>')
					|| (p_form.WEEK_NUMBER.value != '<%= wds_form.f_null_option %>')
				  )
				{
						if( l_iErrNum != 1)
							l_err += '\r\n';
						l_err += (l_iErrNum++) + ') If "Ship in a Consolidated Box" is no,\r\n'
							   + 'then you cannot enter a value for:\r\n\r\n'
							   + '"Which One Box Year" or '
							   + '"One Box Week"'
							   ;
				}
			}
			else
				dalert( 'p_form.CONSOLIDATE.value: ' + p_form.CONSOLIDATE.value);
			
			var i         = 0;
			var l_c0      = 'V_SKU_';
			var l_c1      = 'V_DISP_';
			var l_c2      = 'V_STFN_';
			var l_c3      = 'V_STLN_';
			var l_c4      = 'V_STCO_';
			var l_c5      = 'V_ADDR_';
			var l_c6      = 'V_ADDR2_';
			var l_c7      = 'V_CITY_';
			var l_c8      = 'V_STATE_';
			var l_c9      = 'V_ZIP_';
			var l_c10     = 'V_COUNTRY_';
			var l_err     = '';
			var l_iErrNum = 1;
			var l_iEntriesMade = 0;
			dalert( 'action_custom_push_order_page:moreMainChecks: cp2');
			dalert( 'action_custom_push_order_page:moreMainChecks: cp3: ' + p_form.length);
			for( i = 0; i < p_form.length; ++i)
			{
				//dalert( 'moreMainChecks iter: ' + i);
				var l_elem = p_form.elements[ i];
				//dalert( 'moreMainChecks l_elem.name: ' + l_elem.name);

				if(    (l_elem.name.length > l_c1.length)
					&& (l_elem.name.substring( 0, l_c1.length) == l_c1)
				  )
				{
					var l_strNum = l_elem.name.substring( l_c1.length, l_elem.name.length);
					dalert( 'moreMainChecks check 1: ' + l_strNum);
					var l_this_c0  = l_c0  + l_strNum;
					var l_this_c1  = l_c1  + l_strNum;
					var l_this_c2  = l_c2  + l_strNum;
					var l_this_c3  = l_c3  + l_strNum;
					var l_this_c4  = l_c4  + l_strNum;
					var l_this_c5  = l_c5  + l_strNum;
					var l_this_c6  = l_c6  + l_strNum;
					var l_this_c7  = l_c7  + l_strNum;
					var l_this_c8  = l_c8  + l_strNum;
					var l_this_c9  = l_c9  + l_strNum;
					var l_this_c10 = l_c10 + l_strNum;
					
					if(    (p_form[ l_this_c0].value != '')
						&& (p_form[ l_this_c1].value != '<%= wds_form.f_null_option %>'))
						l_iEntriesMade++;
				
					dalert( 'select type: ' + p_form[ l_this_c10].type);
					dalert( 'values: |' + p_form[ l_this_c1].value      
								  + '|' + p_form[ l_this_c2].value      
								  + '|' + p_form[ l_this_c3].value      
								  + '|' + p_form[ l_this_c4].value      
								  + '|' + p_form[ l_this_c5].value      
								  + '|' + p_form[ l_this_c6].value      
								  + '|' + p_form[ l_this_c7].value      
								  + '|' + p_form[ l_this_c8].value      
								  + '|' + p_form[ l_this_c9].value      
								  + '|' + p_form[ l_this_c10].value);   

					if(    (    (p_form[ l_this_c0].value == '')
							 && (p_form[ l_this_c1].value != '<%= wds_form.f_null_option %>'))
						|| (    (p_form[ l_this_c0].value != '')
							 && (p_form[ l_this_c1].value == '<%= wds_form.f_null_option %>')))
					{
						if( l_iErrNum != 1)
							l_err += '\r\n';
						l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', both "Item" and "Action"\r\n'
							   + 'values need to be filled in,\r\n'
							   + 'or left blank.  Currently, only one of them is blank'
							   ;
						dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
					}
					else if(    (p_form[ l_this_c1].value == 'R')            // Disposition
							 && (    (p_form[ l_this_c2].value == '')        // First Name
								  || (p_form[ l_this_c3].value == '')        // Last Name
								  || (p_form[ l_this_c4].value == '')        // Company
								  || (p_form[ l_this_c5].value == '')        // Address Line 1
								//|| (p_form[ l_this_c6].value == '')        // Address Line 2
								  || (    (p_form[ l_this_c7].value == '<%= wds_form.f_null_option %>')        // City
									   //&& (p_form[ l_this_c7].type == 'select')
									 )
								  || (p_form[ l_this_c7].value == '')        // City
								  || (    (p_form[ l_this_c8].value == '<%= wds_form.f_null_option %>')        // State
									   //&& (p_form[ l_this_c8].type == 'select')
									 )
								  || (p_form[ l_this_c8].value == '')        // State
								  || (p_form[ l_this_c9].value == '')        // Zip
								  || (p_form[ l_this_c10].value == '<%= wds_form.f_null_option %>')       // Country
								//|| (p_form[ l_this_c10].value == '')       // Country
								)
						   )
						   // ** Note '-null-' could be passed in the drop text.
					{

					  //alert( 'c1: ' + (p_form[ l_this_c1].value == 'R') + '\r\n'
					  //     + 'c2: ' + (p_form[ l_this_c2].value == '') + '\r\n'        // First Name
					  //     + 'c3: ' + (p_form[ l_this_c3].value == '') + '\r\n'        // Last Name
					  //     + 'c4: ' + (p_form[ l_this_c4].value == '') + '\r\n'        // Company
					  //     + 'c5: ' + (p_form[ l_this_c5].value == '') + '\r\n'        // Address Line 1
					  //     + 'c6: ' + (p_form[ l_this_c6].value == '') + '\r\n'        // Address Line 2
					  //     + 'c7: ' + (p_form[ l_this_c7].value == '<%= wds_form.f_null_option %>') + '\r\n'        // City
					  //     + 'c8: ' + (p_form[ l_this_c7].value == '') + '\r\n'        // City
					  //     + 'c9: ' + (p_form[ l_this_c8].value == '<%= wds_form.f_null_option %>') + '\r\n'        // State
					  //     + 'c10: ' + (p_form[ l_this_c8].value == '') + '\r\n'        // State
					  //     + 'c11: ' + (p_form[ l_this_c9].value == '') + '\r\n'        // Zip
					  //     + 'c12: ' + (p_form[ l_this_c10].value == '<%= wds_form.f_null_option %>') + '\r\n'       // Country
					  //     + '\r\n'
					  //     + 'RETURN IS THE DISPOSTION'
					  //     );

						if( l_iErrNum != 1)
							l_err += '\r\n';
						l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', Since Return is the Action, '
							   + 'the address fields must be filled out. This includes:\r\n'
							   + 'First Name\r\n'
							   + 'Last Name\r\n'
							   + 'Company\r\n'
							   + 'Address Line 1\r\n'
							 //+ 'Address Line 2\r\n'
							   + 'City\r\n'
							   + 'State\r\n'
							   + 'Zip\r\n'
							   + 'Country\r\n'
							   ;
						dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
					}
					else if(    (p_form[ l_this_c1].value != 'R')            // Disposition
							 && (    (p_form[ l_this_c2].value != '')        // First Name
								  || (p_form[ l_this_c3].value != '')        // Last Name
								  || (p_form[ l_this_c4].value != '')        // Company
								  || (p_form[ l_this_c5].value != '')        // Address Line 1
								  || (p_form[ l_this_c6].value != '')        // Address Line 2
								  || (    (    (p_form[ l_this_c7].value != '<%= wds_form.f_null_option %>')        // City
											//&& (p_form[ l_this_c7].type == 'select')
										  )
									   && (p_form[ l_this_c7].value != ''))  // City
								  || (    (    (p_form[ l_this_c8].value != '<%= wds_form.f_null_option %>')   // State
											//&& (p_form[ l_this_c8].type == 'select')
										  )
									   && (p_form[ l_this_c8].value != ''))       // State
								  || (p_form[ l_this_c9].value != '')        // Zip
								  || (    (    (p_form[ l_this_c10].value != '<%= wds_form.f_null_option %>')  // Country
											//&& (p_form[ l_this_c10].type == 'select')
										  )
									   && (p_form[ l_this_c10].value != ''))      // Country
								)
						   )
					{
					  //alert( 'c1: ' + (p_form[ l_this_c1].value == 'R') + '\r\n'
					  //     + 'c2: ' + (p_form[ l_this_c2].value == '') + '\r\n'        // First Name
					  //     + 'c3: ' + (p_form[ l_this_c3].value == '') + '\r\n'        // Last Name
					  //     + 'c4: ' + (p_form[ l_this_c4].value == '') + '\r\n'        // Company
					  //     + 'c5: ' + (p_form[ l_this_c5].value == '') + '\r\n'        // Address Line 1
					  //     + 'c6: ' + (p_form[ l_this_c6].value == '') + '\r\n'        // Address Line 2
					  //     + 'c7: ' + (p_form[ l_this_c7].value == '<%= wds_form.f_null_option %>') + '\r\n'        // City
					  //     + 'c8: ' + (p_form[ l_this_c7].value == '') + '\r\n'        // City
					  //     + 'c9: ' + (p_form[ l_this_c8].value == '<%= wds_form.f_null_option %>') + '\r\n'        // State
					  //     + 'c10: ' + (p_form[ l_this_c8].value == '') + '\r\n'        // State
					  //     + 'c11: ' + (p_form[ l_this_c9].value == '') + '\r\n'        // Zip
					  //     + 'c12: ' + (p_form[ l_this_c10].value == '<%= wds_form.f_null_option %>') + '\r\n'       // Country
					  //     + '\r\n'
					  //     + 'RETURN IS NOT THE DISPOSTION'
					  //     );

						if( l_iErrNum != 1)
							l_err += '\r\n';
						l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', Since Return is not the Action, '
							   + 'the address fields cannot be filled out. This includes:\r\n'
							   + 'First Name\r\n'
							   + 'Last Name\r\n'
							   + 'Company\r\n'
							   + 'Address Line 1\r\n'
							   + 'Address Line 2\r\n'
							   + 'City\r\n'
							   + 'State\r\n'
							   + 'Zip\r\n'
							   + 'Country\r\n'
							   ;
						dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
					}
				}

			}
			
			dalert( 'l_iEntriesMade: ' + l_iEntriesMade + 'l_err.length: ' + l_err.length);
			if(    (l_err.length == 0)
				&& (l_iEntriesMade == 0))
				l_err = 'At least one Item and Action must be chosen.';

			dalert( 'action_custom_push_order_page::makemainChecks: l_err so far;\r\n\r\n' + l_err);
			
			return l_err;

		}
	-->
</script>


<%
//=============================================================================
// For this next phase of development, this page will need two query parameters
// for testing it:
//
// 1) SKU - This is the STOCK_NUMBER value that we are loading into the page.
//
// 2) MODE - This is in opation parameter that is defaulted below if not set
//           in the query parameter.  It values are in the set ( 'new',
//           'edit'}.
//
// All query parmaters and values are case sensitive.
//=============================================================================
String l_client         = "1";
int    l_num_comp_skus  = 20;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
String          l_mode = "edit"; // "new" or anlything else.  Example: "notnew";
mde_custom_page l_db   = null;
String l_SrchSNPres     = "542";	// WG Presentation ID	   392
String l_SrchSNAid      = "936";	// WG Action ID			   353
wds_oracle_sp   l_sp   = null;

try
{
	/******************************************/
	/*Added by Shrinivas Jagtap for PDS 101413 Push Order*/

	out.println("<script src=\"csjs/ajax_PushOrder.js\" type=\"text/javascript\"></script>");

	/*Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
	/******************************************/
    
	
	//=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    if( l_page.parameterExists( "MODE"))
        l_mode = l_page.getParameterString( "MODE"); // "new" or anything else....not new

    //=============================================================================
    // Find out if we are ACS
    //=============================================================================
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    String l_is_acs = "";
    l_is_acs = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') "
                                            + "from dual");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h1>is_acs: " + l_is_acs + "</h1>");

    //=============================================================================
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Define Push Order</div>");

    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP0a</h4>");
    String l_im_push_request_id = "0";
    if( l_page.parameterExists( "IM_PUSH_REQUEST_ID"))
        l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID");
    if( l_page.isDebug()) l_out.println( "<h4>l_im_push_request_id = " + l_im_push_request_id + "</h4>");

    //=====================================================================
    // Find the current status of the push request.
    //=====================================================================
    String l_current_status = "P";
    if( !l_im_push_request_id.equals( "0"))
        l_current_status = l_db.db().selectValueString( "select status from im_push_requests where IM_PUSH_REQUEST_ID = " + l_im_push_request_id);
    if( l_page.isDebug()) l_out.println( "<h2>l_current_status: " + l_current_status + "</h2>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    //=========================================================================
    // DAE 10/24/2005: ARCHWG:749
    // 
    //                    old logic                    new logic
    // 
    //                O    P    C    R              O    P    C    R
    //              +----+----+----+----+         +----+----+----+----+
    //              |EDIT|EDIT| RO | RO | is acs  |EDIT|EDIT| RO | RO |
    //              +----+----+----+----+         +----+----+----+----+
    //              |EDIT|EDIT| RO | RO | not acs |EDIT| RO | RO | RO |
    //              +----+----+----+----+         +----+----+----+----+
    //
    //=========================================================================
    //if( l_page.isDebug()) l_out.println( "<h2>l_im_push_request_id: " + l_im_push_request_id + "</h2>");
    //if( l_page.isDebug()) l_out.println( "<h2>l_current_status: " + l_current_status + "</h2>");
    //if( l_page.isDebug()) l_out.println( "<h2>l_is_acs: " + l_is_acs + "</h2>");
    //if( l_page.isDebug()) l_out.println( "<h2>l_im_push_request_id.equals( 0): " + l_im_push_request_id.equals( "0") + "</h2>");
    //if( l_page.isDebug()) l_out.println( "<h2>(l_current_status.equals( P) && l_is_acs.equals( Y)): " + (l_current_status.equals( "P") && l_is_acs.equals( "Y")) + "</h2>");
    //if( l_page.isDebug()) l_out.println( "<h2>l_current_status.equals( O): " + l_current_status.equals( "O") + "</h2>");
    boolean l_bNotLocked =  l_im_push_request_id.equals( "0") // <- Zero
                         || (l_current_status.equals( "P") && l_is_acs.equals( "Y"))
                         || l_current_status.equals( "O") // Letter 'O' for 'Open'
                         ;
    boolean l_bLocked = !l_bNotLocked;
    if( l_page.isDebug()) l_out.println( "<h2>l_bNotLocked: " + (l_bNotLocked ? "true" : "false") + "</h2>");
    if( l_page.isDebug()) l_out.println( "<h2>l_bLocked: " + (l_bLocked ? "true" : "false") + "</h2>");

    //=====================================================================
    // Load the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP0e</h3>");
    wds_query l_load_form = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushOrderPage.load_form", l_im_push_request_id, l_page.session().getValue( "USER_ID"));
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");
    if( l_page.isDebug()) l_load_form.dump( l_out);
    if( l_load_form.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmPushOrderPage.load_form returns more then one row.");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Figure out dependent value...
    //=====================================================================
    String l_dep_WEEK_YEAR = "";
    if( l_page.parameterExists( "self"))
        l_dep_WEEK_YEAR = l_page.getParameterString( "WEEK_YEAR");
    else if (l_im_push_request_id.equals( "0"))
        l_dep_WEEK_YEAR = "0";
    else
        l_dep_WEEK_YEAR = l_load_form.col( 0, "WEEK_YEAR").getString();
    if( l_page.isDebug()) l_out.println( "<h3>CPA: " + l_dep_WEEK_YEAR + "</h3>");

    //=====================================================================
    // Create the form
    //=====================================================================
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_push_order_page_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    wds_form l_form = l_multi_form.push_form( "f1");
    
    Vector l_stakeholder_lov  = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmPushOrderPage.get_stakeholder_lov");
    //Vector l_stakeholder_lov  = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmPushOrderPage.get_stakeholder_lov");
    
/******************************************/
/* Added by Shrinivas Jagtap for PDS 101413 Push Order */
    
	//    Vector l_businessunit_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmPushOrderPage.get_businessunit_lov");
    Vector l_businessunit_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.get_businessunit_lov",l_load_form.col( 0, "OWNER_STAKEHOLDER").getString());

/* Ended by Shrinivas Jagtap for PDS 101413 Push Order */
/******************************************/

    Vector l_job_number_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.job_number_lov",   l_mode);
    Vector l_invoice_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.invoice_ship_to_lov",  l_mode);
    Vector l_consolidate_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.consolidate_lov",  l_mode);
    Vector l_week_year_lov    = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.week_year_lov",    l_mode);
    Vector l_week_number_lov  = wds_oracle_sp.get_dd_2( l_db.get_base_connection(), "frmPushOrderPage.week_number_lov",  l_dep_WEEK_YEAR, l_im_push_request_id);
    Vector l_sku_lov          = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.sku_lov",          l_mode);
//  Vector l_cost_center_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.cost_center_lov",  l_mode);
    Vector l_disposition_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderPage.disposition_lov",  l_mode);
    Vector l_countries        = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "GM_WG_COMMON_LOV_PKG.cCOUNTRY");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Create the top form for SKU data.
    //=====================================================================




/******************************************/
/* Added by Shrinivas Jagtap for PDS 101413 Push Order */

	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
						  + "'action_custom_push_order_page.jsp?self=Y'; dalert('x2');"
						  + "processmain(this.form, false); dalert('x3');\""
						  ;
	

	String l_YearChange = "onChange=\"getWeek(this.value,"+l_im_push_request_id+");\"";
/* Ended by Shrinivas Jagtap for PDS 101413 Push Order */
/******************************************/



	String l_onChangeOwner = " onChange=\"this.value = this.value.toUpperCase(); "
                                       + "dalert('x1'); document.pstmain.action = 'action_custom_push_order_page.jsp?self=Y'; "
                                       + "dalert('x2'); "
                                       + "processmain(this.form, true); "
                                       + "dalert('x3');\" "
					       ;

    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    boolean l_bRO = l_bLocked;
    if( l_im_push_request_id.equals( "0"))
    l_multi_form.add(       new wds_hidden( l_form, "im_push_request_id", "0"));
    else
    l_multi_form.add(       new wds_text(      l_form, true,   "Push ID",                                "im_push_request_id",   "",    true,  12));
    l_multi_form.add(       new wds_text(      l_form, l_bRO,  "(*) Push Name",                              "push_description",     "",    true,  40));                   // 02
    l_multi_form.add(       new wds_text(      l_form, l_bRO,  "(*) Contact Name",                           "contact_name",         "",    true,  40));                   // 03
    l_multi_form.add(       new wds_email_addr(l_form, l_bRO,  "(*) Contact E-Mail",                         "contact_email",        "",    true,  40, 60));               // 04
    l_multi_form.add(       new wds_text(      l_form, l_bRO,  "(*) Contact Phone",                          "contact_phone",        "",    true,  20));                   // 05
    wds_element l_e = null;
    l_multi_form.add( l_e = new wds_srch_text( l_form, l_bRO,  "(*) Owner (EDSNet ID)",                      "owner",                "",    true,  20, "552", "1017", "", ""));
    //l_e.setMoreAttrib( l_onChangeOwner);

	wds_element l_StakeHolder = null;
    l_multi_form.add(l_StakeHolder =  new wds_sel_query( l_form, l_bRO,  "(*) Owner Stakeholder","owner_stakeholder",    "",    true, l_stakeholder_lov));    // 07
	
	/******************************************/
	/* Added by Shrinivas Jagtap for PDS 101413 Push Order */

	l_StakeHolder.setMoreAttrib(" onChange=\"getBusinesUnit(this.value);\" ");

	
    //l_multi_form.add( new wds_sel_query( l_form, l_bRO,  "(*) Owner Business Unit", "owner_businessunit", "", true, l_businessunit_lov));   // 08
    
	l_multi_form.add( new wds_hidden(l_form, "owner_businessunit", ""));	
					
	wds_div protype = new wds_div(l_form, false, "(*) Owner Business Unit", "OWNER_BUSINESSUNIT_HIDDEN", "", true, "OWNER_BUSINESSUNIT_HIDDEN"); 			
	String strOptionCatValue = "<option value=\"-null-\" selected></option>";
	
	for( int j = l_businessunit_lov.size()-1; j >= 0; --j)
	{		
		wds_ro_pair		obj_Val	=	(wds_ro_pair)l_businessunit_lov.get(j);
		if(l_load_form.col( 0, "OWNER_BUSINESSUNIT").getString().equals(obj_Val.first()))
			strOptionCatValue += "<option selected value=\""+obj_Val.first()+"\">"+obj_Val.second()+"</option>";
		else
			strOptionCatValue += "<option value=\""+obj_Val.first()+"\">"+obj_Val.second()+"</option>";
	}	
	
	String strSelect = "<select  class=\"required-input\" id=\"owner_businessunit1\" name=\"owner_businessunit1\" onchange=\"setSelectedBusinessUnit(this.value);\">"+strOptionCatValue+"</select>";					
	
	protype.setContent(strSelect);	
	l_multi_form.add(protype); 

	/* Ended by Shrinivas Jagtap for PDS 101413 Push Order */
	/******************************************/
	
	
	wds_element eCost_Center     = null;
    l_multi_form.add( eCost_Center   = new wds_cost_cntr(  l_form, false                         , "(*) 26-Digit Account Number",                        "cost_center",          "",    true)); //09
    //ARCHGM 862
    //eCost_Center.setHelpText( "Upper Case, No Spaces or Dashes");
    eCost_Center.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" onKeyUp=\"tabToNext(this);\" onFocus=\"this.select();\" " );
    //l_multi_form.add( l_e = new wds_utext(     l_form, l_bRO,  "(*) 26-Digit Account Number",                            "cost_center",          "",    true,  26));                   // 09
    
    //l_e.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");

    //=========================================================================
    // DAE: 8/11/05: ARCHGM:378
    //=========================================================================
    l_multi_form.add(       new wds_hidden(    l_form, "job_description", ""));                   // 10
    boolean l_bRO2 = l_is_acs.equals( "Y") ? false : true;
    if( l_bLocked)
        l_bRO2 = true;
    l_multi_form.add(       new wds_sel_query( l_form, l_bRO2, "Job Number",                             "job_number",           "",    false, l_job_number_lov));     // 11
    //=========================================================================

    if(l_is_acs.equalsIgnoreCase("Y"))
    	l_multi_form.add(       new wds_sel_query( l_form, l_bRO,  "(*) Invoice the Ship To",             "invoiceshipto",          "",    true, l_invoice_lov));    // 13
    else
    	l_multi_form.add(       new wds_hidden(    l_form, "invoiceshipto", "N"));   
    l_multi_form.add(       new wds_sel_query( l_form, l_bRO,  "(*) Ship in a Consolidated Box",             "consolidate",          "",    true, l_consolidate_lov));    // 13
    l_multi_form.add(       new wds_frm_section(   l_form, "Must Complete IF NOT Shipping in Consolidated Box"));
    l_multi_form.add(       new wds_date(      l_form, l_bRO,  "Requested Earliest Arrival Date",        "earliest_arrive_date", "",    false));                       // 13
    l_multi_form.add(       new wds_date(      l_form, l_bRO,  "Requested Latest Arrival Date",          "latest_arriv_date",    "",    false));                       // 14
    l_multi_form.add(       new wds_frm_section(   l_form, "Must Complete IF Shipping in Consolidated Box"));
    l_multi_form.add( l_e = new wds_sel_query( l_form, l_bRO,  "Consolidated Box Year",                     "week_year",            "",    false, l_week_year_lov));      // 15
	l_e.setMoreAttrib( l_YearChange );

    
    
	/******************************************/
	/* Added by Shrinivas Jagtap for PDS 101413 Push Order */
	
	//l_multi_form.add(new wds_sel_query( l_form, l_bRO,  "Consolidated Box Week","week_number","",    false, l_week_number_lov));    // 16
	l_multi_form.add( new wds_hidden(l_form, "WEEK_NUMBER", ""));	
					
	wds_div consWeekBox = new wds_div(l_form, false, "Consolidated Box Week", "WEEK_NUMBER_HIDDEN", "", false, "WEEK_NUMBER_HIDDEN"); 	
	
	String strWeekValue = "<option value=\"-null-\" selected></option>";
	for( int j = l_week_number_lov.size()-1; j >= 0; --j)
	{		
		wds_ro_pair		obj_Val	=	(wds_ro_pair)l_week_number_lov.get(j);

		if(l_load_form.col( 0, "WEEK_NUMBER").getString().equals(obj_Val.first()))
			strWeekValue += "<option selected value=\""+obj_Val.first()+"\">"+obj_Val.second()+"</option>";
		else
			strWeekValue += "<option value=\""+obj_Val.first()+"\">"+obj_Val.second()+"</option>";
	}	

	String strWeekSelect = "<select id=\"WEEK_NUMBER_1\" name=\"WEEK_NUMBER_1\" onChange=\"setWeekNumber(this.value)\">"+strWeekValue+"</select>";					
	
	consWeekBox.setContent(strWeekSelect);	
	l_multi_form.add(consWeekBox); 

	/* Ended by Shrinivas Jagtap for PDS 101413 Push Order */
	/******************************************/


	l_multi_form.add(new wds_frm_section(l_form," "));
    l_multi_form.add(new wds_textarea(  l_form, l_bRO,  "Special Instructions", "comments","",false, 1000, 4, 120, "Soft")); // 17

    if( l_page.parameterExists( "self"))
    {
     	l_form.load_request( request);
        //if( !l_page.getParameterString( "OWNER").equals( ""))
        //{
        //    String l_new_owner_stakeholder_list = l_load_form.col( 0, "OWNER_STAKEHOLDER").getString();
        //    if( !l_page.getParameterString( "OWNER").equals( l_load_form.col( 0, "OWNER").getString()))
        //    {
        //        if( l_page.isDebug()) l_out.println( "<h3>Owner Has Changed.</h3>");
        //        l_new_owner_stakeholder_list = l_db.db().selectValueString( "select frmPushOrderPage.get_stakeholder_list_bp( '" + l_page.getParameterString( "OWNER") + "') from dual");
        //        if( l_page.isDebug()) l_out.println( "<h4>l_new_owner_stakeholder_list: " + l_new_owner_stakeholder_list + "</h4>");
        //    }
        //    wds_element l_owner_stakeholder = l_form.get_element( "OWNER_STAKEHOLDER");
        //    l_owner_stakeholder.setVal( l_new_owner_stakeholder_list);
        //
        //    String l_new_owner_businessunit_list = l_load_form.col( 0, "OWNER_BUSINESSUNIT").getString();
        //    if( !l_page.getParameterString( "OWNER").equals( l_load_form.col( 0, "OWNER").getString()))
        //    {
        //        if( l_page.isDebug()) l_out.println( "<h3>Owner Has Changed.</h3>");
        //        l_new_owner_businessunit_list = l_db.db().selectValueString( "select frmPushOrderPage.get_businessunit_list_bp( '" + l_page.getParameterString( "OWNER") + "') from dual");
        //        if( l_page.isDebug()) l_out.println( "<h4>l_new_owner_businessunit_list: " + l_new_owner_businessunit_list + "</h4>");
        //    }
        //    wds_element l_owner_businessunit = l_form.get_element( "OWNER_BUSINESSUNIT");
        //    l_owner_businessunit.setVal( l_new_owner_businessunit_list);
        //}
    }
    else
        l_form.load_values( l_load_form);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");

    if( l_page.isDebug()) l_form.dump( l_out, "First Form");
    l_multi_form.render_all();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");

    if( l_page.isDebug()) l_out.println( "<h3>CP6</h3>");

    //=====================================================================
    // Create a matrix form.
    //
    // They key to this is that each column must append a number to it's
    // name for each element.  That number must start by 0, increment by 1
    // and be the same for all form elements.  When this is done, the
    // frame work will allow easy loading of matrix column vectors to be
    // passed into stored procedures in vector form.
    //
    // Please note that the VCHAR_ARRAY named type is the vector that will
    // be passed into the stored procedure.
    //=====================================================================
    wds_form l_form2 = l_multi_form.push_form( "f2");

    if( l_page.isDebug()) l_out.println( "<h4>CP6</h4>");

    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================

    Vector l_columns = new Vector ();
    l_columns.add( "V_SKU_");       // 01
    l_columns.add( "V_DISP_");      // 02
    l_columns.add( "V_STFN_");      // 03
    l_columns.add( "V_STLN_");      // 04
    l_columns.add( "V_STCO_");      // 05
    l_columns.add( "V_ADDR_");      // 06
    l_columns.add( "V_ADDR2_");     // 07
    l_columns.add( "V_CITY_");      // 08
    l_columns.add( "V_STATE_");     // 09
    l_columns.add( "V_ZIP_");       // 10
    l_columns.add( "V_COUNTRY_");   // 11
    l_columns.add( "V_PHONE_");     // 12
    l_columns.add( "V_ID_");        // 13

    //=====================================================================
    // Retrieve Values
    //=====================================================================
    wds_query l_load_matrix = null;
    if( l_page.parameterExists( "dispchg"))
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP0b</h4>");
        wds_xml_vect_page l_vpage = new wds_xml_vect_page (session, request, l_out, "Show Data");
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                                , "frmPushOrderPage.wg_refresh"
                                , 31);
        
        if( l_page.isDebug()) l_out.println( "<h4>CP0b1</h4>");
        l_sp.setString( l_vpage.getParameterString( "IM_PUSH_REQUEST_ID")); // 01
        if( l_page.isDebug()) l_out.println( "<h4>CP0b11</h4>");
        l_sp.setString( l_vpage.getParameterString( "MODE"));               // 02
        if( l_page.isDebug()) l_out.println( "<h4>CP0b12</h4>");
        l_sp.setString( l_vpage.getParameterString( "OWNER"));              // 03
        if( l_page.isDebug()) l_out.println( "<h4>CP0b13</h4>");
        
        if( l_page.isDebug()) l_out.println( "<h4>CP0b2</h4>");
        l_sp.setArray(  l_vpage.getParameterArray(  "V_SKU_"));                              // 04
        l_sp.setArray(  l_vpage.getParameterArray(  "V_DISP_",    wds_form.f_null_option));  // 05
        l_sp.setArray(  l_vpage.getParameterArray(  "V_STFN_"));                             // 06
        l_sp.setArray(  l_vpage.getParameterArray(  "V_STLN_"));                             // 07
        l_sp.setArray(  l_vpage.getParameterArray(  "V_STCO_"));                             // 08
        l_sp.setArray(  l_vpage.getParameterArray(  "V_ADDR_"));                             // 09
        l_sp.setArray(  l_vpage.getParameterArray(  "V_ADDR2_"));                            // 10
        l_sp.setArray(  l_vpage.getParameterArray(  "V_CITY_",    wds_form.f_null_option));  // 11
        l_sp.setArray(  l_vpage.getParameterArray(  "V_STATE_",   wds_form.f_null_option));  // 12
        l_sp.setArray(  l_vpage.getParameterArray(  "V_ZIP_"));                              // 13
        l_sp.setArray(  l_vpage.getParameterArray(  "V_COUNTRY_", wds_form.f_null_option));  // 14
        l_sp.setArray(  l_vpage.getParameterArray(  "V_PHONE_"));                            // 15
        l_sp.setArray(  l_vpage.getParameterArray(  "V_ID_"));                               // 16
        
        if( l_page.isDebug()) l_out.println( "<h4>CP0b3</h4>");
        int i_V_SKU      = l_sp.setOutArray();
        if( l_page.isDebug()) l_out.println( "<h4>CP0b3a</h4>");
        int i_V_DISP     = l_sp.setOutArray();
        int i_V_STFN     = l_sp.setOutArray();
        int i_V_STLN     = l_sp.setOutArray();
        int i_V_STCO     = l_sp.setOutArray();
        int i_V_ADDR     = l_sp.setOutArray();
        int i_V_ADDR2    = l_sp.setOutArray();
        int i_V_CITY     = l_sp.setOutArray();
        int i_V_STATE    = l_sp.setOutArray();
        int i_V_ZIP      = l_sp.setOutArray();
        int i_V_COUNTRY  = l_sp.setOutArray();
        int i_V_PHONE    = l_sp.setOutArray();
        int i_V_ID       = l_sp.setOutArray();
        
        int i_SQLCode    = l_sp.setOutInt();
        int i_SQLMsg     = l_sp.setOutString();
        
        if( l_page.isDebug()) l_out.println( "<h4>CP0c: " + i_SQLCode + "</h4>");
        if( l_page.isDebug()) l_out.println( "<h4>CP0c2: " + i_SQLMsg + "</h4>");
        if( l_page.isDebug()) l_sp.dump( l_out);
        l_sp.execute();
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 8: " + l_now.elapsed() + "</h4>");
        
        
        if( l_page.isDebug()) l_out.println( "<h4>CP0d</h4>");
        if( l_page.isDebug()) l_out.println( "<h4>CP0d1: " + l_sp.getOutInt( i_SQLCode) + "</h4>");
        if( l_page.isDebug()) l_out.println( "<h4>CP0d2: " + l_sp.getOutInt( i_SQLMsg) + "</h4>");
        if( l_sp.getOutInt( i_SQLCode) != 0)
            throw new wds_matrix_exception ("** UNEXPECTED: Error refresing with frmPushOrderPage.wg_refresh: code: "
                                           + l_sp.getOutInt( i_SQLCode)
                                           + " msg: "
                                           + l_sp.getOutString( i_SQLMsg)
                                           );

        Vector v_V_SKU      = l_sp.getOutArray( i_V_SKU    );  // 17
        Vector v_V_DISP     = l_sp.getOutArray( i_V_DISP   );  // 18
        Vector v_V_STFN     = l_sp.getOutArray( i_V_STFN   );  // 19
        Vector v_V_STLN     = l_sp.getOutArray( i_V_STLN   );  // 20
        Vector v_V_STCO     = l_sp.getOutArray( i_V_STCO   );  // 21
        Vector v_V_ADDR     = l_sp.getOutArray( i_V_ADDR   );  // 22
        Vector v_V_ADDR2    = l_sp.getOutArray( i_V_ADDR2  );  // 23
        Vector v_V_CITY     = l_sp.getOutArray( i_V_CITY   );  // 24
        Vector v_V_STATE    = l_sp.getOutArray( i_V_STATE  );  // 25
        Vector v_V_ZIP      = l_sp.getOutArray( i_V_ZIP    );  // 
        Vector v_V_COUNTRY  = l_sp.getOutArray( i_V_COUNTRY);  // 27
        Vector v_V_PHONE    = l_sp.getOutArray( i_V_PHONE  );  // 28
        Vector v_V_ID       = l_sp.getOutArray( i_V_ID     );  // 29
    
        if(    (v_V_SKU.size() != v_V_DISP.size())
            || (v_V_DISP.size() != v_V_STFN.size())
            || (v_V_STFN.size() != v_V_STLN.size())
            || (v_V_STLN.size() != v_V_STCO.size())
            || (v_V_STCO.size() != v_V_ADDR.size())
            || (v_V_ADDR.size() != v_V_ADDR2.size())
            || (v_V_ADDR2.size() != v_V_CITY.size())
            || (v_V_CITY.size() != v_V_STATE.size())
            || (v_V_STATE.size() != v_V_ZIP.size())
            || (v_V_ZIP.size() != v_V_COUNTRY.size())
            || (v_V_COUNTRY.size() != v_V_PHONE.size())
            || (v_V_PHONE.size() != v_V_ID.size()))
            throw new wds_matrix_exception ("** UNEXPECTED: Output Arrays Are Not Matching Sizes"
                                           );

        l_load_matrix = new wds_query( l_columns, v_V_SKU.size());
        
        for( int l_row = 0; l_row < l_load_matrix.num_rows(); ++l_row)
        {
            int l_col = 0;
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_SKU.get    ( l_row));  // 0
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_DISP.get   ( l_row));  // 1
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_STFN.get   ( l_row));  // 2
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_STLN.get   ( l_row));  // 3
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_STCO.get   ( l_row));  // 4
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_ADDR.get   ( l_row));  // 5
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_ADDR2.get  ( l_row));  // 6
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_CITY.get   ( l_row));  // 7
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_STATE.get  ( l_row));  // 8
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_ZIP.get    ( l_row));  // 9
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_COUNTRY.get( l_row));  // 10
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_PHONE.get  ( l_row));  // 11
            l_load_matrix.col( l_row, l_col++).changeValue( (String)v_V_ID.get     ( l_row));  // 12
        }            																			  
    }
    else
    {
        l_load_matrix = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushOrderPage.load_matrix_rows", l_im_push_request_id, l_mode);
        if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");
        if( l_page.isDebug()) l_load_matrix.dump( l_out);
        if( l_columns.size() != l_load_matrix.num_cols())
            throw new wds_form_exception ("**UNEXPECTED: action_custom_push_order_page.jsp: Matrix returns more columns then columns defined");
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 9: " + l_now.elapsed() + "</h4>");
    }

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10: " + l_now.elapsed() + "</h4>");
    //=====================================================================
    // Create the matrix
    //=====================================================================
    // Iterate matrix query results in
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP6:" + l_load_matrix.num_rows() + "</h4>");
    String l_dispOnChange = "onChange=\"dalert('this.selectedIndex:' + this.selectedIndex + ' value:' + this.options[ this.selectedIndex].value); "
                                     + "if(    (    (this.selectedIndex != -1)"
                                        + "      && (this.options[ this.selectedIndex].value == 'R')"
                                        + "    ) "
                                        + " || (    ('XXXYYYXXX' == 'R') "
                                        + "      && (    (this.selectedIndex != -1)"
                                        + "           || (this.options[ this.selectedIndex].value != 'R')"
                                        + "         ) "
                                        + "    ) "
                                        + ") "
                                     + "{ "
                                     + "document.pstmain.action = 'action_custom_push_order_page.jsp?self=Y&dispchg=Y'; dalert('x2'); "
                                     + "document.pstmain.action = 'action_custom_push_order_page.jsp?self=Y&dispchg=Y'; dalert('x2'); "
                                     + "dalert('x2'); "
  				                     + "processmain(this.form, false); "
                                     + "dalert('x3'); "
                                     + "} "
                                     + "\""
				          ;
    for( int l_idx = 0; l_idx < l_load_matrix.num_rows(); ++l_idx)
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP7: " + l_idx + "</h4>");
        wds_srch_base l_b = null;
        l_multi_form.add( l_b = new wds_srch_text_disp_sku( l_form2
                                                          , l_bRO
                                                          , "Item&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Description&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
                                                          ,   ((String)l_columns.get( 0))  + l_idx
                                                          , ""
                                                          , false
                                                          , 40
                                                          , l_SrchSNPres
                                                          , l_SrchSNAid
                                                          , ""
                                                          , ((String)l_columns.get( 0))  + l_idx + "->STOCK_NUMBER"
                                                          , l_db.db()
                                                          , l_page.session().getValue( "USER_ID")));
        //l_multi_form.add( l_b = new wds_srch_text( l_form2, l_bRO, "Item",   ((String)l_columns.get( 0))  + l_idx, "", false, 20, l_SrchSNPres, l_SrchSNAid, "", ""));
        l_b.ForceUpper();
        l_multi_form.add( l_e = new wds_sel_query( l_form2, l_bRO, "Action",     ((String)l_columns.get( 1))  + l_idx, "", false, l_disposition_lov));     // 17
        l_e.setMoreAttrib( wds_utils.replace( l_dispOnChange, "XXXYYYXXX", l_load_matrix.col( l_idx, 1).getString()));
        l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "First Name",      ((String)l_columns.get( 2))  + l_idx, "", false, 16, 20));                // 18
        l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "Last Name",       ((String)l_columns.get( 3))  + l_idx, "", false, 16, 40));                // 19
        l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "Company",         ((String)l_columns.get( 4))  + l_idx, "", false, 16, 40));                // 20
        l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "Address Line 1",  ((String)l_columns.get( 5))  + l_idx, "", false, 16, 40));                // 21
        l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "Address Line 2",  ((String)l_columns.get( 6))  + l_idx, "", false, 16, 40));                // 22

        // ARCHWG:568
        //=====================================================================        
        // 2) City should always be a dropdown for USA.  For other countries it
        //    should it is text you can type in.  This isn't working on all of
        //    these screens if you change from one country to another.
        //=====================================================================        
        //Vector l_cities = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
        //                                      , "GM_WG_COMMON_LOV_PKG.cCITY_ZIP"
        //                                      , ( l_page.parameterExists( ((String)l_columns.get( 9))  + l_idx)
        //                                        ? l_page.getParameterString( ((String)l_columns.get( 9))  + l_idx)
        //                                        : l_load_matrix.col( l_idx, 9).getString()
        //                                        )
        //                                      );
        //if( l_cities.size() > 0)                                              
        //    l_multi_form.add(   new wds_sel_query( l_form2, false, "City",            ((String)l_columns.get( 7))  + l_idx, "", false, l_cities));              // 23
        //else
        //    l_multi_form.add(   new wds_text     ( l_form2, false, "City",            ((String)l_columns.get( 7))  + l_idx, "", false, 16, 40));                // 23
        //=====================================================================        
        // Instead
        //=====================================================================        
        String l_current_country = ( (    (l_page.parameterExists( "dispchg"))
                                       || (!l_page.parameterExists( "self")))
                                   ? l_load_matrix.col( l_idx, 10).getString()
                                   : l_page.getParameterString( ((String)l_columns.get( 10)) + l_idx)
                                   );
        String l_current_zip = ( (    (l_page.parameterExists( "dispchg"))
                                   || (!l_page.parameterExists( "self")))
                               ? l_load_matrix.col( l_idx, 9).getString()
                               : l_page.getParameterString( ((String)l_columns.get( 9)) + l_idx)
                               );
        if( l_page.isDebug()) l_out.println( "<h4>l_current_country: "
                                           + l_current_country
                                           + "l_current_zip: "
                                           + l_current_zip
                                           + "</h4>");
        if( l_current_country.equals( "USA"))
        {
            Vector l_cities = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                                  , "GM_WG_COMMON_LOV_PKG.cCITY_ZIP"
                                                  , l_current_zip
                                                  );
            l_multi_form.add(   new wds_sel_query( l_form2, l_bRO, "City",            ((String)l_columns.get( 7))  + l_idx, "", false, l_cities));              // 23
        }
        else
            l_multi_form.add(   new wds_text     ( l_form2, l_bRO, "City",            ((String)l_columns.get( 7))  + l_idx, "", false, 16, 40));                // 23
                                   
      //l_multi_form.add(       new wds_text     ( l_form2, false, "State",           ((String)l_columns.get( 8))  + l_idx, "", false, 2));                     // 24
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10a: " + l_now.elapsed() + "</h4>");
        Vector l_states = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                              , ( l_current_country.equals( "USA")
                                                ? "GM_WG_COMMON_LOV_PKG.cSTATE_ZIP"
                                                : "GM_WG_COMMON_LOV_PKG.cSTATE_COUNTRY"
                                                )
                                              , ( l_current_country.equals( "USA")
                                                ? l_current_zip
                                                : l_current_country
                                                )
                                              );
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10b: " + l_now.elapsed() + "</h4>");

        //if( l_states.size() > 0)                                              
        l_multi_form.add(       new wds_sel_query( l_form2, l_bRO, "State",           ((String)l_columns.get( 8))  + l_idx, "", false, l_states));              // 24
        //else
        //l_multi_form.add(       new wds_text     ( l_form2, false, "State",           ((String)l_columns.get( 8))  + l_idx, "", false, 2));                     // 24

        l_multi_form.add( l_e = new wds_text     ( l_form2, l_bRO, "Zip",             ((String)l_columns.get( 9))  + l_idx, "", false, 10));                    // 25
        if( l_current_country.equals( "USA"))
            l_e.setMoreAttrib( l_onChange);
        
        String l_current_Disposition = (((l_page.parameterExists( "dispchg")) || (!l_page.parameterExists( "self")))
                                     ? l_load_matrix.col( l_idx, 1).getString()
                                     : l_page.getParameterString( ((String)l_columns.get( 1)) + l_idx)
                                     );
        
        if( l_page.isDebug()) l_out.println( "<h4>l_current_Disposition: " + l_current_Disposition + "</h4>");
                                     
                                     
        if( l_current_Disposition.equals("R"))    
        	l_multi_form.add( l_e = new wds_sel_query( l_form2, l_bRO, "Country",         ((String)l_columns.get( 10)) + l_idx, "", false, l_countries));       // 26
        else
        	l_multi_form.add(       new wds_text     ( l_form2, false, "Country",         ((String)l_columns.get( 10)) + l_idx, "", false, 16, 20));            // 26
        l_e.setMoreAttrib( l_onChange);
        l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "Phone",           ((String)l_columns.get( 11)) + l_idx, "", false, 15));                    // 27

        // This will be loaded in load_grid_values below.  It will contain
        // the ID

        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 12)) + l_idx,  ""));   // 28
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11: " + l_now.elapsed() + "</h4>");
    
    //=========================================================================
    // The old way
    //=========================================================================
    //if( l_page.parameterExists( "dispchg"))
    //    l_form2.load_grid_values( l_load_matrix);
    //else if( l_page.parameterExists( "self"))
    // 	l_form2.load_request( request);
    //else
    //    l_form2.load_grid_values( l_load_matrix);
    //=========================================================================
    // The new way
    //=========================================================================
    if( l_page.parameterExists( "dispchg"))
    {
        l_form2.load_grid_values( l_load_matrix);
        if( l_page.isDebug()) l_out.println( "<h4>Loaded matrix 1</h4>");
    }
    else if( l_page.parameterExists( "self"))
    {
        l_form2.load_request( request);
        if( l_page.isDebug()) l_out.println( "<h4>Loaded request </h4>");
    }
    else
    {
        l_form2.load_grid_values( l_load_matrix);
        if( l_page.isDebug()) l_out.println( "<h4>Loaded matrix 2</h4>");
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 12: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Load the matrix of values...
    //=====================================================================

	l_out.println( "<h3>One Item and Action must be defined</h3>" );

    if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");
    l_multi_form.render_all( l_load_matrix, l_columns.size());
    l_out.println( "</div>");
    l_out.println( "</td></tr></table>");

    // Now, make the main submit button.
    if( l_page.isDebug()) l_out.println( "<h4>CP9:" + l_im_push_request_id + "</h4>");

    //=========================================================================
    // DAE: 4/19/2005: ARCHGM:847: I comented out the following if statment
    // becuase it is wrong!  It should read:
    //
    //     if( !l_im_push_request_id.equals( "0"))
    //
    // But even this, is not what we want.  These buttons need to show up on
    // a new item when l_im_push_request_id does equal "0".
    //
    // Now, the way this ended up working, is that if this page was first visited
    // from the menu, the boolean condition (l_im_push_request_id != "0") evaluates
    // to false.  If the page is refreshed, it then evaluates to true (even though
    // l_im_push_request_id is set to "0" - I imagine becuase the servlet that
    // is generated by this JSP has one constant string for "0", and that the addresses
    // end up being the same ?!? - in any case, it is sort of undefined behavior)
    // If this was the intended effect, I don't know why.  I cannot find anthing
    // in our concerns that would explain why this is added.
    //
    // The change was checked into our version control on 9/11/2005 if that gives
    // anyone some context information.
    //=========================================================================
    //if( l_im_push_request_id != "0" ) // THIS SHOULD NOT BE HERE.  the equals member function of the string should be used rather then !=
    //{
        if( l_bNotLocked)
        {
			/******************************************/
			/* Added by Shrinivas Jagtap for PDS 101413 Push Order */
			
			// l_main_form.addButton( "upload_file",	"Upload Order File", "", "");

			/* Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
			/******************************************/

            l_main_form.addButton( "ship_to_page",  "Select Ship-To's",	 "", "");
        }
        else
        {
		    wds_hash l_values = new wds_hash ();
		    l_values.add( "IM_PUSH_REQUEST_ID", l_im_push_request_id);
			String l_next_page = "action_custom_push_order_ship_page.jsp?I=" + l_values.encrypt();
            l_main_form.addButton( "ship_to_page",  "Select Ship-To's", ""
                                                                      , ""
                                                                      , "location.href='" + l_next_page + "'; return false;"
                                                                      );
        }
    //}
    
    l_main_form.addButton( "back", "Back", "", "", "history.go( -1);");

	if( l_current_status.equals("C") )
    	if( l_is_acs.equals( "Y") )
			l_main_form.addButton( "unapprove", "Un-Approve", "", "");
    	
    if(    (l_is_acs.equals( "Y"))
        && (l_bNotLocked))
	{
		l_main_form.addButton( "approve", "Approve", "", "");
		l_main_form.addButton( "cancel" , "Cancel" , "", "");
	}

    l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit")); // 29
    l_main_form.add( new wds_hidden( l_main_form, "mode", l_mode));                    // 30
    l_main_form.setSubmitButtonText( "Click Here to Submit Distribution");

    l_main_form.m_table_class = "form-table-hide";

    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");
    l_multi_form.render_main();
    
    if( l_bLocked)
        l_out.println( "<p>** The status of this Push Order is not <b>Open</b>.  It's information is read only.</p>");

    if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");

    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint Last: " + l_now.elapsed() + "</h4>");
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_matrix_exception e)
{
    //=========================================================================
    // This will trap any of the matrix and vector functions used in loading
    // the form.
    //=========================================================================
    String l_errMsg = e.getMessage();
    l_out.println( "<div class=\"known-exception-text\">");
    if( l_errMsg.indexOf( "|") != -1)
    {
        Vector l_messages = wds_utils.split( l_errMsg, "|");
        l_out.println( "<ul>");
        for( int i = 0; i < l_messages.size(); ++i)
            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
        l_out.println( "</ul>");

    }
    else
        l_out.println( l_errMsg);
    l_out.println( "</div>");

    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    l_out.add_skin();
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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
