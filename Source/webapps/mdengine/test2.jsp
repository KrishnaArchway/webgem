<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moref1Checks( p_form)
{
    dalert( 'Moref1Checks');

    //var i         = 0;
    //var l_c1      = 'V_BPG_';
    //var l_c2      = 'V_STATUS_';
    var l_err     = '';
    //var l_iErrNum = 1;
    //for( i = 0; i < p_form.length; ++i)
    //{
    //    dalert( 'Moref1Checks iter: ' + i);
    //    var l_elem = p_form.elements[ i];
    //    dalert( 'Moref1Checks l_elem.name: ' + l_elem.name);
    //    if(    (l_elem.name.length > l_c1.length)
    //        && (l_elem.name.substring( 0, l_c1.length) == l_c1)
    //      )
    //    {
    //        var l_strNum = l_elem.name.substring( l_c1.length, l_elem.name.length);
    //        dalert( 'Moref1Checks check: ' + l_strNum);
    //        var l_dst_name = l_c2 + l_strNum;
    //        dalert( 'Moref1Checks cmp: ' + l_dst_name);
    //        if(    (    (l_elem.value == '<%= wds_form.f_null_option %>')
    //                 && (p_form[ l_dst_name].value != '<%= wds_form.f_null_option %>'))
    //            || (    (l_elem.value != '<%= wds_form.f_null_option %>')
    //                 && (p_form[ l_dst_name].value != '<%= wds_form.f_null_option %>')))
    //        {
    //            if( l_iErrNum != 1)
    //                l_err += '\r\n';
    //            l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', both the '
    //                   + '"Business Partner Group" and the "Status" must '
    //                   + ' either be set, or blank.');
    //            dalert( 'Moref1Checks err so far:\r\n\r\n' + l_err);
    //        }
    //    }
    //        
    //}
    return l_err;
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
mde_screen      l_scrn = null;
String          l_mode = "edit"; // "new" or anlything else.  Example: "notnew";
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    String l_sku = l_page.getParameterString( "SKU");
    if( l_page.parameterExists( "MODE"))
        l_mode = l_page.getParameterString( "MODE"); // "new" or anlything else....not new
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");    

    //=============================================================================
    // Create the form
    //=============================================================================
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_asn_estore_page_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    wds_form l_form = l_multi_form.push_form( "f1");
        
    if( l_page.isDebug()) l_out.println( "<h3>CP1</h3>");

    Vector l_image_required_lov   = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.image_required_lov",   l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_image_required_lov", l_image_required_lov);
    Vector l_reserve_for_push_lov = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.reserve_for_push_lov", l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_reserve_for_push_lov", l_reserve_for_push_lov);
    Vector l_division_lov         = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.division_lov",         l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_division_lov", l_division_lov);
    Vector l_department_lov       = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.department_lov",       l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_department_lov", l_department_lov);
    Vector l_who_can_order_lov    = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.who_can_order_lov",    l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_who_can_order_lov", l_who_can_order_lov);
    Vector l_vehicle_lov          = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.vehicle_lov",          l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_vehicle_lov", l_vehicle_lov);
    Vector l_model_year_lov       = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.model_year_lov",       l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_model_year_lov", l_model_year_lov);
    Vector l_bp_category_id_lov   = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.bp_category_id_lov",   l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_bp_category_id_lov", l_bp_category_id_lov);
    Vector l_status_lov           = wds_oracle_sp.get_dd( l_db.get_base_connection(), "frmASNEstorePage.status_lov",           l_mode);
    if( l_page.isDebug()) l_page.dump( l_out, "l_status_lov", l_status_lov);
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    l_multi_form.add( new wds_text(      l_form, true,  "SKU Number",                                 "stock_number",        l_sku, false, 20));
    l_multi_form.add( new wds_textarea(  l_form, false, "SKU E-Store Description",                    "e_store_description", "", false, 1000, 10, 50, "Soft"));
    l_multi_form.add( new wds_sel_query( l_form, false, "Is an E-Store Thumbnail Image Required",     "image_required",      "", true,  l_image_required_lov));
    l_multi_form.add( new wds_frm_txt(   l_form, "If thumbnail image is required but not available, Archer will photograph the item when it is received."));
    l_multi_form.add( new wds_text(      l_form, false, "Image File",                                 "image_file_name",     "", false, 50, 255));
    l_multi_form.add( new wds_sel_query( l_form, false, "Reserve For Push before Loading on E-Store", "reserve_for_push",    "", true,  l_reserve_for_push_lov));
    l_multi_form.add( new wds_sel_query( l_form, false, "Division",                                   "division",            "", false, l_division_lov));
    l_multi_form.add( new wds_sel_query( l_form, false, "Department",                                 "department",          "", false, l_department_lov));
    l_multi_form.add( new wds_int      ( l_form, false, "Default Order Minimum for the E-store",      "order_min_qty",       "", false, 12));
    l_multi_form.add( new wds_int      ( l_form, false, "Default Order Maximum for the E-store",      "order_max_qty",       "", false, 12));
    l_multi_form.add( new wds_cb_values( l_form, false, "Who can order this item - Choose all that apply",  "who_can_order", "", false, l_who_can_order_lov));
    l_multi_form.add( new wds_sel_query( l_form, false, "Vehicle",                                    "vehicle",             "", false, l_vehicle_lov));
    l_multi_form.add( new wds_sel_query( l_form, false, "Year",                                       "model_year",          "", false, l_model_year_lov));

    wds_query l_load_value = wds_oracle_sp.get_2str_matrix( l_db.get_base_connection(), "frmASNEstorePage.load_form", l_sku, l_mode);
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");    
    if( l_page.isDebug()) l_load_value.dump( l_out);
    if( l_load_value.num_rows() != 1)
        throw new wds_form_exception ("**UNEXPECTED: frmASNEstorePage.load_form does not return exactly one row.  It returns " + l_load_value.num_rows() + " instead.");

    //if( !l_mode.equals( "new"))
    l_form.load_values( l_load_value);

    l_multi_form.render_all();

    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");

    //=====================================================================        
    // Now the matric form
    // Set up initial query matrix to load.
    //=====================================================================        
    wds_form l_form2 = l_multi_form.push_form( "f2");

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
    //if( l_page.isDebug()) l_out.println( "<h1>" + l_form2.form_name() + "</h1>");
    if( l_page.isDebug()) l_out.println( "<h3>CP7</h3>");
    Vector l_columns = new Vector ();
    l_columns.add( "V_BPG_");      // 0
    l_columns.add( "V_MINOQ_");    // 1
    l_columns.add( "V_MAXOQ_");    // 2
    l_columns.add( "V_STATUS_");   // 3
    
    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    wds_query l_matrix_query = wds_oracle_sp.get_2str_matrix( l_db.get_base_connection(), "frmASNEstorePage.load_matrix_rows", l_sku, l_mode);
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");    
    if( l_page.isDebug()) l_matrix_query.dump( l_out);
    if( l_columns.size() != l_matrix_query.num_cols())
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_kit_page.jsp: Matrix returns more columns then columns defined");
    if( l_matrix_query.num_rows() <= 0)
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_kit_page.jsp: Matrix shooud return at least one row per category.");

    if( l_page.isDebug()) l_out.println( "<h3>CP8</h3>");
    for( int l_idx = 0; l_idx < l_matrix_query.num_rows(); ++l_idx)
    {
        l_multi_form.add( new wds_sel_query( l_form2, true,  "Business Partner Group",   ((String)l_columns.get( 0)) + l_idx,  "",  false, l_bp_category_id_lov));
        l_multi_form.add( new wds_int      ( l_form2, false, "Min Order Qty",            ((String)l_columns.get( 1)) + l_idx,  "",  false, 12));
        l_multi_form.add( new wds_int      ( l_form2, false, "Max Order Qty",            ((String)l_columns.get( 2)) + l_idx,  "",  false, 12));
        if( l_mode.equals( "edit"))
            l_multi_form.add( new wds_sel_query( l_form2, false, "Status",               ((String)l_columns.get( 3)) + l_idx,  "",  false, l_status_lov));
        else
            l_multi_form.add( new wds_hidden(    l_form2, "Status", ""));
    }

    if( l_page.isDebug()) l_out.println( "<h3>CP9</h3>");
    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        
    l_form2.load_grid_values( l_matrix_query);        

    if( l_page.isDebug()) l_out.println( "<h3>CP10</h3>");
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");
    l_multi_form.render_all( l_matrix_query, l_columns.size()); //  l_load_value, l_columns.size());
    l_out.println( "</div>");
    l_out.println( "</td></tr></table>");

    if( l_page.isDebug()) l_out.println( "<h3>CP11</h3>");
    //=====================================================================
    // A little trick here to HIDE the main form which has no form elements
    //=====================================================================
    // Now, make the main submit button.
  //l_main_form.addButton( "prev_page",  "< Prev. Page",     "", "");
  //l_main_form.addButton( "next_page",  "Next Page >",      "", "");
    l_main_form.addButton( "save",       "Next Page >",      "", "");
  //l_main_form.addButton( "close",      "Exit",             "", "");
    l_main_form.addButton( "send",       "Send",             "", "");
  //l_main_form.addButton( "not_estore", "Not E-store Item", "", "");

    l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit"));
    l_main_form.add( new wds_hidden( l_main_form, "mode", l_mode));
    l_main_form.setSubmitButtonText( "Click Here to Submit Distribution");
    l_main_form.m_table_class = "form-table-hide";
    l_multi_form.render_main();
    if( l_page.isDebug()) l_out.println( "<h3>CP12</h3>");

    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());
        
    l_page.bottom();
    l_out.add_skin();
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
%>
<jsp:include page="action_custom_exception_handling.jsp" flush="true" />
<%
finally
{
    if( l_db != null)
        l_db.close();
}
%>
