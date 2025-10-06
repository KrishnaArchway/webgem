<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    
    l_db   = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku = l_page.getParameterString( "STOCK_NUMBER");
    if( l_page.isDebug()) l_out.println( "<h4>l_sku: " + l_sku + "</h4>");    
    String l_user_id = l_page.session().getValue( "USER_ID");

    //=========================================================================
    // This is the main form.  It will have copies of all of the form elements
    // in all of the other forms.  Used for a final submission.
    //=========================================================================

    wds_form l_form = new wds_form(l_out, "main", "action_custom_asn_replenish_sku_p.jsp"); 
    
    l_out.println( "<div class=\"screen-description\">" 
                 + "ASN / Item MAINTENANCE SCREEN <br/>"
                 + "Replenishment Page" 
                 + "</div>");

    String l_msg = l_db.db().selectValueString( "select frmasnnotification.allow_replenish_entry( '" + l_sku + "') from dual");
    if( l_page.isDebug()) l_out.println( "<h2>frmasnnotification.allow_replenish_entry returns " + l_msg + "</h2>");
    if( l_msg.equals( "0"))
    {
        //=========================================================================
        //=========================================================================
        // Create the initial form
        //=========================================================================
        //=========================================================================

        boolean l_bRO = false;
        String l_idx_string = "";

        wds_element csku_e = null;
   
        String l_sql = "select distinct n.status"
                     + ", n.stock_number"
                     + ", n.description "
                     + ", an.supplier "
                     + ", an.qty_to_be_received "
                     + ", to_char(an.est_received_date, 'mm/dd/yyyy') "
                     + ", an.asn_nomenclature_id "
                     + "from nomenclature n left join asn_nomenclature an on n.stock_number = an.stock_number and an.asn_type = 'N'"
                     + "where n.stock_number = '" + l_sku + "' "
    				 ;

        wds_query v_ASN_info = l_db.db().select( l_sql);
        if( l_page.isDebug()) l_out.println( "<h4>v_ASN_info</h4>");    
        if( l_page.isDebug()) v_ASN_info.dump( l_out);
                                          
        if( v_ASN_info.num_rows() != 1)
            throw new wds_form_exception( "Stock Number " + l_sku + " returned " + v_ASN_info.num_rows() + " rows.  1 was expected. SQL: " + l_sql);

        String v_number = v_ASN_info.col( 0, 6).getString();
        if( l_page.isDebug()) l_out.println( "<h4>v_number " + v_number + "</h4>");    
    
        if( l_page.isDebug()) l_out.println( "<h4>Category Decription SQL</h4><p>: " + l_db.db().sql() + "</p>");
        String v_status = null;
        String v_existing_sku = null;
        String v_descr = null;
        String v_supplier = null;
        int v_qty = 0;
        String v_est_date = null;
        if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");    
        for (int i = 0 ; i < v_ASN_info.num_rows() ; ++i )
        {
            v_status = v_ASN_info.col(i, 0).getString();
            v_existing_sku = v_ASN_info.col(i, 1).getString();
            v_descr  = v_ASN_info.col(i, 2).getString();
            v_supplier = v_ASN_info.col(i, 3).getString();
            if (v_ASN_info.col(i, 4).isNotNull())
            {
                v_qty = v_ASN_info.col(i, 4).getInt();
            }
            v_est_date = v_ASN_info.col(i, 5).getString();
        }

        // get description of status code
        if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");    
        String v_stat_descr = l_db.db().selectValueString( "SELECT gem_lookup_code_description "
                                                         + "FROM lookup_codes "
                                                         + "WHERE gem_lookup_code = '" + v_status + "' "
                                                         + "AND   gem_table_name = 'ASN_NOMENCLATURE' "
                                                         + "AND   gem_column_name = 'STATUS'");    

        if( l_page.isDebug()) l_out.println( "<h4>CP3</h4>");    
        Vector l_asn_nomn_id_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNNotification.approved_asn_lov", l_sku);

        if( l_page.isDebug()) l_out.println( "<h4>CP4</h4>");    
        l_form.add( new wds_text(      l_form, true, "Item Number",     "psExistingSKU", v_existing_sku, true, 50));
        l_form.add( new wds_text(      l_form, true, "Advanced Shipping Notice (ASN) Status",      "psASNStatus",   v_stat_descr,   true, 50 ));
        l_form.add( new wds_text(      l_form, true, "Advanced Shipping Notice (ASN) Number",      "psASNNumber",   v_number,       true, 50 ));
        // add buttons
        // check if need to show other buttons

        if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");    
        String l_inv_analyst = l_page.session().getValue( "IS_INV_ANALYST");
        //int v_ACS1 = l_db.db().selectValueInt( "select 1 "
        //                                     + "from user_responsibilities ur, responsibilities r "
        //                                     + "where r.name = 'GM - ACS' "
        //                                     + "and ur.responsibility_id = r.responsibility_id "
        //                                     + "and ur.enabled_flag = 'Y' "
        //                                     + "and upper(ur.user_id) = upper('" + l_user_id + "')");
        if( l_page.isDebug()) l_out.println( "<h4>CP6</h4>");    
        if( wds_oracle_sp.get_1val_1( l_db.get_base_connection(), "Frmasnnotification.show_replenish_approve_btn", l_sku).equals( "Y"))
        {
            //=================================================================
            //l_asn_nomn_id_lov = new Vector ();
            //l_asn_nomn_id_lov.add( new wds_ro_pair( "c1", "Column 1"));
            //l_asn_nomn_id_lov.add( new wds_ro_pair( "c2", "Column 2"));
            //=================================================================

            //=================================================================
            // A Request from preetal during testing:
            //
            // 2) Also change the dropdown Advanced Shipping Notice (ASN) To
            // Approve: So that if there is only 1 option in the dropdown it
            // defaults to that value.  It can be made mandatory if necessary.
            // Note that this field only appears if it is ready to approve and
            // you have the correct permissions to log in.
            //=================================================================
            String l_asn_nomn_id_default = "";
            if( l_asn_nomn_id_lov.size() == 1)
                l_asn_nomn_id_default = ((wds_ro_pair)l_asn_nomn_id_lov.get( 0)).first();
            l_form.add( new wds_sel_query( l_form, false, "Advanced Shipping Notice (ASN) To Approve", "asn_nomn_id", l_asn_nomn_id_default, false, l_asn_nomn_id_lov));
        }
        else
            l_form.add( new wds_hidden(    l_form, "asn_nomn_id", ""));
        if( l_page.isDebug()) l_out.println( "<h4>CP7</h4>");    
        l_form.add( new wds_text(      l_form, true, "Item Description", "Description",   v_descr,        true, 60 ));
        if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");    
        String v_supplier_sql = "select business_partner as code"
                              + ", company || '-' || first_name || ' ' || last_name as descr "
                              + "from business_partner "
                              + "where business_partner_type = 'S' "
                              + "and client = 1 "
                              + "order by descr";
   
        if( l_page.isDebug()) l_out.println( "<h4>CP9</h4>");    
        Vector v_supplier_dd = l_db.db().selectNameValueVector(v_supplier_sql);
        if( l_page.isDebug()) l_out.println( "<h4>CP10</h4>");    
        l_form.add(new wds_sel_query( l_form, false, "Supplier", "psSupplier", v_supplier,  true, v_supplier_dd));
        if (v_qty != 0)
        {
            l_form.add(new wds_int ( l_form, false, "Quantity to be Received at Archer", "pnQtyRevd", String.valueOf(v_qty), true, 10));
        }
        else
        {
            l_form.add(new wds_int ( l_form, false, "Quantity to be Received at Archer", "pnQtyRevd", "", true, 10));
        }
        l_form.add(new wds_date( l_form, false, "Estimated Date Received at Archer", "pdEstDate", v_est_date, true));
   
   
        if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");    
        if( l_page.isDebug()) l_out.println( "<h4>CP12</h4>");    
        String l_val = wds_oracle_sp.get_1val_1( l_db.get_base_connection(), "Frmasnnotification.show_replenish_send_button", l_sku);
        if( l_page.isDebug()) l_out.println( "<h4>CP12a: l_val : " + (l_val == null ? "null" : l_val) + "</h4>");    
    
        if( wds_oracle_sp.get_1val_1( l_db.get_base_connection(), "Frmasnnotification.show_replenish_send_button", l_sku).equals( "Y"))
        l_form.addButton ( "Send", "Send", "", ""); // always on screen

        if( l_page.isDebug()) l_out.println( "<h4>CP13</h4>");    
        if( wds_oracle_sp.get_1val_1( l_db.get_base_connection(), "Frmasnnotification.show_replenish_approve_btn", l_sku).equals( "Y"))
        {
            l_form.addButton ("Approve", "Approve", "", "");
            l_form.addButton ("Hold",    "Hold",    "", "");
            l_form.addButton ("Cancel",  "Cancel",  "", "");
        }
   
        l_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                    , ""
                                                    , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                    + "return false; "
                                                      );

        if( l_page.isDebug()) l_out.println( "<h4>CP14</h4>");    
        // below line creates a parameter which will tell called screen what button was pressed
        l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));
   
        l_form.render_all();
    }
    else
        l_out.println( "<h4>" + l_msg + "</h4>");
        
   //=========================================================================
   // Close the page up
   //=========================================================================
   l_page.bottom();
   l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    l_out.println( "<h2>wds_xml_session_exception</h2>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    wds_html_page.forwardURL( session, request, response, out, "logon.jsp");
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
