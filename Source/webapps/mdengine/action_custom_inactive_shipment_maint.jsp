<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function ProcessFlags( p_flag )           
{
    dalert( 'ProcessFlags ' + p_flag );
										  
    p_form = document.main;
	
	p_form.PROFILES_ALL_FLAG.checked      = false;
	p_form.PROFILES_EXCEPT_FLAG.checked   = false;
	p_form.PROFILES_SELECTED_FLAG.checked = false;

    done = new Boolean(false);
	if( p_flag == 0 ){ p_form.PROFILES_ALL_FLAG.checked      = true; done = true; }
	if( p_flag == 1 ){ p_form.PROFILES_EXCEPT_FLAG.checked   = true; done = true; }
	if( p_flag == 2 ){ p_form.PROFILES_SELECTED_FLAG.checked = true; done = true; }

	var l_selected_prefix = 'cb_PROFILES_SELECTED_';
    if( p_flag == 0 )
	{
		for( i=0; i<document.main.length; i++	)
		{
			var l_elem = p_form.elements[i];	

        	if( l_elem.name.length > l_selected_prefix.length )
			{
            	if( l_elem.name.substring( 0, l_selected_prefix.length) == l_selected_prefix )
				{
					var l_name_selected = l_selected_prefix + l_elem.name.substring( l_selected_prefix.length,l_elem.name.length);
					p_form[ l_name_selected ].checked = false;
				}
			}
		}
    }
}

function ProcessProfiles()
{
    dalert( 'ProcessProfiles');
    p_form = document.main;

    bad = new Boolean(false);
	if( p_form.PROFILES_ALL_FLAG.checked ) bad = true; 
    dalert( 'ProcessProfiles1' + bad);
	if( ( !p_form.PROFILES_EXCEPT_FLAG.checked   ) &&
	    ( !p_form.PROFILES_SELECTED_FLAG.checked ) ) bad = true;

	var l_selected_prefix = 'cb_PROFILES_SELECTED_';
    dalert( 'ProcessProfiles2' + bad);
	if( bad == true )
	{
        dalert( 'ProcessProfiles3' + bad);
		for( i=0; i<document.main.length; i++	)
		{
			var l_elem = p_form.elements[i];	

        	if( l_elem.name.length > l_selected_prefix.length )
			{
            	if( l_elem.name.substring( 0, l_selected_prefix.length) == l_selected_prefix )
				{
					var l_name_selected = l_selected_prefix + l_elem.name.substring( l_selected_prefix.length,l_elem.name.length);
  			        p_form[ l_name_selected ].checked = false;
				}
			}
		}
	}
}

function processAllStores( p_form)
{
	document.main.STORES.value = document.pstmain.STORE_LIST.value;
    return '';
}

function processClearStores( p_form)
{
	document.main.STORES.value = '';
    return '';
}

function moremainChecks( p_form, p_force)
{
    dalert( 'action_custom_inactive_shipment_maint:moreMainChecks');
    
    if( p_force != null)
        return '';
  
	// We need to check the fields to see if the right combinations have been chosen.

    // 1) Make sure that a business partner has bee defined
	// 2) First either a proper date range or job number should have been chosen
	// 3) Next one of the three options must be checked and nothing else. Also if 
	//    either except or selected is checked then some of those in the respective list 
	//    must be checked.
	// 4) Check the dates to make sure they are in the future
	//

	// 1)
  
    if( document.main.PARTNER_ID.value == "" ) 
    {
    	confirm( 'You must choose a Partner.');
    	return 'Suspend Shipping ignored';
	}
   
	// 2)

	if( ( document.main.EFFECTIVE_DATE_FROM.value != "" ) &&
	    ( document.main.EFFECTIVE_DATE_TO.value   == "" ) )
    {
    	confirm( 'If you choose a From Date you must also choose a To Date.');
    	return 'Suspend Shipping ignored';
	}

	if( ( document.main.EFFECTIVE_DATE_FROM.value == "" ) &&
	    ( document.main.EFFECTIVE_DATE_TO.value   != "" ) )
    {
    	confirm( 'If you choose a To Date you must also choose a From Date.');
    	return 'Suspend Shipping ignored';
	}
  
    if( ( ( document.main.EFFECTIVE_DATE_FROM.value == "" ) && ( document.main.EFFECTIVE_DATE_TO.value == "" ) ) &&
	    ( document.main.CYCLE.value == '<%= wds_form.f_null_option %>') )
    {
    	confirm( 'You have to choose either a Date Range and a Cycle.');
    	return 'Suspend Shipping ignored';
	}
  
	// 3))

	var count = 0;
    if( document.main.PROFILES_ALL_FLAG.checked      ) count++;
	if( document.main.PROFILES_SELECTED_FLAG.checked ) count++;
	if( document.main.PROFILES_EXCEPT_FLAG.checked   ) count++;

    if( count == 0 )
    {
    	confirm( 'You must have a Profile selection criteria checked.');
    	return 'Suspend Shipping ignored';
	}

    if( count > 1 )
    {
    	confirm( 'You can only select one Profile selection criteria.');
    	return 'Suspend Shipping ignored';
	}


	var count_profiles_selected = 0;
	var l_selected_prefix = 'cb_PROFILES_SELECTED_';

	for( i=0; i<document.main.length; i++	)
	{
		var l_elem = document.main.elements[i];	

        if( l_elem.name.length > l_selected_prefix.length )
		{
            if( l_elem.name.substring( 0, l_selected_prefix.length) == l_selected_prefix )
			{
				var l_name_selected = l_selected_prefix + l_elem.name.substring( l_selected_prefix.length,l_elem.name.length);
            
				if( document.main[ l_name_selected ].checked )
					count_profiles_selected++;
			}
		}
	}

    dalert( 'action_custom_inactive_shipment_maint:moreMainChecks: count_profiles_selected ' + count_profiles_selected );

	if( document.main.PROFILES_SELECTED_FLAG.checked ) 
	{
		if( count_profiles_selected == 0 )	
	    {
    		confirm( 'You must have at least one Profile Select selection criteria checked.');
    		return 'Suspend Shipping ignored';
		}
	}

	if( document.main.PROFILES_EXCEPT_FLAG.checked ) 
	{
		if( count_profiles_selected == 0 )	
	    {
    		confirm( 'You must have at least one Profile Exclude criteria checked.');
    		return 'Suspend Shipping ignored';
		}
	}

    // 4)

	var date_today = new Date();
	var date_from  = new Date(document.main.EFFECTIVE_DATE_FROM.value);
	var date_to    = new Date(document.main.EFFECTIVE_DATE_TO.value);

    if( date_today >= date_from )
	{
    	confirm( 'Dates must be later than today.');
    	return 'Suspend Shipping ignored';
	}

    if( date_today >= date_to )
	{
    	confirm( 'Dates must be later than today.');
    	return 'Suspend Shipping ignored';
	}

	if( date_from > date_to )
	{
    	confirm( 'To date must be greater than or equal to from date.');
    	return 'Suspend Shipping ignored';
	}
    
    var stores = document.main.STORES.value;
    var storesArray = stores.split(",");
    if(!confirm("Are you sure you want to suspend "+ storesArray.length +" store(s)??"))
        return 'Suspend Shipping ignored';

    return '';
}
</script>
<%
//=================================================================================
// Inactive Shipment Maint - SOW_30248_05_Inactive_Shipment_Screen.doc
//
//     http://158.60.140.193:8080/mdengine_bob/action_custom_inactive_shipment_maint.jsp
//
//=================================================================================
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out                 = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db                  = null;
boolean         l_show_stores_buttons = false;   

try
{
    //=============================================================================
    // Page Header
    //=============================================================================

    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Set Input Parameters</h3>");

	String l_partner_id = "";
	String l_partner    = "";
	if( l_page.parameterExists( "PARTNER_ID" ) ) 
		l_partner_id = l_page.getParameterString( "PARTNER_ID" );
    if( l_partner_id.equals(wds_form.f_null_option))
    	l_partner_id = "";    

    if( l_page.isDebug()) l_out.println( "<h4>Set Input Parameters" + " l_partner_id = " + l_partner_id + "</h4>");    
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");
    
    l_page.addCustomPageBreadCrumbs( l_out
                                   , "AOLIS_Maint"
                                   , "Suspend Shipping by Store"
                                   , "action_custom_inactive_shipment_maint.jsp?x=x"
                                   );

    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");

    l_out.println( "<div class=\"screen-description\">Suspended Shipments by Store</div>");
															
    //============================================================================= 
    // Initialize the vectors
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Initialize the vectors</h3>");

    Vector l_partner_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLInactiveShipment.partner_lov");
    if( l_page.isDebug()) l_page.dump( l_out, "Partners", l_partner_lov );

    if( l_partner_id != "" )
	{
		for(int i = 0; i < l_partner_lov.size(); i++ )
		{
			if( ((wds_ro_pair)l_partner_lov.get(i)).first().equals(l_partner_id) )	
        	{
        		l_partner = ((wds_ro_pair)l_partner_lov.get(i)).second();
				break;
			}
		}
	}

    if( l_page.isDebug()) l_out.println( "<h4>Initialize the vectors" + " l_partner    = " + l_partner    + "</h4>");    

    Vector l_profiles_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLInactiveShipment.pkg_profile_lov", l_partner_id);
    if( l_page.isDebug()) l_page.dump( l_out, "Profiles", l_profiles_lov );

    Vector l_cycle_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLInactiveShipment.forecast_job_lov", l_partner);
    if( l_page.isDebug()) l_page.dump( l_out, "Cycles", l_cycle_lov );

    Vector l_stores = null;
	String l_store_list = "";

    if( l_page.isDebug() ) l_show_stores_buttons = true;
	
	if( l_show_stores_buttons )
	{
    	l_stores = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLInactiveShipment.partner_stores", l_partner_id);
    	if( l_page.isDebug()) l_page.dump( l_out, "Stores", l_stores );

		int l_stores_per_line = 0;
		int l_stores_per_line_max = 17;
    	if( l_partner_id != "" )
		{
			for(int i = 0; i < l_stores.size(); i++ )
			{
        		l_store_list += ((wds_ro_pair)l_stores.get(i)).second();
        		if( (i + 1) != l_stores.size() )
        			l_store_list += ',';
				if( ++l_stores_per_line	== l_stores_per_line_max )
				{
					l_stores_per_line = 0;
					l_store_list += "\n";	
				}	
			}	
		}
	}

    if( l_page.isDebug()) l_out.println( "<h3>Store List: " + l_store_list + "</h3>");							 

    //=====================================================================
    // Create the form
    //=====================================================================	
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");							 

	String l_onChange = "onChange=\"dalert('x1'); "
                      + "document.body.style.cursor = 'wait'; "
	                  + "document.pstmain.action = "
  					  + "'action_custom_inactive_shipment_maint.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, true); dalert('x3');\""
					  ;

    wds_form l_form = new wds_form ( l_out, "main", "action_custom_inactive_shipment_maint_p.jsp");

    wds_element l_e = null;

    l_form.add( l_e = new wds_sel_query ( l_form, false, "Partner"                           , "partner_id",               "" , true , l_partner_lov));	
    l_e.setMoreAttrib( l_onChange);
       
    l_form.add(       new wds_frm_txt   ( l_form, "Choose a Cycle and/or a Date Range (required):" , "wds-frm-txt-normal"));															      
    l_form.add(       new wds_frm_txt   ( l_form, "Effective Date:"                                , "wds-frm-txt-normal"));																				          
    l_form.add(       new wds_date      ( l_form, false,  "From"                                   , "effective_date_from" ,      "" , false) ); 					    // 0
    l_form.add(       new wds_date      ( l_form, false,  "To"                                     , "effective_date_to"   ,      "" , false) ); 					    // 1
    l_form.add(       new wds_frm_txt   ( l_form,         "And/Or"                                 , "wds-frm-txt-normal"));															                                          
    l_form.add(       new wds_sel_query ( l_form, false,  "Cycle"                                  , "cycle",                     "" , false,  l_cycle_lov));		    // 2

    l_form.add(       new wds_frm_txt   ( l_form, "Specify the stores to inactivate shipping"      ,"wds-frm-txt-normal"));														      
    l_form.add( l_e = new wds_textarea  ( l_form, false , "Stores (Comma Delimited)"               , "stores",                    "", true, 64000, 12, 120, "Soft")); // 3
	l_e.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
																																							   
    l_form.add( l_e = new wds_checkbox  ( l_form, false, "All Profiles"                            , "profiles_all_flag"        , "", false));				        // 4
	l_e.setMoreAttrib( "onClick=\"ProcessFlags('0');\" ");

    l_form.add( l_e = new wds_checkbox  ( l_form, false, "All Profiles Except Those Selected"      , "profiles_except_flag"     , "", false));                        // 5
	l_e.setMoreAttrib( "onClick=\"ProcessFlags('1');\" ");

    l_form.add( l_e = new wds_checkbox  ( l_form, false, "Selected Profiles"                       , "profiles_selected_flag"   , "", false));                        // 7 
	l_e.setMoreAttrib( "onClick=\"ProcessFlags('2');\" ");

    l_form.add( l_e = new wds_cb_values_ma( l_form, false, ""                                      , "profiles_selected"        , "", false, l_profiles_lov));        // 8 
	l_e.setMoreAttrib( "onClick=\"ProcessProfiles();\" ");

    if( l_page.parameterExists( "self"))
     	l_form.load_request( request);

    //=====================================================================
    // Load the matrix of values...
    //=====================================================================
	if( l_page.isDebug()) l_out.println( "<h3>Buttons</h3>" );

    l_form.addButton( "suspend_shipping", "Suspend Shipping", "", "", "" );

	if( l_show_stores_buttons )
	{
    	l_form.addButton( "all_stores"      , "All Stores"      , "", "", "processAllStores( document.main );");
    	l_form.addButton( "clear_stores"    , "Clear Stores"    , "", "", "processClearStores( document.main );");
	}

    l_form.addButton( "back"            , "Back"            , "", "", "history.go( -1);");

	l_form.add( new wds_hidden ( l_form , "partner"    , l_partner    ));
	l_form.add( new wds_hidden ( l_form , "store_list" , l_store_list ));

	l_form.render_all();

    //=========================================================================
    // Close the page up
    //=========================================================================
	if( l_page.isDebug()) l_out.println( "<h3>Close the page up</h3>" );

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
    if( l_db != null)
        l_db.close();
}
%>
