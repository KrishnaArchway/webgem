<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
        //=====================================================================
        // The Comment in the Script is messing up on XML translations that are
        // Stripping whitespaces from the CDATA section in the final skin rendering
        // of the HTML page.
        //=====================================================================
        //<!--");
function submitToSelf ( p_form, p_force)
{
    dalert( '* ENTERING FORM PROCESSING FUNCTION FOR: pstmain');
    
    var g_bErrorInForm = false;
    var g_ErrorString = "";
    var g_ErrorCount = 1;
    var l_str = "";
    l_str = CheckElemText( document.main.STOCK_NUMBER, document.pstmain.STOCK_NUMBER, "Item Number", true);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    if( document.main.GM_STORE_FLAG.checked)
        document.pstmain.GM_STORE_FLAG.value = "Y";
    else
        document.pstmain.GM_STORE_FLAG.value = "N";
        
    if( document.main.ACD_ESTORE_SKU.checked)
        document.pstmain.ACD_ESTORE_SKU.value = "Y";
    else
        document.pstmain.ACD_ESTORE_SKU.value = "N";
                
    //ARCHGM 862    
    //if( document.main.CONSUMER_STORE_FLAG.checked)
    //    document.pstmain.CONSUMER_STORE_FLAG.value = "Y";
    //else
    //    document.pstmain.CONSUMER_STORE_FLAG.value = "N";
    if( document.main.PUSH_ONLY_FLAG.checked)
        document.pstmain.PUSH_ONLY_FLAG.value = "Y";
    else
        document.pstmain.PUSH_ONLY_FLAG.value = "N";
    if( document.main.PRINTED_POD_FLAG.checked)
        document.pstmain.PRINTED_POD_FLAG.value = "Y";
    else
        document.pstmain.PRINTED_POD_FLAG.value = "N";
    if( document.main.PERSONALIZED_FLAG.checked)
        document.pstmain.PERSONALIZED_FLAG.value = "Y";
    else
        document.pstmain.PERSONALIZED_FLAG.value = "N";
    if( document.main.EFULFILLMENT_FLAG.checked)
        document.pstmain.EFULFILLMENT_FLAG.value = "Y";
    else
        document.pstmain.EFULFILLMENT_FLAG.value = "N";
    if( document.main.DROPSHIP_FLAG.checked)
        document.pstmain.DROPSHIP_FLAG.value = "Y";
    else
        document.pstmain.DROPSHIP_FLAG.value = "N";
    if( document.main.AUTOSHIP_FLAG.checked)
        document.pstmain.AUTOSHIP_FLAG.value = "Y";
    else
        document.pstmain.AUTOSHIP_FLAG.value = "N";        
    if( document.main.KIT_FLAG.checked)
        document.pstmain.KIT_FLAG.value = "Y";
    else
        document.pstmain.KIT_FLAG.value = "N";
    if( document.main.SUBSCRIPTION_ITEM.checked)
        document.pstmain.SUBSCRIPTION_ITEM.value = "Y";
    else
        document.pstmain.SUBSCRIPTION_ITEM.value = "N";
    if( document.main.DISPLAY_ON_WEB.checked)
        document.pstmain.DISPLAY_ON_WEB.value = "Y";
    else
        document.pstmain.DISPLAY_ON_WEB.value = "N";

	if(document.main.BACKORDER_ALLOWED.value == "N")
    	document.pstmain.BACKORDER_ALLOWED.value = "N";	
    else
    	document.pstmain.BACKORDER_ALLOWED.value = "Y";	

	document.pstmain.THUMBNAIL_REMOVE_FLAG.value = document.main.THUMBNAIL_REMOVE_FLAG.value;
	
    
                
    l_str = CheckElemSelection( document.main.STATUS, document.pstmain.STATUS, 'Advanced Shipping Notice (ASN) Status', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemSelection( document.main.NOMN_STATUS, document.pstmain.NOMN_STATUS, 'Item Status', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.ASN_NOMENCLATURE_ID, document.pstmain.ASN_NOMENCLATURE_ID, "Advanced Shipping Notice (ASN) Number", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemText( document.main.DESCRIPTION, document.pstmain.DESCRIPTION, "(*) Item Description", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    //l_str = CheckElemSelection( document.main.I_IMAGE_REQUIRED, document.pstmain.I_IMAGE_REQUIRED, 'Is an E-Store Thumbnail Image Required', false, '-null-');
    //if( l_str.length > 0)
    //{
    //    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
    //    g_bErrorInForm = true;
    //}
    l_str = CheckElemSelection( document.main.UNIT_OF_MEASURE, document.pstmain.UNIT_OF_MEASURE, '(*) Unit Of Measure Type', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.UOFM_QUANTITY, document.pstmain.UOFM_QUANTITY, "(*) Unit Of Measure Quantity", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemText( document.main.UOFM_DESCRIPTION, document.pstmain.UOFM_DESCRIPTION, "Unit Of Measure Description", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.LOW_WATER, document.pstmain.LOW_WATER, "Low Water Point", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.LEAD_TIME, document.pstmain.LEAD_TIME, "Re-Order Lead Time (Days)", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.IDEAL_MAX_QUANTITY, document.pstmain.IDEAL_MAX_QUANTITY, "Ideal Maximum Quantity", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.LENGTH, document.pstmain.LENGTH, "Length", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.WIDTH, document.pstmain.WIDTH, "Width", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.HEIGHT, document.pstmain.HEIGHT, "Height", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemInt( document.main.WEIGHT, document.pstmain.WEIGHT, "Weight", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemDate( document.main.REVIEW_FOR_SCRAP_DATE, document.pstmain.REVIEW_FOR_SCRAP_DATE, "Review for Scrap Date", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
	l_str = CheckElemDate( document.main.APPROVAL_KEEP_UNTIL, document.pstmain.APPROVAL_KEEP_UNTIL, "Management Approval to Keep Until", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemSelection( document.main.SKU_TYPE, document.pstmain.SKU_TYPE, 'Item Type', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemSelection( document.main.IPC_ITEM_TYPE, document.pstmain.IPC_ITEM_TYPE, 'IPC Item Type', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemSelection( document.main.STAKEHOLDER, document.pstmain.STAKEHOLDER, 'Stakeholder', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemSelection( document.main.BUSINESS_UNIT, document.pstmain.BUSINESS_UNIT, 'Business Unit', false, '-null-');
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    l_str = CheckElemText( document.main.OWNER, document.pstmain.OWNER, "(*) Owner (EDSNet ID)", false);
    if( l_str.length > 0)
    {
        g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\n';
        g_bErrorInForm = true;
    }
    if( document.main.REGULAR_FREQUENCY.checked)
        document.pstmain.REGULAR_FREQUENCY.value = "Y";
    else
        document.pstmain.REGULAR_FREQUENCY.value = "N";
    document.pstmain.COMMENTS.value = document.main.COMMENTS.value;
    
    document.pstmain.submit();
}
        
        
function moremainChecks( p_form, p_force)
{
    p_form = document.main;
    dalert( 'action_custom_asn_main_add_request:moreMainChecks');
    //if( p_force != null)
        //return '';

    /*document.main.LENGTH.value              = document.pstmain.LENGTH.value;
    document.main.WIDTH.value               = document.pstmain.WIDTH.value;
    document.main.HEIGHT.value              = document.pstmain.HEIGHT.value;
    document.main.WEIGHT.value              = document.pstmain.WEIGHT.value;
    document.main.DISPLAY_ON_WEB.value      = document.pstmain.DISPLAY_ON_WEB.value;
    
    document.main.STOCK_NUMBER.value        = document.pstmain.STOCK_NUMBER.value;
    document.main.STATUS.value              = document.pstmain.STATUS.value;
    document.main.ASN_NOMENCLATURE_ID.value = document.pstmain.ASN_NOMENCLATURE_ID.value;
    
    document.main.UNIT_OF_MEASURE.value     = document.pstmain.UNIT_OF_MEASURE.value;
    document.main.UOFM_QUANTITY.value       = document.pstmain.UOFM_QUANTITY.value;
    document.main.UOFM_DESCRIPTION.value    = document.pstmain.UOFM_DESCRIPTION.value;*/
    //if( p_form.BTN_PRESSED.value != 'cancel')
	//{
	    //if( ( document.main.PERSONALIZED_FLAG.checked ) &&		    
		//	(( !document.main.PRINTED_POD_FLAG.checked ) &&    	
		//    ( !document.main.DROPSHIP_FLAG.checked     ) ) )
	   // {
	       		//alert( 'For Personalized Items, You must select either POD Item or Dropship Item.');
	        	//return 'For Personalized Items, You must select either POD Item or Dropship Item.';
		//}
	//}
    
    if( p_form.BTN_PRESSED.value == 'send')
	{
    	if( ( !document.main.GM_STORE_FLAG.checked ) &&		    
			( !document.main.ACD_ESTORE_SKU.checked ) &&    	
		    ( !document.main.PUSH_ONLY_FLAG.checked     ) )
        {
       		confirm( 'You must select either DWD Store Item, ACD Store Item or Push Only Item.');
        	return 'Send Ignored';
		}	
		if(p_form.LEAD_TIME.value == null || p_form.LEAD_TIME.value == '' 
			|| parseInt(p_form.LEAD_TIME.value) == "NaN" || parseInt(p_form.LEAD_TIME.value) <= 0)
        {
        	alert( 'Please enter a positive number Re-Order Lead Time (Days).');
        	return 'Send Ignored';
		}
		if(p_form.BACKORDER_ALLOWED.value == null || p_form.BACKORDER_ALLOWED.value == '-null-' || trim(p_form.BACKORDER_ALLOWED.value) == '')
        {
        	alert( 'Please select Are Backorders Allowed?');
        	return 'Send Ignored';
		}
	}
    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';

    if(    (p_form.BTN_PRESSED.value == 'approve')
        && (!confirm( 'Are you sure you want to post this Advanced Shipping Notice (ASN)?')))
        return 'Approve Ignored';
    dalert("'"+ document.pstmain.action +"'");
    return '';
}
function setvalue(p_form)
{
	if (document.main.DISPLAY_THUMBNAIL_REMOVE_FLAG.checked){	
		document.main.THUMBNAIL_REMOVE_FLAG.value = 'Y';
		document.pstmain.THUMBNAIL_REMOVE_FLAG.value = 'Y';
	}	
	else {	
		document.main.THUMBNAIL_REMOVE_FLAG.value = 'N';
		document.pstmain.THUMBNAIL_REMOVE_FLAG.value = 'N';
	}	
	
	return true;	
}		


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
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;
wds_oracle_sp   l_sp2  = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page  l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku  = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode = l_page.getParameterString( "MODE");    
    String l_cache_name = "asn_first_page_old_query";

	Vector l_yes_no   = new Vector ();
    l_yes_no.add( (Object)new wds_ro_pair( "Y", "Yes"));
    l_yes_no.add( (Object)new wds_ro_pair( "N", "No"));

    //=========================================================================
    // Get the information neede to interpret the column values on the "UNIT
    // OF MEASURE" changes in ARCHGM:822
    //=========================================================================
    String l_is_acs      = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') from dual");
    String l_inv_analyst = l_page.session().getValue( "IS_INV_ANALYST");
    int    l_iExistCount = l_db.db().selectValueInt( "select count(*) from gem_nomenclature_open where stock_number = '" + l_sku + "' and client='1'");
    
    //=========================================================================
    // Resolve these to the boolean conditions
    //=========================================================================
    boolean l_bNotACS        = l_is_acs.equals( "N");
    boolean l_bACSRegular    = l_is_acs.equals( "Y") && l_inv_analyst.equals( "N");
    boolean l_bACSInvAnl     = l_inv_analyst.equals( "Y");
    boolean l_bNomnRecExists = (l_iExistCount > 0);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    
    //=============================================================================
    // Figure out if we want to show changes.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");
    if( l_page.isDebug()) l_out.println( "<h4>l_sku  " + l_sku  + "</h4>");    
    if( l_page.isDebug()) l_out.println( "<h4>l_mode " + l_mode + "</h4>");
    String l_show_changes = l_bNomnRecExists ? "Y" : "N";
    String l_show_buttons = "N";
    
    if( l_inv_analyst.equals( "Y"))
    {
        String l_status = l_db.db().selectValueString( "select status "
                                                     + "from asn_nomenclature "
                                                     + "where stock_number = '" + l_sku + "' "
                                                     + "and asn_type = 'N' "
                                                     );
        if( l_page.isDebug()) l_out.println( "<h4>CP3: l_status: " + l_status + "</h4>");
        if( l_status.equals( "S") || l_status.equals( "P"))
            l_show_buttons = "Y";
    }
    
    if( l_page.isDebug())
    {
        l_out.println( "<table class=\"table-dump\" cellspacing=\"0\">");
        l_out.println( "<tr><th>Variable</td><th>Value</th></tr>");
        l_out.println( "<tr><td>l_is_acs</td><td>"         + l_is_acs         + "</td></tr>");
        l_out.println( "<tr><td>l_inv_analyst</td><td>"    + l_inv_analyst    + "</td></tr>");
        l_out.println( "<tr><td>l_iExistCount/td><td>"     + l_iExistCount    + "</td></tr>");
        l_out.println( "<tr><td>l_bNotACS</td><td>"        + l_bNotACS        + "</td></tr>");
        l_out.println( "<tr><td>l_bACSRegular</td><td>"    + l_bACSRegular    + "</td></tr>");
        l_out.println( "<tr><td>l_bACSInvAnl</td><td>"     + l_bACSInvAnl     + "</td></tr>");
        l_out.println( "<tr><td>l_bNomnRecExists</td><td>" + l_bNomnRecExists + "</td></tr>");
        l_out.println( "<tr><td>l_show_changes</td><td>"   + l_show_changes   + "</td></tr>");
        l_out.println( "<tr><td>l_show_buttons</td><td>"   + l_show_buttons   + "</td></tr>");
        l_out.println( "</table>");
    }
    
    if( l_page.isDebug()) l_out.println( "<h4>CP4</h4>");
    l_page.session().addOrReplace( "ASN_CHANGES_SHOWN", l_show_changes);
    l_page.writeSession();
    //=============================================================================

    if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");

    //wds_form l_form = new wds_form (l_out, "f1", "action_custom_asn_estore_page_p.jsp");
    
    if( l_page.isDebug()) l_out.println( "<h4>CP6</h4>");
    wds_form l_form = new wds_form ( l_out, "main", "action_custom_asn_main_page_p.jsp");
    l_form.ShowChanges( l_show_changes.equals( "Y"));
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    //=========================================================================
    // Load the form with values.
    //=========================================================================
    wds_query l_new_data  = null;
    wds_query l_old_data  = null;

    if(    (l_mode.equals( "new"))
        && (l_page.parameterExists( "self"))
      )
    {
        wds_xml_query l_old_data_xml = l_page.session().getCachedQuery( l_cache_name);
        l_old_data = l_old_data_xml.get_wds_query();
    }
    else
    { 
        if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
        l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                                 , "frmASNMainPage.load_form"
                                 , 6);
                         l_sp.setString( l_sku);
                         l_sp.setString( l_mode);
        int l_iNewData = l_sp.setOutCursor();
        int l_iOldData = l_sp.setOutCursor();
        int l_iSQLCode = l_sp.setOutInt();
        int l_iSQLMsg  = l_sp.setOutString();
        
        if( l_page.isDebug()) l_sp.dump( l_out);
        l_sp.execute();
        
        int l_SQLCode    = l_sp.getOutInt( l_iSQLCode);
        String l_SQLMsg  = l_sp.getOutString( l_iSQLMsg);
        
        if( l_SQLCode != 0)
        {
            l_sp.closeStmt();
            throw new wds_form_exception( "** UNEXPECTED: frmASNMainPage.load_form fails with " + l_SQLCode + ": " + l_SQLMsg);
        }
        
        l_new_data = l_sp.getQuery( 0, 0, l_iNewData);
        l_old_data  = l_sp.getQuery( 0, 0, l_iOldData);

        l_sp.closeStmt();

        if( l_new_data.num_rows() != 1)
            throw new wds_form_exception ("**UNEXPECTED: frmASNMainPage.load_form needs 1 row for new values.");

        if( l_page.isDebug()) l_new_data.dump( l_out, "New Values");
    }
    
    if( l_page.isDebug()) l_old_data.dump(  l_out, "Old Values");
    if(    (l_new_data != null)
        && (l_new_data.num_rows() != 1))
        throw new wds_form_exception ("**UNEXPECTED: frmASNMainPage.load_form needs 1 row for old values.");
    
    if(    (l_mode.equals( "new"))
        && (!l_page.parameterExists( "self"))
      )
    {
        l_page.session().removeIfCachedQueryExists( l_cache_name);
        l_page.session().cacheQuery( l_cache_name, l_old_data);
        l_page.writeSession();
    }
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    String l_dep_val = "0";
    if( l_page.parameterExists( "self"))
        l_dep_val = l_page.getParameterString( "STAKEHOLDER");
    else if (!l_mode.equals( "new"))
        l_dep_val = l_new_data.col( 0, 26).getString();
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + ":" + l_dep_val + "</h4>");
    Vector l_image_required_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.image_required_lov",   l_mode);
    Vector l_status_lov          = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.mode_asn_status_lov", l_mode);
    Vector l_unit_of_measure_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.unit_of_measure_lov", l_mode);
    Vector l_sku_type_lov        = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.sku_type_lov",        l_mode); if( l_page.isDebug()) l_page.dump( l_out, "SKU Type",      l_sku_type_lov );
    Vector l_ipc_item_type_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.ipc_item_type_lov",   l_mode); if( l_page.isDebug()) l_page.dump( l_out, "IPC Item Type", l_ipc_item_type_lov );
    Vector l_stakeholder_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.stakeholder_lov",     l_mode);
    Vector l_business_unit_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.business_unit_lov",   l_dep_val);
    if( l_page.isDebug()) l_out.println( "<h4>frmASNMainPage.business_unit_lov(" + l_dep_val + ")</h4>");
    Vector l_nomn_status_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.nomn_status_lov",     l_mode);

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");
    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - Main Page</div>");
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");

    wds_element l_e = null;
    wds_element STOCK_NUMBER = null;
    wds_element STATUS = null;
    wds_element ASN_NOMENCLATURE_ID = null;
    wds_element UNIT_OF_MEASURE = null;
    wds_element UOFM_QUANTITY = null;
    wds_element UOFM_DESCRIPTION = null;
    wds_element LENGTH = null;
    wds_element WIDTH = null;
    wds_element HEIGHT = null;
    wds_element WEIGHT = null;
    wds_element DISPLAY_ON_WEB = null;
    wds_element THUMBNAIL_REMOVE_FLAG = null;
    wds_element LOW_WATER = null;
    
    l_form.add( STOCK_NUMBER = new wds_text(      l_form, true,  "Item Number",                                                      "STOCK_NUMBER",          "",            true,  20));
    l_form.add(       new wds_frm_separator ( l_form));
    
    l_form.add( l_e = new wds_checkbox(  l_form, false, "DWD Store Item","GM_STORE_FLAG","",false));
    l_e.setPopupHelpText( "Select this option if you want your item to be ordered via a pull order on the DWD Store - you will indicate \\'who can order\\' your item later in this setup process");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "ACDelco Store Item",                                               "ACD_ESTORE_SKU",         "",            false));
    l_e.setPopupHelpText( "Select this option if you want your item to be ordered via a pull order on the ACD Store - you will indicate \\'who can order\\' your item later in this setup process");    
    // ARCHGM 862
    //l_form.add( l_e = new wds_checkbox(  l_form, false, "Saturn E-Store Item",                                              "CONSUMER_STORE_FLAG",   "",            false));
    //l_e.setPopupHelpText( "Select this option if you want your item to be ordered via a pull order on the Saturn Publications Store - this is a public site for consumers to order materials and pay via credit card");
    //l_e.setHelpText( "http://saturn-publications.com");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Push Only Item",                                                   "PUSH_ONLY_FLAG",        "",            false));
    l_e.setPopupHelpText( "A Push item is an item you are sending &quot;pushing&quot; to a recipient group.  Select this option if you want to send an item to a recipient group but do not want the item to be orderable.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Printed / Print on Demand (POD) Item",                             "PRINTED_POD_FLAG",      "",            false));
    l_e.setPopupHelpText( "Select this option if you would like to print an item at the time it is ordered, or if you would like Archer Corporate Services to print a specified quantity and place it in inventory for order fulfillment.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Personalized Item",                             "PERSONALIZED_FLAG",      "",            false));
    l_e.setPopupHelpText( "Select this option if you would like to personalize an item at the time it is ordered, or if you would like Archer Corporate Services to print a specified quantity and place it in inventory for order fulfillment.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "E-Fulfillment Item",                                               "EFULFILLMENT_FLAG",     "",            false));
    l_e.setPopupHelpText( "Select this option if you would like this item to be available on one of the two eStores (DWD Store or saturn-publications.com) for the end user to download and save to their desktop or print on their desktop printer.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Dropship Item",                                                    "DROPSHIP_FLAG",         "",            false));
    l_e.setPopupHelpText( "Select this option if you would like Archer Corporate Services to take orders and  coordinate with another vendor who will actually ship the item.  Archer Corporate Services will create a process to verify that all orders are sent to the dropship vendor and the dropship vendor will in turn supply ACS will tracking information and billing information.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Autoship this item to new dealers?",                                                    "AUTOSHIP_FLAG",         "",            false));
    l_e.setPopupHelpText( "Select this option if you want your item to be automatically shipped to new dealerships.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Master Kit Item",                                                  "KIT_FLAG",              "",            false));
    l_e.setPopupHelpText( "Select this option if you would like the recipient to receive multiple items by ordering 1 item number.  If this option is chosen, the components will not be subassembled together.  If special assembly is required, create a push order creation to pre-assembled this kit and enter the kit number as a component.");
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Autoship this Item to an existing subscription?",                  "SUBSCRIPTION_ITEM",     "",            false));
    l_e.setPopupHelpText( "Select this option if the item you are creating will be shipped to an existing subscription list.  Using this option will eliminate the need to create a separate Push Order Creation.");
    l_form.add(       new wds_frm_separator ( l_form));
    l_form.add( STATUS = new wds_sel_query( l_form, true,  "Advanced Shipping Notice (ASN) Status",                            "STATUS",                "",            false,  l_status_lov));
    l_form.add(       new wds_sel_query( l_form, false, "Item Status",                                                      "NOMN_STATUS",           "",            false,  l_nomn_status_lov));
    l_form.add( ASN_NOMENCLATURE_ID = new wds_int(       l_form, true,  "Advanced Shipping Notice (ASN) Number",                            "ASN_NOMENCLATURE_ID",   "",            false,  12));
    l_form.add(       new wds_text(      l_form, false, "(*) Item Description",                                             "DESCRIPTION",           "",            false,  60));
	
    
    if(    (l_bNotACS)
        || (l_bACSRegular))
    {
        l_form.add( UNIT_OF_MEASURE = new wds_sel_query( l_form, l_bNomnRecExists, "(*) Unit Of Measure Type",                                           "UNIT_OF_MEASURE",       "",            false,  l_unit_of_measure_lov));
        l_e.setPopupHelpText( "Indicate the lowest shippable unit.  If you can only ship in a pack of 25, the unit of measure type should be pack and the unit of measure quantity should be 25.");
        l_form.add( UOFM_QUANTITY = new wds_int(       l_form, l_bNomnRecExists, "(*) Unit Of Measure Quantity",                                       "UOFM_QUANTITY",         "",            false,  12));
        l_e.setPopupHelpText( "Indicate the lowest shippable unit quantity.  If you can only ship in a pack of 25, the unit of measure type should be pack and the unit of measure quantity should be 25.");
        l_form.add( UOFM_DESCRIPTION = new wds_text(      l_form, true,             "Unit Of Measure Description",                                      "UOFM_DESCRIPTION",      "",            false,  40));
    }
    else if (l_bACSInvAnl)
    {
        l_form.add( UNIT_OF_MEASURE = new wds_sel_query( l_form, false,            "Unit Of Measure Type",                                             "UNIT_OF_MEASURE",       "",            false,  l_unit_of_measure_lov));
        l_e.setPopupHelpText( "Indicate the lowest shippable unit.  If you can only ship in a pack of 25, the unit of measure type should be pack and the unit of measure quantity should be 25.");
        l_form.add( UOFM_QUANTITY = new wds_int(       l_form, l_bNomnRecExists, "Unit Of Measure Quantity",                                         "UOFM_QUANTITY",         "",            false,  12));
        l_e.setPopupHelpText( "Indicate the lowest shippable unit quantity.  If you can only ship in a pack of 25, the unit of measure type should be pack and the unit of measure quantity should be 25.");
        l_form.add( UOFM_DESCRIPTION = new wds_text(      l_form, false,            "Unit Of Measure Description",                                      "UOFM_DESCRIPTION",      "",            false,  40));
    }
    else
        throw new wds_form_exception( "** UNEXPECTED, ASSERTION FAILED: Muse have l_bNotACS, l_bACSRegular or l_bACSInvAnl set to proceed");
        
    l_form.add( LOW_WATER =      new wds_int(       l_form, true, "Low Water Point",                                                  "LOW_WATER",             "0",            false, 12));
    l_form.add(       new wds_int(       l_form, false, "Re-Order Lead Time (Days)",                                        "LEAD_TIME",             "",            false, 12));
    l_form.add(       new wds_int(       l_form, false, "Ideal Maximum Quantity",                                           "IDEAL_MAX_QUANTITY",    "",            false, 12));
    l_form.add(       new wds_date(      l_form, false, "Review for Scrap Date",                                            "REVIEW_FOR_SCRAP_DATE", "",            false));
//Added by Shrinivas for job# 45239
    l_form.add(       new wds_date(      l_form, false, "Management Approval to Keep Until",                                            "APPROVAL_KEEP_UNTIL", "",            false));
//Ended by Shrinivas for job# 45239	
	l_form.add(       new wds_sel_query( l_form, false, "Are Backorders Allowed?", "BACKORDER_ALLOWED"                               , "", false, l_yes_no));

    l_form.add( l_e = new wds_sel_query( l_form, false, "Item Type",                                                        "SKU_TYPE",              "",            false,  l_sku_type_lov));
    //ARCHGM 862
    l_e.setPopupHelpText( "This field controls the search criteria for an item on the DWD Store in terms of ITEM TYPE");
    String l_sku_type_val = "";
    if( l_page.parameterExists( "self")) { l_sku_type_val = l_page.getParameterString( "SKU_TYPE");	l_page.Debug( "sku_type_val (self): " + l_sku_type_val ); }
    else if (!l_mode.equals( "new"))	 { l_sku_type_val = l_new_data.col( 0, 24).getString();	l_page.Debug( "sku_type_val (form): " + l_sku_type_val ); }
    l_e.setVal(l_sku_type_val);
                
    l_form.add( l_e = new wds_sel_query( l_form, false, "IPC Item Type",                                                    "IPC_ITEM_TYPE",         "",            false,  l_ipc_item_type_lov));
    String l_ipc_item_type_val = "";
    if( l_page.parameterExists( "self")) { l_ipc_item_type_val = l_page.getParameterString( "IPC_ITEM_TYPE"); l_page.Debug( "ipc_item_type_val (self): " + l_ipc_item_type_val ); }
    else if (!l_mode.equals( "new"))	 { l_ipc_item_type_val = l_new_data.col( 0, 25).getString();		  l_page.Debug( "ipc_item_type_val (form): " + l_ipc_item_type_val ); }
    l_e.setVal(l_ipc_item_type_val);
         
    l_form.add( l_e = new wds_sel_query( l_form, false, "Stakeholder",                                                      "STAKEHOLDER",           "",            false,  l_stakeholder_lov));
	String l_onChange = " onChange=\"document.pst" 
                      + l_form.form_name() 
                      + ".action = "
  					  + "'action_custom_asn_main_page.jsp?self=Y'; dalert('x2');"
                      + "document.pst"+ l_form.form_name() +".encoding='application/x-www-form-urlencoded';"
                      + "submitToSelf(document.pstmain, true); dalert('x3');\" "
					  ;
	l_e.setMoreAttrib( l_onChange );
    l_form.add(       new wds_sel_query( l_form, false, "Business Unit",                                                    "BUSINESS_UNIT",         "",            false,  l_business_unit_lov));
    
    l_form.add( l_e = new wds_srch_text( l_form, false, "(*) Owner (EDSNet ID)",                                              "OWNER",                 "",            false,  20
                                       , "552"
                                       , "1017"
                                       , ""
                                       , "OWNER->BUSINESS_PARTNER"
                                       ));
    l_e.setPopupHelpText( "Indicate the EDSNet ID of the owner of this item.  This must be a GM Corporate individual.");
    l_e.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
    
    l_form.add(       new wds_frm_separator ( l_form));
    //l_form.add( new wds_sel_query( l_form, false, "Is an E-Store Thumbnail Image Required",                                 "i_image_required",        "",          false,  l_image_required_lov));
    l_form.add( new wds_frm_txt(   l_form, "If thumbnail is not provided, Archer will photograph the item when it is received and charge your cost center."));
    l_form.add( new wds_file(      l_form, false, "Image File (JPG only)",                                                             "image_file_name",       "",            false,  50, 255));
    l_form.add(       new wds_frm_separator ( l_form));
    
    l_form.add( l_e = new wds_checkbox(  l_form, false, "Is this Item part of a recurring shipment (a potential subscription)", "REGULAR_FREQUENCY",     "", false));
    l_e.setPopupHelpText( "Check this box if this item is currently NOT set up as a subscription but is sent on a monthly, quarterly or any other regular basis.  This will be used to determine if this item should be set up as a subscription.  If so, this will elimiate your need to create an additional push order for distribution.");
    l_form.add(       new wds_textarea(  l_form, false, "Comments to the Archer Inventory Analyst",                         "COMMENTS",              "", false, 1000, 5, 60, "Soft"));
    
    //=========================================================================
    // New Fields
    //=========================================================================
    if( l_inv_analyst.equals( "Y")) // l_show_buttons.equals( "Y"))
    {
        l_form.add( LENGTH = new wds_float(     l_form, false, "Length",                                                           "LENGTH",                "",            false,  10));
        l_form.add( WIDTH  = new wds_float(     l_form, false, "Width",                                                            "WIDTH",                 "",            false,  10));
        l_form.add( HEIGHT = new wds_float(     l_form, false, "Height",                                                           "HEIGHT",                "",            false,  10));
        l_form.add( WEIGHT = new wds_float(     l_form, false, "Weight",                                                           "WEIGHT",                "",            false,  10));
    }
    else
    {
        l_form.add( LENGTH = new wds_hidden( l_form, "LENGTH", ""));
        l_form.add( WIDTH  = new wds_hidden( l_form, "WIDTH", ""));
        l_form.add( HEIGHT = new wds_hidden( l_form, "HEIGHT", ""));
        l_form.add( WEIGHT = new wds_hidden( l_form, "WEIGHT", ""));
    }
    if( l_inv_analyst.equals( "Y")) {
        l_form.add( DISPLAY_ON_WEB = new wds_checkbox(  l_form, false, "Display On Web",                                                   "DISPLAY_ON_WEB",        "",            false));
    }
    else {
        l_form.add( DISPLAY_ON_WEB = new wds_hidden( l_form, "DISPLAY_ON_WEB", "N"));
    }      	
		
  		
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");
    if( l_page.parameterExists( "self"))
        l_form.load_request( request, l_old_data);
    else // if( !l_mode.equals( "new")) // Do no matter what.  The defaults are now comming through this.
        l_form.load_new_old_vector( l_out, l_new_data, l_old_data);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 8: " + l_now.elapsed() + "</h4>");

    
    l_form.addButton( "save_exit", "Save / Exit", "", "");
    l_form.addButton( "save",      "Next Page >",   "", "");
    
    if( !l_mode.equals( "edit"))
    	l_form.addButton( "send",      "Send",        "", "");

    if( l_show_buttons.equals( "Y"))
        l_form.addButton( "approve",   "Approve",     "", "");
    
    if( l_show_buttons.equals( "Y"))
    {
        l_form.addButton( "hold",      "Hold",          "", "");
    }

    l_form.addButton( "cancel",    "Cancel / Exit", "", "", "document."+ l_form.form_name() +".encoding='application/x-www-form-urlencoded'; if( setButtonPresses( '"+ l_form.form_name() +"', 'BTN_PRESSED', 'cancel')) process"+ l_form.form_name() +"( this);");
    
       

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 9: " + l_now.elapsed() + "</h4>");
    
    
    l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
    l_form.form_header();
    
    //=====================================================================
    // Get the form values
    //=====================================================================
    l_out.println( "<table cellspacing=\"0\"><tr><td>");
        l_form.render_table();
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 12: " + l_now.elapsed() + "</h4>");
    
    
    l_out.println( "<input type=\"hidden\" name=\"STOCK_NUMBER\" value=\""+ STOCK_NUMBER.val() +"\">");
    l_out.println( "<input type=\"hidden\" name=\"STATUS\" value=\""+ STATUS.val() +"\">");
    l_out.println( "<input type=\"hidden\" name=\"LOW_WATER\" value=\""+LOW_WATER.val()+"\">");
    l_out.println( "<input type=\"hidden\" name=\"ASN_NOMENCLATURE_ID\" value=\""+ ASN_NOMENCLATURE_ID.val() +"\">");
    
    if( !l_inv_analyst.equals( "Y")) {
        l_out.println( "<input type=\"hidden\" name=\"LENGTH\" value=\""+ LENGTH.val() +"\">");
        l_out.println( "<input type=\"hidden\" name=\"WIDTH\" value=\""+ WIDTH.val() +"\">");
        l_out.println( "<input type=\"hidden\" name=\"HEIGHT\" value=\""+ HEIGHT.val() +"\">");
        l_out.println( "<input type=\"hidden\" name=\"WEIGHT\" value=\""+ WEIGHT.val() +"\">");
        l_out.println( "<input type=\"hidden\" name=\"DISPLAY_ON_WEB\" value=\""+ DISPLAY_ON_WEB.val() +"\">");
        
    }
    
    if(    (l_bNotACS)
        || (l_bACSRegular))
    {
        if(l_bNomnRecExists)
            l_out.println( "<input type=\"hidden\" name=\"UNIT_OF_MEASURE\" value=\""+ UNIT_OF_MEASURE.val() +"\">");
        if(l_bNomnRecExists)
            l_out.println( "<input type=\"hidden\" name=\"UOFM_QUANTITY\" value=\""+ UOFM_QUANTITY.val() +"\">");
        l_out.println( "<input type=\"hidden\" name=\"UOFM_DESCRIPTION\" value=\""+ UOFM_DESCRIPTION.val() +"\">");
    }
    else if (l_bACSInvAnl)
    {
        if(l_bNomnRecExists)
            l_out.println( "<input type=\"hidden\" name=\"UOFM_QUANTITY\" value=\""+ UOFM_QUANTITY.val() +"\">");
    }
	
	
    l_form.add(       new wds_hidden( l_form, "MODE", l_mode));
    l_out.println( "<input type=\"hidden\" name=\"MODE\"          value=\"" + l_mode + "\">");
    l_form.add(       new wds_hidden( l_form, wds_form.f_button_field, "submit"));
    l_out.println( "<input type=\"hidden\" name=\"" + wds_form.f_button_field + "\" value=\"submit\">");
    
    

    l_form.add( THUMBNAIL_REMOVE_FLAG = new wds_hidden( l_form, "THUMBNAIL_REMOVE_FLAG", ""));    
    String l_thumbnail_remove_flag_val = "N";    
    if( l_page.parameterExists( "self")) { l_thumbnail_remove_flag_val = l_page.getParameterString( "THUMBNAIL_REMOVE_FLAG"); l_page.Debug( "l_thumbnail_remove_flag_val (self): " + l_thumbnail_remove_flag_val ); }        
    THUMBNAIL_REMOVE_FLAG.setVal(l_thumbnail_remove_flag_val);
    
    l_out.println( "<input type=\"hidden\" name=\"THUMBNAIL_REMOVE_FLAG\" value=\""+ THUMBNAIL_REMOVE_FLAG.val() +"\">");
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 13: " + l_now.elapsed() + "</h4>");
    //l_form.render_all();
    
    //ARCHGM 862 since move Saturn E-Store Item, each field need to - 1
    l_out.println( "</td><td valign=\"top\">");
        if( l_new_data != null)
        if( l_new_data.col( 0, 37).isNotNull())
        {
            if( l_page.isDebug()) l_out.println( "<h4>l_new_data.col( 0, 37): " + l_new_data.col( 0, 37).getString() + "</h4>");
            String l_id_and_file_name = l_new_data.col( 0, 37).getString();
            if( l_new_data.col( 0, 29).isNotNull())
                l_id_and_file_name = l_new_data.col( 0, 29).getString();
            if( l_page.isDebug()) l_out.println( "<h4>l_id_and_file_name: " + l_id_and_file_name + "</h4>");
            Vector l_parts = wds_utils.split( l_id_and_file_name, "|");
            // DAE ARCHGM:799
            if( l_parts.size() != 2)
                throw new wds_form_exception ("**UNEXPECTED: nomn_image_name in cursor frmASNMainPage.load_form does not return image_id|image_name.");
            String l_ext = wds_utils.rightMost( (String)l_parts.get( 1), ".");
            if(    (!l_ext.toUpperCase().equals( "JPG"))
                && (!l_ext.toUpperCase().equals( "GIF"))
                && (!l_ext.toUpperCase().equals( "PDF")))
                throw new wds_form_exception ("**UNEXPECTED: nomn_image_name must have GIF, JPG or PDF extension.  Right now its " + l_ext.toUpperCase());
            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10: " + l_now.elapsed() + "</h4>");
            
            String l_file_name = ( l_new_data.col( 0, 29).isNull()
                                 ? l_db.properties().asn_upload_url()
                                 : l_db.properties().nomn_upload_url()
                                 )
                               + File.separator
                               + (String)l_parts.get( 0)
                               + "."
                               + wds_utils.rightMost( (String)l_parts.get( 1), ".") // ".jpg" // DAE ARCHGM:799
                               ;
            String l_file_path = ( l_new_data.col( 0, 29).isNull()
                                 ? l_db.properties().asn_upload_dir()
                                 : l_db.properties().nomn_upload_dir()
                                 )
                               + File.separator
                               + (String)l_parts.get( 0)
                               + "."
                               + wds_utils.rightMost( (String)l_parts.get( 1), ".") // ".jpg" // DAE ARCHGM:799
                               ;
            String l_status    = (l_new_data.col( 0, 39).getString().equals("Y")
            					 ? "Image is Pending Approval"
            					 : ""
            					 );	 
            					   
            String l_output    = (THUMBNAIL_REMOVE_FLAG.val().equals("Y")
            					 ? "<input  type=\"checkbox\" name=\"DISPLAY_THUMBNAIL_REMOVE_FLAG\" checked value=\""+THUMBNAIL_REMOVE_FLAG.val()+"\" onclick=\"setvalue(this);\">"
            					 : "<input  type=\"checkbox\" name=\"DISPLAY_THUMBNAIL_REMOVE_FLAG\" value=\""+THUMBNAIL_REMOVE_FLAG.val()+"\" onclick=\"setvalue(this);\">"
            					 );	             
            if( l_page.isDebug()) l_out.println( "<h4>l_file_name: " + l_file_name + "</h4>");
            if( l_page.isDebug()) l_out.println( "<h4>l_file_path: " + l_file_path + "</h4>");
            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11: " + l_now.elapsed() + "</h4>");
            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11.4: " + l_new_data.col( 0, 39).getString() + "</h4>");
            if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11.5: " + l_status + "</h4>");
            File l_chkFile = new File (l_file_path);
            if( l_chkFile.exists())
            {
                if( l_ext.toUpperCase().equals( "PDF"))
                    l_out.println( "<h5>Cannot Display PDF File Image</h5>");
                else
                {
                    l_out.println(
                    			   "<div class=\"estore-cell-pic\">"
                                 + "<img src=\"" + l_file_name +"?x="+Math.random()+ "\">"
                                 + "</div>"
                                 + "<div class=\"estore-cell-pic-text\">"
                                 + (String)l_parts.get( 1)
                               //+ "<br/>"
                               //+ l_file_name 
                                 + "</div>"
                                 + "<br/>"
								 + "<div class=\"estore-cell-pic-text\">"
								 + "Remove Image:"
								 + l_output
								 + "<img src=\"images/help.gif\" border=\"0\" alt=\"Select this option if you want to delete the image.\">"
								 + "</div>"	                                                                                       
                                 + "<div class=\"estore-cell-pic-text\">"
								 + "<span class=\"old-changed-values-text\">"+l_status+"</span>"
                                 + "</div>"                                 
                                 );					
                }                 
            }
            else
                l_out.println( "<h5>No Image Available</h5>");
        }
    l_out.println( "</td></tr></table>");
    
    l_out.println( "<div class=\"extra-form-instructions\">(*) Marks Required Fields needed for Sending this ASN item.</div>");
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 14: " + l_now.elapsed() + "</h4>");
    
    if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");    
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());
    
    if( l_page.isDebug())
    {
        l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
                                  , "frmASNInitPage.asn_report"
                                  , 16);
        l_sp2.setString( l_sku);                 // 01
        int l_iFirstCur = l_sp2.setOutCursor();  // 02
                          l_sp2.setOutCursor();  // 03
                          l_sp2.setOutCursor();  // 04
                          l_sp2.setOutCursor();  // 05
                          l_sp2.setOutCursor();  // 06
                          l_sp2.setOutCursor();  // 07
                          l_sp2.setOutCursor();  // 08
                          l_sp2.setOutCursor();  // 09
                          l_sp2.setOutCursor();  // 10
                          l_sp2.setOutCursor();  // 11
                          l_sp2.setOutCursor();  // 12
                          l_sp2.setOutCursor();  // 13
                          l_sp2.setOutCursor();  // 14
        int l_iSQLCode =  l_sp2.setOutInt();     // 15
        int l_iSQLMsg  =  l_sp2.setOutString();  // 16
    
        l_sp2.dump( l_out, "frmASNInitPage.asn_report");
        l_sp2.execute();
        
        l_out.println( "<h4>CP10: " + l_iFirstCur + "</h4>");
        int l_SQLCode = l_sp2.getOutInt( l_iSQLCode);
        l_out.println( "<h4>CP11</h4>");
        String l_SQLMsg = l_sp2.getOutString( l_iSQLMsg);
        l_out.println( "<h4>CP12</h4>");
        
        if( l_SQLCode == 0)
        {
            l_out.println( "<h4>CP13</h4>");
            l_out.println( "<h4>BEGIN ASN DUMP</h4>");
            for( int i = 2; i <= 14; ++i)
            {
                //l_out.println( "<h4>CP14</h4>");
                wds_query l_qry = l_sp2.getQuery( 0, 0, i);
                
                //if(    (i == 4)
                //    || (i == 5)
                //    || (i == 7)
                //    || (i == 9)
                //    || (i == 11)
                //    || (i == 12))
                //    l_qry = new wds_query( 2, 0, l_qry);
                
                l_qry.dump( l_out, "l_c" + i);
            }
            l_out.println( "<h4>END ASN DUMP</h4>");
        }
        else
        {
            l_out.println( "<h4>SQL Returns (" + l_SQLCode + ":" + l_SQLMsg + ")</h4>");
        }
    }
    l_form.form_footer();
    l_form.client_js();
    l_form.post_form();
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
