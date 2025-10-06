<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    var l_errs = new Array ();
    dalert( 'moreMainChecks Called p_force: ' + ( p_force == null
                                                ? 'null'
                                                : ( p_force == true
                                                  ? 'true'
                                                  : 'false')));

    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '   - \r\n')
          : '';
}
-->
</script>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out   = new mde_skinstream (out);
mde_custom_page l_db    = null;
wds_oracle_sp   l_sp    = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Retrieve the page data via wds_oracle_sp object access to stored procedure
    //=========================================================================
    //l_sp = new wds_oracle_sp ( l_db.get_base_connection()
    //                         , "frmAOLSKUNotification.form_page"
    //                         , 6);
    //
    //l_sp.setString( l_page.getParameterString( "CLIENT"));
    //String l_stock_number = l_page.getParameterString( "STOCK_NUMBER");
    //l_sp.setString( l_stock_number);
    //l_sp.setString( l_page.getParameterString( "DIRECT_TO_STORE"));
    //
    //int l_iIdxCur  = l_sp.setOutCursor();
    //int l_iIdxCode = l_sp.setOutInt();
    //int l_iIdxErrm = l_sp.setOutString();
    //
    //l_sp.execute();
    //if( l_page.isDebug()) l_sp.dump( l_out);
    //
    //if( l_sp.getOutInt( l_iIdxCode) != 0)
    //    throw new wds_form_exception( "** UNEXPECTED DATABASE ERROR: " + l_sp.getOutString( l_iIdxErrm));
    //
    //wds_query l_form_info = l_sp.getQuery(); // Load retrieved data into l_form_info.
    //
    //if( l_page.isDebug()) l_form_info.dump( l_out);
    //if( l_page.isDebug()) l_out.println( "<h1>" + l_form_info.col( 0, "X").getString() + "</h1>");
    
    
    //=========================================================================
    // Get the Vectors we need to display this wds_form object.
    //=========================================================================
    //String l_partner = l_page.getPageString( "PARTNER_ID", l_form_info, "0");
    //if( l_page.isDebug()) l_out.println( "<h3>l_partner: " + l_partner + "</h3>");
    //
    //String l_direct_to_store = l_page.getParameterString( "DIRECT_TO_STORE");
    //if( l_page.isDebug()) l_out.println( "<h3>DIRECT_TO_STORE: " + l_direct_to_store + "</h3>");
    //String l_dropship_flag   = l_page.getPageString( "DROPSHIP_FLAG", l_form_info, "N");
    //if( l_page.isDebug()) l_out.println( "<h3>DROPSHIP_FLAG: " + l_dropship_flag + "</h3>");
    //String l_nomenclature_id = l_page.getPageString( "NOMENCLATURE_ID", l_form_info, "");
    //if( l_page.isDebug()) l_out.println( "<h3>NOMENCLATURE_ID: " + l_nomenclature_id + "</h3>");
    
    String l_carrier = "0";
    if( l_page.parameterExists( "self"))
        l_carrier = l_page.getParameterString( "CARRIER");    

    if( l_page.isDebug()) l_out.println( "<h4>l_carrier: " + l_carrier + "</h4>");
    
    //=========================================================================
    // Get the Vectors
    //=========================================================================
    Vector l_partner_lov  = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLInactiveShipment.partner_lov");
    Vector l_states_lov   = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLOrder.states_lov");
    Vector l_carrier_lov  = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLSKUNotification.carrier_lov");
    Vector l_shipment_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLSKUNotification.shipment_lov", l_carrier);

    //=========================================================================
    // Create the main form.
    //=========================================================================
    String l_onChange2 = "onChange=\"dalert('xb1'); "
                       + "document.pstmain.action = 'action_custom_aol_manual_order.jsp?self=Y'; "
                       + "dalert('xb2'); "
  					   + "processmain(document.main, false); "
                       + "dalert('xb3'); "
                       + "\""
					   ;
    wds_sel_query l_e = null;
    wds_form l_form = new wds_form (l_out, "main", "action_custom_aol_po_notification_send.jsp");
    
    if( l_page.isDebug()) l_out.print( "<h3>CP0c</h3>");

    //=========================================================================
    // Partner
    //=========================================================================
    l_form.add( l_e = new wds_sel_query( l_form
                                       , false
                                       , "Partner"
                                       , "partner_id"
                                       , ""
                                       , true
                                       , l_partner_lov));

    //=====================================================================
    // State
    //=====================================================================
    l_form.add(       new wds_sel_query( l_form, false, "State",            "state_id",     "",      false, l_states_lov));

    //=====================================================================
    // Carrier
    //=====================================================================
    l_form.add( l_e = new wds_sel_query( l_form, false, "Carrier",          "carrier",   "", true,  l_carrier_lov));
    l_e.setMoreAttrib( l_onChange2);

    //=====================================================================
    // Shipment Type
    //=====================================================================
    l_form.add(       new wds_sel_query( l_form, false, "Shipment Type",    "shipment_type",   "", true,  l_shipment_lov));
    
    //=====================================================================
    // Detailer / Store
    //=====================================================================
    Vector l_dtlstr_lov = new Vector ();
    l_dtlstr_lov.add( new wds_ro_pair( "STORE",    "STORE"));
    l_dtlstr_lov.add( new wds_ro_pair( "DETAILER", "DETAILER"));
    l_form.add(       new wds_sel_query( l_form, false, "Detailer / Store", "detailer_store", "", true, l_dtlstr_lov));

    //=====================================================================
    // Sort By
    //=====================================================================
    Vector l_sort_lov = new Vector ();
    l_sort_lov.add( new wds_ro_pair( "RANKING", "RANKING"));
    l_sort_lov.add( new wds_ro_pair( "STORE",   "STORE"));
    l_sort_lov.add( new wds_ro_pair( "STATE",   "STATE"));
    l_form.add(       new wds_sel_query( l_form, false, "Sort By",          "sort_by", "", true, l_sort_lov));

    //=========================================================================
    // In Store Date
    //=========================================================================
    l_form.add(       new wds_date(      l_form, false, "In Store Date",    "in_store_date", "", true));
    
    //=========================================================================
    // Hidden Variables
    //=========================================================================
    
    //=========================================================================
    // Load Form
    //=========================================================================
    if( l_page.parameterExists( "self"))
        l_form.load_request( request);
    
    //=========================================================================
    // Render Form
    //=========================================================================

    l_form.addExtraResetButton();
    l_form.addButton( "submit" , "Create Order", "", "");
    l_form.addButton( "exit"   , "Back",         "", "", "location.href = 'action_custom_aol_po_notification.jsp'");
    
    l_form.render_all();
    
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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
