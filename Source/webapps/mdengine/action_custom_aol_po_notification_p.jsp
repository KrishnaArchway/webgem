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

    if(    (p_form.DS_STOCK_NUMBER != null)
        && (p_form.AS_STOCK_NUMBER != null)
        && (p_form.DS_STOCK_NUMBER.value == p_form.AS_STOCK_NUMBER.value))
        l_errs.push( 'The "Archway Stock Number" and the "Drop Ship Stock Number" cannot be the same.');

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
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmAOLSKUNotification.form_page"
                             , 6);
    
    l_sp.setString( l_page.getParameterString( "CLIENT"));
    String l_stock_number = l_page.getParameterString( "STOCK_NUMBER");
    l_sp.setString( l_stock_number);
    l_sp.setString( l_page.getParameterString( "DIRECT_TO_STORE"));
    
    int l_iIdxCur  = l_sp.setOutCursor();
    int l_iIdxCode = l_sp.setOutInt();
    int l_iIdxErrm = l_sp.setOutString();
    
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    
    if( l_sp.getOutInt( l_iIdxCode) != 0)
        throw new wds_form_exception( "** UNEXPECTED DATABASE ERROR: " + l_sp.getOutString( l_iIdxErrm));
    
    wds_query l_form_info = l_sp.getQuery(); // Load retrieved data into l_form_info.
    
    if( l_page.isDebug()) l_form_info.dump( l_out);
    if( l_page.isDebug()) l_out.println( "<h1>" + l_form_info.col( 0, "X").getString() + "</h1>");
    
    
    //=========================================================================
    // Get the Vectors we need to display this wds_form object.
    //=========================================================================
    String l_partner = l_page.getPageString( "PARTNER_ID", l_form_info, "0");
    if( l_page.isDebug()) l_out.println( "<h3>l_partner: " + l_partner + "</h3>");
    
    String l_direct_to_store = l_page.getParameterString( "DIRECT_TO_STORE");
    if( l_page.isDebug()) l_out.println( "<h3>DIRECT_TO_STORE: " + l_direct_to_store + "</h3>");
    String l_dropship_flag   = l_page.getPageString( "DROPSHIP_FLAG", l_form_info, "N");
    if( l_page.isDebug()) l_out.println( "<h3>DROPSHIP_FLAG: " + l_dropship_flag + "</h3>");
    String l_nomenclature_id = l_page.getPageString( "NOMENCLATURE_ID", l_form_info, "");
    if( l_page.isDebug()) l_out.println( "<h3>NOMENCLATURE_ID: " + l_nomenclature_id + "</h3>");
    
        
    Vector l_partner_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLInactiveShipment.partner_lov");
    Vector l_profile_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLSKUNotification.profile_lov", l_partner);
    
    if( l_page.isDebug())
    {
        l_page.dump( l_out, "Partners", l_partner_lov);
        l_page.dump( l_out, "Profiles", l_profile_lov);
    }
    
    //=========================================================================
    // Create the main form.
    //=========================================================================
    String l_onChange1 = "onChange=\"dalert('xa1'); "
                       + "this.value = this.value.toUpperCase(); "
                       + "dalert('xa2'); "
                       + "document.pstmain.STOCK_NUMBER.value = this.value; "
                       + "dalert('xa3'); "
                       + "document.pstmain.action = 'action_custom_aol_po_notification_p.jsp?newasn=Y'; "
                       + "dalert('xa4'); "
  					   + "processmain(document.main, false); "
                       + "dalert('xa5'); "
                       + "\""
					   ;
    String l_onChange2 = "onChange=\"dalert('xb1'); "
                       + "document.pstmain.action = 'action_custom_aol_po_notification_p.jsp?self=Y'; "
                       + "dalert('xb2'); "
  					   + "processmain(document.main, false); "
                       + "dalert('xb3'); "
                       + "\""
					   ;
    wds_sel_query l_e = null;
    wds_srch_base l_sb = null;
    
    wds_form l_form = new wds_form (l_out, "main", "action_custom_aol_po_notification_send.jsp");
    
    //=========================================================================
    //   Stock Number
    //=========================================================================
    if( l_nomenclature_id.equals( ""))
    {
        //l_form.add( new wds_text( l_form
        //                        , false
        //                        , "Archway Stock Number"
        //                        , "as_stock_number"
        //                        , "" // Not initialized here.  below the form is loaded.
        //                        , true
        //                        , 14));
        l_form.add( l_sb = new wds_srch_text( l_form
                                , false
                                , "Archway Stock Number"
                                , "as_stock_number"
                                , "" // Not initialized here.  below the form is loaded.
                                , true
                                , 14
                                , "392"
                                , "662"
                                , ""
                                , "CLIENT"
                                ));
    }
    else
    {
        if( l_dropship_flag.equals( "Y"))    
            l_form.add( new wds_hidden( l_form, "AS_STOCK_NUMBER", l_form_info.col( 0, "AS_STOCK_NUMBER").getString()));
        else
            l_form.add( new wds_hidden( l_form, "DS_STOCK_NUMBER", l_form_info.col( 0, "DS_STOCK_NUMBER").getString()));
        l_form.add( l_sb = new wds_srch_text( l_form
                                , false
                                , l_dropship_flag.equals( "Y") ? "Drop Ship Stock Number" : "Archway Stock Number"
                                , l_dropship_flag.equals( "Y") ? "ds_stock_number"        : "as_stock_number"
                                , "" // Not initialized here.  below the form is loaded.
                                , true
                                , 14
                                , "392"
                                , "662"
                                , ""
                                , "CLIENT"
                                ));
    }
    l_sb.setMoreAttrib( l_onChange1);
    
    //=========================================================================
    // Description
    //=========================================================================
    l_form.add( new wds_text( l_form, false, "Description",              "description",  "", true, 60, 90));
    
    if( l_page.isDebug()) l_out.print( "<h3>CP0c</h3>");
    //=========================================================================
    // Partner
    //=========================================================================
    l_form.add( l_e = new wds_sel_query( l_form
                                       , l_nomenclature_id.equals( "") ? false : true
                                       , "Partner"
                                       , "partner_id"
                                       , ""
                                       , true
                                       , l_partner_lov));
    l_e.setMoreAttrib( l_onChange2);
    //=========================================================================
    // Profile
    //=========================================================================
    l_form.add( l_e = new wds_sel_query( l_form, false, "PKG Profile",   "profile_id",   "", true,  l_profile_lov));
    l_e.setMoreAttrib( l_onChange2);
    
    //=========================================================================
    // Unit of Measure
    //=========================================================================
    l_form.add( new wds_text( l_form, true,  "Shipping Unit of Measure", "ship_uofm",    "", false, 14));
    
    //=========================================================================
    // Rom Per SKU
    //=========================================================================
    if(    (    (l_page.parameterExists( "self"))
             && (!l_page.getParameterString( "PROFILE_ID").equals( wds_form.f_null_option)))
        || (l_form_info.col( 0, "PROFILE_ID").isNotNull()))
    l_form.add( new wds_int(  l_form, true,  "Rom Per SKU",              "rom_per_box",  "", false, 12));

    //=========================================================================
    // Unit Cost
    //=========================================================================
    l_form.add( new wds_float(l_form, false, "Unit Cost",                "unit_cost",    "", true,  11, 11));
    if( !l_dropship_flag.equals( "Y"))

    //=========================================================================
    // PO Number
    //=========================================================================
    l_form.add( new wds_text( l_form, false, "PO Number",                "po_number",    "", true,  30, 60));

    //=========================================================================
    // Supply / Shipping Vendor
    //=========================================================================
    wds_element e = null;    
    l_form.add( e = new wds_srch_text( l_form
                                 , false
                                 , ( l_nomenclature_id.equals( "")
                                   ? "Supply Vendor"
                                   : ( l_dropship_flag.equals( "Y") 
                                     ? "Shipping Vendor" 
                                     : "Supply Vendor"
                                     )
                                   )
                                 //, "Business Partner"
                                 , "BUSINESS_PARTNER"
                                 , ""
                                 , true
                                 , 14
                                 , "743"
                                 , "552"
                                 , ""
                                 , "CLIENT|BUSINESS_PARTNER"
                                 ));

    if(    (    (l_page.parameterExists( "self"))
             && (!l_page.getParameterString( "BUSINESS_PARTNER").equals( "")))
        || (    (!l_page.parameterExists( "self"))
             && (l_form_info.col( 0, "BUSINESS_PARTNTER").isNotNull())))
    {
        String l_bp = l_page.parameterExists( "self")
                    ? l_page.getParameterString( "BUSINESS_PARTNER")
                    : l_form_info.col( 0, "BUSINESS_PARTNTER").getString()
                    ;
        if( l_page.isDebug()) l_out.println( "<h3>Loading BP1 data " + l_bp + "</h3");
        Vector l_bp_data = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLSKUNotification.get_bp_data", l_bp);
        if( l_bp_data.size() > 0)
        {
            if( l_page.isDebug()) l_out.println( "<h3>Loading BP1 data " + l_bp_data.get( 0) + "</h3");
            String l_company    = ((wds_ro_pair)l_bp_data.get( 0)).first();
            String l_label_flag = ((wds_ro_pair)l_bp_data.get( 0)).second();
            e.setHelpText( l_company
                           + ( l_label_flag.equals( "Y")
                             ? " is profiled to print labels for this SKU.</br>They will be notified via this email."
                             : ""));
        }
    }

    //=========================================================================
    // Dropship Flag fields
    // 1) Deliver Date
    // 2) Deliver Quantity
    // 3) Labels To Vendor Date
    // 4) Label Quantity
    //=========================================================================
    if( !l_dropship_flag.equals( "Y"))
    {
    l_form.add( new wds_date_future( l_form, false, "Delivery Date",         "delivery_date",      "", true));
    l_form.add( new wds_int(         l_form, false, "Delivery Quantity",     "delivery_quantity",  "", true, 20));
    l_form.add( new wds_date_future( l_form, false, "Labels To Vendor Date", "vendor_lables_date", "", false));
    l_form.add( new wds_int(         l_form, false, "Label Quantity",        "label_quantity",     "", false, 20));
    }

    //=========================================================================
    // In-Store Date
    //=========================================================================
    l_form.add( new wds_date_future( l_form, false, "In-Store Date",         "in_store_date",      "", false));

    if(    (l_nomenclature_id.equals( ""))
        && (l_direct_to_store.equals( "Y"))
      )
    {
        //=====================================================================
        // Business Partner 2 (Dropship with Archway above)
        //=====================================================================
        l_form.add( new wds_frm_section( l_form, "Dropship Information"));
        l_form.add( new wds_srch_text( l_form
                                , false
                                , "Drop Ship Stock Number"
                                , "ds_stock_number"
                                , "" // Not initialized here.  below the form is loaded.
                                , true
                                , 14
                                , "392"
                                , "662"
                                , ""
                                , "CLIENT"
                                ));

        //=====================================================================
        // Shipping Vendor
        //=====================================================================
        l_form.add( l_sb = new wds_srch_text( l_form
                                     , false
                                     , "Shipping Vendor" 
                                     , "BUSINESS_PARTNER2"
                                     , ""
                                     , true
                                     , 14
                                     , "743"
                                     , "552"
                                     , ""
                                     , "CLIENT|BUSINESS_PARTNER2"
                                     ));
        l_sb.setMainMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
        if(    (    (l_page.parameterExists( "self"))
                 && (!l_page.getParameterString( "BUSINESS_PARTNER2").equals( "")))
            || (    (!l_page.parameterExists( "self"))
                 && (l_form_info.col( 0, "BUSINESS_PARTNTER2").isNotNull())))
        {
            String l_bp2 = l_page.parameterExists( "self")
                         ? l_page.getParameterString( "BUSINESS_PARTNER2")
                         : l_form_info.col( 0, "BUSINESS_PARTNTER2").getString()
                         ;
            wds_query l_get_co = l_db.db().select( "select company "
                                                 + "from business_partner "
                                                 + "where business_partner = '" + l_bp2 + "' "
                                                 + "and client = '195' ");
            l_sb.setHelpText( l_get_co.col( 0, 0).getString());
        }
    }
    if(    (    (l_nomenclature_id.equals( ""))
             && (l_direct_to_store.equals( "Y")))
        || (l_dropship_flag.equals( "Y")))
    {
        //=====================================================================
        // Carrier
        //=====================================================================
        Vector l_carrier_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLSKUNotification.carrier_lov");
        l_form.add( l_e = new wds_sel_query( l_form, false, "Carrier",       "carrier",   "", true,  l_carrier_lov));
        l_e.setMoreAttrib( l_onChange2);
        String l_carrier = l_page.getPageString( "CARRIER", l_form_info, "N");

        //=====================================================================
        // Shipment Type
        //=====================================================================
        Vector l_shipment_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLSKUNotification.shipment_lov", l_carrier);
        l_form.add( l_e = new wds_sel_query( l_form, false, "Shipment Type", "shipment_type",   "", true,  l_shipment_lov));
    }
    
    //=========================================================================
    // Hidden Variables
    //=========================================================================
    l_form.add( new wds_hidden( l_form, "CLIENT",          l_page.getParameterString( "CLIENT")));
    l_form.add( new wds_hidden( l_form, "STOCK_NUMBER",    l_page.getParameterString( "STOCK_NUMBER")));
    l_form.add( new wds_hidden( l_form, "DIRECT_TO_STORE", l_page.getParameterString( "DIRECT_TO_STORE")));

    l_form.add( new wds_hidden( l_form, "DROPSHIP_FLAG",   l_dropship_flag));
    l_form.add( new wds_hidden( l_form, "NOMENCLATURE_ID", l_nomenclature_id));
    
    //=========================================================================
    // Load Form
    //=========================================================================
    if( l_page.parameterExists( "newasn"))
    {
        if( l_page.isDebug()) l_out.println( "<h4>Loading NEWASN</h4>");
        if( l_nomenclature_id.equals( ""))
            l_form.load_request( request);
        else
            l_form.load_values_by_column( l_form_info);
    }
    else if( l_page.parameterExists( "self"))
    {
        if( l_page.isDebug()) l_out.println( "<h4>Loading SELF</h4>");
        l_form.load_request( request);
        if( !l_page.getParameterString( "PROFILE_ID").equals( wds_form.f_null_option))
        {
            wds_element l_ship_uofm_elem   = l_form.get_element( "SHIP_UOFM");
            wds_element l_rom_per_box_elem = l_form.get_element( "ROM_PER_BOX");
            wds_query l_get_values = l_db.db().select( "select ship_uofm "
                                                     + ", rom_per_box "
                                                     + "from aol_profile "
                                                     + "where aol_profile_id = '" + l_page.getParameterString( "PROFILE_ID") + "' "
                                                     );
            if( l_page.isDebug())
            {
                l_out.println( "<h4>Retrieved Data</h4>");
                l_get_values.dump( l_out);
            }
            l_ship_uofm_elem.setVal(   l_get_values.col( 0, 0).getString());
            l_rom_per_box_elem.setVal( l_get_values.col( 0, 1).getString());
        }
    }
    else
    {
        if( l_page.isDebug()) l_out.println( "<h4>Loading DATA</h4>");
        l_form.load_values_by_column( l_form_info);
    }
    
    //=========================================================================
    // Render Form
    //=========================================================================

    l_form.addExtraResetButton();

    l_out.print( "<div class=\"input-help-text\">");
    if( l_page.parameterExists( "message"))
    {
        Vector l_emails_sent = wds_utils.split( l_page.getParameterString( "message").substring( 2, l_page.getParameterString( "message").length()), "|");
        l_out.println( wds_utils.join( l_emails_sent, "</br>"));
        l_form.addButton( "submit" , "Send Email Again", "", "");
    }
    else
    {
        l_out.println( "Please fill out this form, then click \"Send Email\" to send it to " + l_form_info.col( 0, "SEND_TO_EMAIL").getString());
        l_form.addButton( "submit" , "Send Email", "", "");
    }
    l_form.addButton( "exit"   ,	"Back",       "", "", "location.href = 'action_custom_aol_po_notification.jsp'");
    l_out.println( "</div>");
    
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
