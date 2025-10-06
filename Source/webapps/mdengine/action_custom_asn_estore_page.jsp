<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moremainChecks( p_form)
{
    p_form = document.pstmain;

    //dalert( 'action_custom_asn_kit_page:moreMainChecks');

    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';

    var g_ErrorString = chkMatrixFinal( p_form);

    //=========================================================================
    // The Combo Box has a hidden variable in the pst form.  Move it back to
    // the main becuase we have to use that because it is a multiform.
    //=========================================================================
    if( g_ErrorString.length > 0)
        alert( g_ErrorString);
    else
    {
        /*document.main.DIVISION.value = document.pstmain.MS_DIVISION.value;
        dalert( 'Set ' + document.pstmain.MS_DIVISION.value + ' : ' + document.main.DIVISION.value);
        document.main.DEPARTMENT.value = document.pstmain.MS_DEPARTMENT.value;
        dalert( 'Set ' + document.pstmain.MS_DEPARTMENT.value + ' : ' + document.main.DEPARTMENT.value);
        document.main.VEHICLE.value = document.pstmain.MS_VEHICLE.value;
        dalert( 'Set ' + document.pstmain.MS_VEHICLE.value + ' : ' + document.main.VEHICLE.value);
        document.main.MODEL_YEAR.value = document.pstmain.MS_MODEL_YEAR.value;
        dalert( 'Set ' + document.pstmain.MS_MODEL_YEAR.value + ' : ' + document.main.MODEL_YEAR.value);
        document.main.DWD_CATALOG.value = document.pstmain.MS_DWD_CATALOG.value;
        dalert( 'Set ' + document.pstmain.MS_DWD_CATALOG.value + ' : ' + document.main.DWD_CATALOG.value);
        document.main.CONSUMER_LOV.value = document.pstmain.MS_CONSUMER_LOV.value;
        dalert( 'Set ' + document.pstmain.MS_CONSUMER_LOV.value + ' : ' + document.main.CONSUMER_LOV.value);
        document.main.WHO_CAN_ORDER.value = document.pstmain.MS_WHO_CAN_ORDER.value;
        dalert( 'Set ' + document.pstmain.MS_WHO_CAN_ORDER.value + ' : ' + document.main.WHO_CAN_ORDER.value);*/
    }
    //dalert( 'action_custom_asn_kit_page:moreMainChecks: leave');
    return g_ErrorString;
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
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String  l_sku  = l_page.getParameterString( "STOCK_NUMBER");
    String  l_mode = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - E-Store Page</div>");

    //=============================================================================
    // Create the form
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    wds_form l_form = new wds_form (l_out, "main", "action_custom_asn_estore_page_p.jsp");
    l_form.ShowChanges( l_show_changes.equals( "Y"));

    if( l_page.isDebug()) l_out.println( "<h3>CP1</h3>");

    if( l_page.isDebug()) l_out.println( "<h3>CP1a</h3>");
    Vector l_reserve_for_push_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.reserve_for_push_lov", l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1b</h3>");
    Vector l_division_lov         = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.division_lov",         l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1c</h3>");
    Vector l_department_lov       = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.department_lov",       l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1d</h3>");
    Vector l_who_can_order_lov    = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.who_can_order_lov",    l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1e</h3>");
    Vector l_vehicle_lov          = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.vehicle_lov",          l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1f</h3>");
    Vector l_model_year_lov       = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.model_year_lov",       l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1g</h3>");
    Vector l_bp_category_id_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.bp_category_id_lov",   l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1h</h3>");
    Vector l_status_lov           = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.status_lov",           l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1i</h3>");
    Vector l_dwd_catalog_lov      = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.dwd_catalog_lov",      l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1j</h3>");
    Vector l_consumer_lov         = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.consumer_lov",         l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP1k</h3>");
    Vector l_asn_line_lov         = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.asn_line_lov",         l_mode);    
    if( l_page.isDebug()) l_out.println( "<h3>CP1l</h3>");
    Vector l_asn_bus_support_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.asn_bus_support_lov",  l_mode);    
	
	/*Added by Shrinivas for PDS 101413 on 04/25/2012*/
	if( l_page.isDebug()) l_out.println( "<h3>CP12</h3>");
    Vector l_asn_dwd_search_type_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.asn_dwd_search_type_lov",  l_mode); 
	if( l_page.isDebug()) l_out.println( "<h3>CP13</h3>");
    Vector l_asn_business_unit_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEstorePage.asn_business_unit_lov",  l_mode); 
	/*Ends*/
	
	if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
	
	String strDefaultSearchtype = "";
	for( int i = 0; i < l_asn_dwd_search_type_lov.size(); ++i)
    {
       wds_ro_pair l_pair = (wds_ro_pair)l_asn_dwd_search_type_lov.get( i);
	   if(l_pair.second().equals("Parts & Service"))
		   strDefaultSearchtype = l_pair.first();
    }


    if( l_page.isDebug())
    {
        l_page.dump( l_out, "l_reserve_for_push_lov", l_reserve_for_push_lov);
        l_page.dump( l_out, "l_division_lov",         l_division_lov);
        l_page.dump( l_out, "l_department_lov",       l_department_lov);
        l_page.dump( l_out, "l_who_can_order_lov",    l_who_can_order_lov);
        l_page.dump( l_out, "l_vehicle_lov",          l_vehicle_lov);
        l_page.dump( l_out, "l_model_year_lov",       l_model_year_lov);
        l_page.dump( l_out, "l_bp_category_id_lov",   l_bp_category_id_lov);
        l_page.dump( l_out, "l_status_lov",           l_status_lov);
        l_page.dump( l_out, "l_asn_line_lov",         l_asn_line_lov );
        l_page.dump( l_out, "l_asn_bus_support_lov",  l_asn_bus_support_lov );
/*Added by Shrinivas for PDS 101413 on 04/25/2012*/
        l_page.dump( l_out, "l_asn_dwd_search_type_lov",  l_asn_dwd_search_type_lov );
        l_page.dump( l_out, "l_asn_business_unit_lov",  l_asn_business_unit_lov );
/*Ends*/
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Create the top form for SKU data.
    //=====================================================================
    int l_iMultSize = 6;
    wds_element e = null;
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    l_form.add( new wds_text(      l_form, true,  "Item Number",                                     "dummy1",              l_sku, false, 20));
  //l_form.add( new wds_text(      l_form, true,  "Item Number",                                     "stock_number",        l_sku, false, 20));
    //wds_element l_estore = null;
    l_form.add( new wds_textarea(  l_form, false,  "E-Store Item Description",                       "e_store_description", "", false, 1000, 10, 50, "Soft"));
	l_form.add( new wds_frm_txt( l_form, "For \"Select all that apply\": Use Ctrl key to select multiple records.<br/>Use Shift key to select a block of records together."));    
    //l_form.add( new wds_sel_query( l_form, false, "Is an E-Store Thumbnail Image Required",          "image_required",      "", false,  l_image_required_lov));
    //l_form.add( new wds_frm_txt(   l_form, "If thumbnail is required but not provided, Archer will photograph the item when it is received and charge your cost center."));
    //l_form.add( new wds_file(      l_form, false, "Image File",                                      "image_file_name",     "", false,  50, 255));
    //l_form.add( new wds_sel_query( l_form, false, "Reserve For Push before Loading on E-Store",      "reserve_for_push",    "", false,  l_reserve_for_push_lov));
    l_form.add( new wds_date(      l_form, false, "Date to load to E-Store",                         "web_active_date",      "",false));    
    l_form.add( e = new wds_sel_query( l_form, false, "(*) Who can order this item - Choose all that apply", "ms_who_can_order",    "", false,  l_who_can_order_lov, l_iMultSize, false));
    //ARCHGM 862
    e.setPopupHelpText( "This field controls the business partner categories that can order this item.  Choose all that apply.  Please note, you can control order limits by utilizing the table listed below.");
    e.setWidgetText( "Select all that apply");    




    l_form.add( new wds_frm_txt( l_form, "DWD e-Store Specific Fields"));    
    //ARCHGM 862    
    //l_form.add( e = new wds_sel_query( l_form, false, "Where to show on the DWD store - Division", "ms_division", "", false,  l_division_lov, l_iMultSize, false));

	/*Added by Shrinivas for PDS 101413 on 04/25/2012*/
	l_form.add(	e = new wds_radio ( l_form, false, "How to Search on the DWD store", "ms_search_type", "", false,l_asn_dwd_search_type_lov, false));
	e.setPopupHelpText("This field controls the search criteria for an item on the DWD Store items in terms of Type. Please select (1) Type.");
   /*Ends */




	
	l_form.add(   e = new wds_sel_query( l_form, false, "Where to show on the DWD store - Division","ms_division", "", false,  l_division_lov));    
    e.setPopupHelpText( "This field controls the search criteria for an item on the DWD Store items in terms of DIVISION.  This is a search field only.  This does not control who can order or have access to the item.  Please select (1) Division.");
    //e.setWidgetText( "Select all that apply");
    //ARCHGM 862    
    //l_form.add( e = new wds_sel_query( l_form, false, "Where to show on the DWD store - Department", "ms_department", "", false,  l_department_lov, l_iMultSize, false));
    //e.setWidgetText( "Select all that apply");

    l_form.add( e = new wds_sel_query( l_form, false, "Where to show on the DWD store - Vehicle", "ms_vehicle",          "", false,  l_vehicle_lov, l_iMultSize, false));
    //ARCHGM 862
    e.setPopupHelpText( "This field controls the search criteria for an item on the DWD Store in terms of the Vehicle Brand.  Please select all of the vehicles this SKU SPECIFICALLY address.  If your item is not associated with a specific vehicle (i.e. generic communication piece), please select NO SPECIFIC VEHICLE.  If the vehicle does not appear on this list, please contact 866.700.0001.");
    e.setWidgetText( "Select all that apply");
    l_form.add( e = new wds_sel_query( l_form, false, "Where to show on the DWD store - Year", "ms_model_year",       "", false,  l_model_year_lov, l_iMultSize, false));
    //ARCHGM 862
    e.setPopupHelpText( "This field controls the search criteria for an item on the DWD Store in terms of Model Year.  Please select all of the model years this SKU Specifically addresses.  If your item is not associated with a specific model year (i.e. generic POP items), please select NO SPECIFIC MODEL YEAR.  If the model year does not appear on this list, please contact 866.700.0001.");
    e.setWidgetText( "Select all that apply");
   
	//ARCHGM 862    
    //l_form.add( e = new wds_sel_query( l_form, false, "Where to show in the DWD store catalog",          "ms_dwd_catalog",      "", false,  l_dwd_catalog_lov, l_iMultSize, false));
    //e.setWidgetText( "Select all that apply");
    //l_form.add( e = new wds_sel_query( l_form, false, "Where to show in the Saturn E-store catalog",     "ms_consumer_lov",     "", false,  l_consumer_lov, l_iMultSize, false));
    //e.setWidgetText( "Select all that apply");
   // l_form.add( new wds_frm_txt( l_form, "ACD e-Store Specific Fields")); 
    l_form.add( new wds_frm_txt( l_form, "ACD and/or DWD e-Store Specific Fields")); 
    
	/*Added by Shrinivas on 5/4/2012 for PDS 101413 on 04/25/2012*/
	l_form.add(   e = new wds_sel_query( l_form, false, "Where to show on ACD store - Business Unit","ms_business_unit", "", false,  l_asn_business_unit_lov));    
    e.setPopupHelpText( "This field controls the search criteria for an item on the DWD Store items in terms of Business Unit.  This is a search field only.  This does not control who can order or have access to the item.  Please select (1) Division.");
	/*Ends*/

    l_form.add( e = new wds_sel_query( l_form, false, "Where to show on ACD store - Product Line", "ms_asn_line",    "", false,  l_asn_line_lov, l_iMultSize, false));    
    e.setPopupHelpText( "This field controls the search criteria for an item on the ACD Store in terms of Product Line.  Please select all of the product lines the SKU specifically addresses.  If your item is not associated with a specific product line, please leave this field blank.  If a product line you need does not appear on this list, please contact 866.700.0001.");
    e.setWidgetText( "Select all that apply");      
    
    l_form.add( e = new wds_sel_query( l_form, false, "Where to show on ACD store - Misc. Business Support", "ms_asn_bus_support",    "", false,  l_asn_bus_support_lov, l_iMultSize, false));    
    e.setPopupHelpText( "This field controls the search criteria for an item on the ACD Store in terms of Misc. Business Support.  Please select all of the business support categories the SKU specifically addresses.  If your item is not associated with a specific category, please leave this field blank.  If a business support category you need does not appear on this list, please contact 866.700.0001.");
    e.setWidgetText( "Select all that apply");          
       
    l_form.add( new wds_frm_txt( l_form, "Order Limits"));    
    l_form.add( new wds_int      ( l_form, false, "Default Order Minimum for the E-store",           "order_min_qty",       "", false,  12));
    //ARCHGM 862
    l_form.add( new wds_int      ( l_form, false, "(*) Default Order Maximum for the E-store",           "order_max_qty",       "", false,  12));
    l_form.add( e = new wds_checkbox(  l_form, false, "Block Over Limit Orders",                         "hard_over_limit",     "", false));
    l_form.add( e = new wds_checkbox(  l_form, false, "Business Unit Owners are Order Limit Exempt",     "owner_limit_exempt",     "", false));
    e.setHelpText( "Clicking this box will allow all owners in your business unit to access an unlimited quantity of your item.");
    
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Get the form values
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");

        if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
        l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                                 , "frmASNEstorePage.load_form"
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
            throw new wds_form_exception( "** UNEXPECTED: frmASNEstorePage.load_form fails with " + l_SQLCode + ": " + l_SQLMsg);
        }
        
        wds_query l_load_form = l_sp.getQuery( 0, 0, l_iNewData);
        if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
        wds_query l_old_data  = l_sp.getQuery( 0, 0, l_iOldData);
        if( l_page.isDebug()) l_out.println( "<h3>CP5k</h3>");

        l_sp.closeStmt();
        if( l_page.isDebug()) l_out.println( "<h3>CP5l</h3>");

        if(    (l_load_form.num_rows() > 1)
            || (l_load_form.num_rows() > 1))
            throw new wds_form_exception ("**UNEXPECTED: frmASNEstorePage.load_form needs 1 row for both old and new values.");

        if( l_page.isDebug()) l_load_form.dump( l_out, "New Values");
        if( l_page.isDebug()) l_old_data.dump(  l_out, "Old Values");

    //l_form.load_values( l_load_form);
    
    //l_old_data.col( 0, 0).changeValue( "1");
    //l_old_data.col( 0, 1).changeValue( "2");
    //l_old_data.col( 0, 2).changeValue( "5");
    //l_old_data.col( 0, 3).changeValue( "5");
    //l_old_data.col( 0, 4).changeValue( "5");
    //l_old_data.col( 0, 5).changeValue( "5");
    //l_old_data.col( 0, 6).changeValue( "5");
    //l_old_data.col( 0, 7).changeValue( "5");

	l_form.load_new_old_vector( l_out, l_load_form, l_old_data);

    //l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
    l_form.form_header();
    //l_out.println( "<table cellspacing=\"0\"><tr><td>");
        l_form.render_table();
    /*l_out.println( "</td><td valign=\"top\">");
        if( l_load_form.col( 0, 3).isNotNull())
        {
            String l_id_and_file_name = l_load_form.col( 0, 3).getString();
            if( l_load_form.col( 0, 14).isNotNull())
                l_id_and_file_name = l_load_form.col( 0, 14).getString();

            Vector l_parts = wds_utils.split( l_id_and_file_name, "|");
            // DAE ARCHGM:799
            if( l_parts.size() != 2)
                throw new wds_form_exception ("**UNEXPECTED: image_name in cursor frmAOLCategoryMaint frmASNEstorePage.load_form does not return image_id|image_name.");
            String l_ext = wds_utils.rightMost( (String)l_parts.get( 1), ".");
            if(    (!l_ext.toUpperCase().equals( "JPG"))
                && (!l_ext.toUpperCase().equals( "GIF")))
                throw new wds_form_exception ("**UNEXPECTED: image_name must have GIF or JPG extension.  Right now its " + l_ext.toUpperCase());
                        
            String l_file_name = ( l_load_form.col( 0, 14).isNull()
                                 ? l_db.properties().asn_upload_url()
                                 : l_db.properties().nomn_upload_url()
                                 )
                               + File.separator
                               + (String)l_parts.get( 0)
                               + "."
                               + wds_utils.rightMost( (String)l_parts.get( 1), ".") // ".jpg" // DAE ARCHGM:799
                               ;
            String l_file_path = ( l_load_form.col( 0, 14).isNull()
                                 ? l_db.properties().asn_upload_dir()
                                 : l_db.properties().nomn_upload_dir()
                                 )
                               + File.separator
                               + (String)l_parts.get( 0)
                               + "."
                               + wds_utils.rightMost( (String)l_parts.get( 1), ".") // ".jpg" // DAE ARCHGM:799
                               ;
            if( l_page.isDebug()) l_out.println( "<h4>l_file_name: " + l_file_name + "</h4>");
            if( l_page.isDebug()) l_out.println( "<h4>l_file_path: " + l_file_path + "</h4>");
            File l_chkFile = new File (l_file_path);
            if( l_chkFile.exists())
            {
                l_out.println( "<div class=\"estore-cell-pic\">"
                             + "<img src=\"" + l_file_name + "\">"
                             + "</div>"
                             + "<div class=\"estore-cell-pic-text\">"
                             + (String)l_parts.get( 1)
                           //+ "<br/>"
                           //+ l_file_name 
                             + "</div>"
                             );
            }
            else
                l_out.println( "<h5>No Image Available</h5>");
        }
    l_out.println( "</td></tr></table>");*/


	

    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 9: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Bottom section title
    //=====================================================================
    l_out.println( "<div class=\"screen-description\">Exception Limits Management:</div>");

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
    //if( l_page.isDebug()) l_out.println( "<h1>" + l_form.form_name() + "</h1>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h3>CP7</h3>");
    Vector l_columns = new Vector ();
    l_columns.add( "V_BPG_");      // 0
    l_columns.add( "V_MINOQ_");    // 1
    l_columns.add( "V_MAXOQ_");    // 2
    l_columns.add( "V_DEL_");    // 3
    l_columns.add( "V_STATUS_");   // 4

    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11: " + l_now.elapsed() + "</h4>");

    //wds_query l_combined_qry = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNEstorePage.load_matrix_rows", l_sku, l_mode);
    //if( l_page.isDebug()) l_combined_qry.dump( l_out, "l_combined_qry");
    //wds_query l_new_matrix = new wds_query( 2, 0, l_combined_qry);
    //if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    //wds_query l_old_matrix = new wds_query( 2, 1, l_combined_qry);
    //if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
                              , "frmASNEstorePage.load_matrix_rows"
                              , 6);
                     l_sp2.setString( l_sku);        
                     l_sp2.setString( l_mode);        
    int l_iNewCur  = l_sp2.setOutCursor();
    int l_iOldCur  = l_sp2.setOutCursor();
    int l_iIdxCode = l_sp2.setOutInt();
    int l_iIdxErrm = l_sp2.setOutString();

    if( l_page.isDebug()) l_sp2.dump( l_out);
    l_sp2.execute();
        
    if( l_sp2.getOutInt( l_iIdxCode) != 0)
        throw new wds_matrix_exception( "** SQL ERROR: (" + l_sp2.getOutInt( l_iIdxCode) + "): " + l_sp2.getOutString( l_iIdxErrm));

    wds_query l_new_matrix = l_sp2.getQuery( 0, 0, l_iNewCur);
    if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    wds_query l_old_matrix = l_sp2.getQuery( 0, 0, l_iOldCur);
    if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    if( l_columns.size() != l_new_matrix.num_cols())
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_estore_page.jsp: Matrix returns more columns then columns defined");
    if( l_new_matrix.num_rows() <= 0)
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_estore_page.jsp: Matrix should return at least one row per category.");

    //=========================================================================
    // Compare every column in the matrix except for column 5 (start numbering
    // cols from zero)
    //=========================================================================
    if(    (l_show_changes.equals( "Y"))
        && (!l_new_matrix.compare( l_old_matrix, wds_utils.YNVector( "0", l_new_matrix.num_cols()))))
            l_out.println( "<div class=\"old-changed-values-text\">Values Changed!</div>");
    //=========================================================================
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 13: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h3>CP8</h3>");
    Vector l_bpg = new Vector ();
    Vector l_mnq = new Vector ();
    Vector l_mxq = new Vector ();
    Vector l_sts = new Vector ();
    Vector l_del = new Vector ();
    
    wds_stream l_extra_js = new wds_sstream ();
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        wds_element l_e = new wds_sel_query( l_form, true,  "Business Partner Group",   ((String)l_columns.get( 0)) + l_idx
                                           ,  l_new_matrix.col( l_idx, 0).getString(),  false, l_bp_category_id_lov);
        l_form.add( l_e);
        l_bpg.add( l_e);
        
        String l_c2 = ((String)l_columns.get( 1)) + l_idx;
        String l_c3 = ((String)l_columns.get( 2)) + l_idx;
        String l_c4 = ((String)l_columns.get( 3)) + l_idx;
        String l_c5 = ((String)l_columns.get( 4)) + l_idx;

        //=====================================================================
        // Min Order Qty
        //=====================================================================
        l_e             = new wds_int      ( l_form, false, "Min Order Qty",            l_c2
                                           ,  l_new_matrix.col( l_idx, 1).getString(),  false, 12);
        l_form.add( l_e);
        l_mnq.add( l_e);
        //if( !l_new_matrix.col( l_idx, 1).getString().equals( l_old_matrix.col( l_idx, 1).getNullableString()))
        //    l_e.setChangeMsg( l_e.decodeValue( l_old_matrix.col( l_idx, 1).getString()));

        //=====================================================================
        // Max Order Qty
        //=====================================================================
        l_e             = new wds_int      ( l_form, false, "Max Order Qty",            l_c3
                                           ,  l_new_matrix.col( l_idx, 2).getString(),  false, 12);
        l_form.add( l_e);
        l_mxq.add( l_e);
        //if( !l_new_matrix.col( l_idx, 2).getString().equals( l_old_matrix.col( l_idx, 2).getNullableString()))
        //    l_e.setChangeMsg( l_e.decodeValue( l_old_matrix.col( l_idx, 2).getString()));

        if( l_mode.equals( "edit"))
            l_e = new wds_sel_query( l_form, false, "Status",               l_c5
                                   ,  l_new_matrix.col( l_idx, 4).getString(),  false, l_status_lov);
        else
            l_e = new wds_hidden(    l_form, l_c5, "?");

        l_form.add( l_e);
        l_sts.add( l_e);
        
	    l_e = new wds_checkbox (l_form, false, "Remove", l_c4, "", false);
	    l_form.add( l_e);
        l_del.add( l_e);
	    
	
        l_extra_js.println( "if(    (    (p_form.MODE.value != 'edit')");
        l_extra_js.println( "         && (    (    (p_form." + l_c2 + ".value == '')");
        l_extra_js.println( "                   || (p_form." + l_c3 + ".value == '')");
        l_extra_js.println( "                 )");
        l_extra_js.println( "              && (    (p_form." + l_c2 + ".value != '')");
        l_extra_js.println( "                   || (p_form." + l_c3 + ".value != '')");
        l_extra_js.println( "                 )");
        l_extra_js.println( "            )");
        l_extra_js.println( "       )");
        l_extra_js.println( "    || (    (p_form.MODE.value == 'edit')");
        l_extra_js.println( "         && (    (    (p_form." + l_c2 + ".value == '')");
        l_extra_js.println( "                   || (p_form." + l_c3 + ".value == '')");
        l_extra_js.println( "                   || (p_form." + l_c5 + ".value == '" + wds_form.f_null_option + "')");
        l_extra_js.println( "                 )");
        l_extra_js.println( "              && (    (p_form." + l_c2 + ".value != '')");
        l_extra_js.println( "                   || (p_form." + l_c3 + ".value != '')");
        l_extra_js.println( "                   || (p_form." + l_c5 + ".value != '" + wds_form.f_null_option + "')");
        l_extra_js.println( "                 )");
        l_extra_js.println( "            )");
        l_extra_js.println( "       )");
        l_extra_js.println( "  )");
        l_extra_js.println( "{");
        l_extra_js.println( "    g_ErrorString += '* For row ' + (" + l_idx + " + 1) + ', Either '");
        l_extra_js.println( "           + 'all or none of the values have to be set.'");
        l_extra_js.println( "           + '\\r\\n';");
      //l_extra_js.println( "    g_bErrorInForm = true;\n");
        l_extra_js.println( "}");
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 14: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Top of the matrix
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP10</h3>");
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");

    l_out.println( "<span class=\"form-matrix\">");
    l_out.println( "<table cellspacing=\"0\">");
    l_out.println( "<tr>");
    l_out.println( "<th>Business Partner Group</th>");
    l_out.println( "<th>Min Order Qty</th>");
    l_out.println( "<th>Max Order Qty</th>");
    l_out.println( "<th>Remove</th>");
    if( l_mode.equals( "edit"))
        l_out.println( "<th>Status</th>");
    l_out.println( "</tr>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 15: " + l_now.elapsed() + "</h4>");
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        l_out.println( "<tr>");

            l_out.println( "<td>");
                ((wds_element)l_bpg.get( l_idx)).render();
                l_form.add(       new wds_hidden(    l_form, ((wds_element)l_bpg.get( l_idx)).name(), ((wds_element)l_bpg.get( l_idx)).val()));
                /*l_out.println( "<input type=\"hidden\" "
                             +  " name=\"" + ((wds_element)l_bpg.get( l_idx)).name() + "\" "
                             + "value=\"" + ((wds_element)l_bpg.get( l_idx)).val() + "\"/>"
                             );*/
            l_out.println( "</td>");

            l_out.println( "<td>");
                ((wds_element)l_mnq.get( l_idx)).render();
                //((wds_element)l_mnq.get( l_idx)).renderChangeMsg();
            l_out.println( "</td>");

            l_out.println( "<td>");
                ((wds_element)l_mxq.get( l_idx)).render();
                //((wds_element)l_mxq.get( l_idx)).renderChangeMsg();
            l_out.println( "</td>");

            if( l_mode.equals( "edit"))
            {
                l_out.println( "<td>");
                    ((wds_element)l_sts.get( l_idx)).render();
                l_out.println( "</td>");
            }
            else
                l_form.add(       new wds_hidden(    l_form, ((wds_element)l_sts.get( l_idx)).name(), ((wds_element)l_sts.get( l_idx)).val()));
                /*l_out.println( "<input type=\"hidden\" "
                             +  " name=\"" + ((wds_element)l_sts.get( l_idx)).name() + "\" "
                             + "value=\"" + ((wds_element)l_sts.get( l_idx)).val() + "\"/>"
                             );*/
            l_out.println( "<td>");
                ((wds_element)l_del.get( l_idx)).render();
            l_out.println( "</td>");

        l_out.println( "</tr>");
    }
    l_out.println( "</table>");
    l_out.println( "</span>");

    l_out.println( "</div>");
    l_out.println( "</td></tr></table><br/>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 16: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // From Buttons
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP11</h3>");

    l_form.addButton( "save_exit", "Save / Exit", ""
                                                , ""
                                                , "if( confirm( 'Do you want to save?\\r\\n\\r\\n- Clicking OK will save and exit\\r\\n- Clicking Cancel will exit without saving')) "
                                                + "{ if( setButtonPresses( '" + l_form.form_name() + "'"
                                                                      + ", '" + wds_form.f_button_field + "'"
                                                                      + ", 'save_exit')) "
                                                      + "process" + l_form.form_name() + "(this); "
                                                + "} "
                                                + "else "
                                                + "{ "
                                                + " location.href = 'action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + " return false; "
                                                + "} "
                                                );
    l_form.addButton( "save",       "Next Page >",      "", "");
    if( !l_mode.equals( "edit"))
    l_form.addButton( "send",       "Send",             "", "");
    l_form.addButton( "exit",      "Cancel/ Exit",        "action_custom_asn_cancel_exit.jsp"
                                                , ""
                                                , 
                                                  // "if( confirm('Are you sure you want to exit without saving?')) "
                                                  // + 
                                                  "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + "return false; "
                                                  );    

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 17: " + l_now.elapsed() + "</h4>");
    l_form.add(       new wds_hidden(    l_form, wds_form.f_button_field, "submit"));
    l_form.add(       new wds_hidden(    l_form, "STOCK_NUMBER", l_sku));
    l_form.add(       new wds_hidden(    l_form, "MODE", l_mode));
    l_form.add(       new wds_hidden(    l_form, "WHO_CAN_ORDER", ""));
    l_form.add(       new wds_hidden(    l_form, "DIVISION", ""));
    l_form.add(       new wds_hidden(    l_form, "DEPARTMENT", ""));
    l_form.add(       new wds_hidden(    l_form, "VEHICLE", ""));
    l_form.add(       new wds_hidden(    l_form, "MODEL_YEAR", ""));
    l_form.add(       new wds_hidden(    l_form, "DWD_CATALOG", ""));
    l_form.add(       new wds_hidden(    l_form, "CONSUMER_LOV", ""));
    
    /*l_out.println( "<input type=\"hidden\" name=\"" + wds_form.f_button_field + "\" value=\"submit\">");
    l_out.println( "<input type=\"hidden\" name=\"STOCK_NUMBER\" value=\"" + l_sku + "\">");
    l_out.println( "<input type=\"hidden\" name=\"MODE\" value=\"" + l_mode + "\">");
    l_out.println( "<input type=\"hidden\" name=\"E_STORE_DESCRIPTION\" value=\"" + l_estore.val() + "\">");
    
    l_out.println( "<input type=\"hidden\" name=\"WHO_CAN_ORDER\" value=\"\">");
    l_out.println( "<input type=\"hidden\" name=\"DIVISION\"      value=\"\">");
    l_out.println( "<input type=\"hidden\" name=\"DEPARTMENT\"    value=\"\">");
    l_out.println( "<input type=\"hidden\" name=\"VEHICLE\"       value=\"\">");
    l_out.println( "<input type=\"hidden\" name=\"MODEL_YEAR\"    value=\"\">");
    l_out.println( "<input type=\"hidden\" name=\"DWD_CATALOG\"   value=\"\">");
    l_out.println( "<input type=\"hidden\" name=\"CONSUMER_LOV\"  value=\"\">");*/

    l_form.m_table_class = "form-table-hide";

    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");
    l_form.form_footer();
    l_out.println( "<script language=\"JavaScript\">");
    l_out.println( "function chkMatrixFinal( p_form)");
    l_out.println( "{");
    l_out.println( "    var g_ErrorString = '';");
    l_out.println( "    //dalert( 'chkMatrixFinal: begin');");
    l_out.println( l_extra_js.str());
    l_out.println( "    //dalert( 'chkMatrixFinal: end');");
    l_out.println( "    return g_ErrorString;");
    l_out.println( "}");
    l_out.println( "</script>");
  //l_form.m_extra_js = l_extra_js.str();
    l_form.client_js();
    l_form.post_form();
    l_out.println( "<div class=\"extra-form-instructions\">(*) Marks Required Fields needed for Sending this ASN item.</div>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 18: " + l_now.elapsed() + "</h4>");

    if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");

    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());


	/*l_out.println("<script>");
		l_out.println("var f = document.main.elements;");
		l_out.println("var a = false;");
		l_out.println("for (var i = f.length - 1; i > -1; --i)");
		l_out.println("{");
		l_out.println("	if(f[i].name == 'MS_SEARCH_TYPE' && f[i].checked)");
		l_out.println("		a = true;");
		l_out.println("}");
		l_out.println("if(!a)");
		l_out.println("	document.main.MS_SEARCH_TYPE[0].checked=true;");
		l_out.println("	alert(a);");
	l_out.println("</script>");
*/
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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
