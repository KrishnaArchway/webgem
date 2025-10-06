<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
<!--
function NOT_USED( p_form, p_force)
{
    p_form = document.pstmain;
    
    var l_err            = '';
    var l_iErrNum        = 1;

    dalert( 'action_custom_asn_supplier_page::moremainChecks: entered');
    if( p_form.DROPSHIP_VENDOR_LOV.value != '<%= wds_form.f_null_option %>')
    {
        dalert( 'action_custom_asn_supplier_page::moremainChecks: DROPSHIP selected');
        if(    (p_form.SUPPLIER.value           != '<%= wds_form.f_null_option %>')
            || (p_form.QTY_TO_BE_RECEIVED.value != '')    
            || (p_form.EST_RECEIVED_DATE.value  != ''))
        {
            if( l_iErrNum != 1)
                l_err += '\r\n';
            l_err += (l_iErrNum++) + ') If you choose, a drop ship vendor, then:\r\n\r\n'
                   + ' "Supplier" - must not have any selection\r\n'
                   + ' "Quantity to be Received at Archer" - cannot have a value entered\r\n'
                   + ' "Estimated Date Received at Archer" - cannot have a value entered'
                   ;
            dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
        }
    }
    else if (    (p_form.SUPPLIER.value           == '<%= wds_form.f_null_option %>')
              || (p_form.QTY_TO_BE_RECEIVED.value == '')    
              || (p_form.EST_RECEIVED_DATE.value  == ''))
    {
        if( l_iErrNum != 1)
            l_err += '\r\n';
        l_err += (l_iErrNum++) + ') If you do not choose, a drop ship vendor, then:\r\n\r\n'
               + ' "Supplier" - must have a selection\r\n'
               + ' "Quantity to be Received at Archer" - needs a value entered\r\n'
               + ' "Estimated Date Received at Archer" - needs a value entered'
               ;
        dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
    }

    dalert( 'action_custom_asn_supplier_page::moremainChecks: finished checking');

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

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku          = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode         = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / SKU Maintenance Screen - Supplier Page</div>");
    
    //=============================================================================
    // Create the form
    //=============================================================================
    wds_form l_form = new wds_form ( l_out, "main", "action_custom_asn_supplier_page_p.jsp");
    l_form.ShowChanges( l_show_changes.equals( "Y"));
    if( l_page.isDebug()) l_out.println( "<h3>CP1</h3>");

    Vector l_supplier_lov        = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSupplierPage.supplier_lov",        l_mode);
    Vector l_dropship_vendor_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSupplierPage.dropship_vendor_lov", l_mode);
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    l_form.add( new wds_text(      l_form, true,  "Item Number",                        "stock_number",        l_sku, false, 20));
    l_form.add( new wds_sel_query( l_form, false, "Supplier",                           "supplier",            "", false, l_supplier_lov));
    l_form.add( new wds_int      ( l_form, false, "Quantity to be Received at Archer",  "qty_to_be_received",  "", false, 12));
    l_form.add( new wds_date     ( l_form, false, "Estimated Date Received at Archer",  "est_received_date",   "", false));
    if( l_db.db().selectValueString( "select asn_nomenclature.dropship_sku "
                                   + "from asn_nomenclature "
                                   + "where stock_number = '" + l_sku + "' "
                                   + "and asn_type = 'N' "
                                   ).equals( "Y"))
    {
        l_form.add( new wds_frm_section( l_form, "OR"));
        l_form.add( new wds_sel_query( l_form, false, "Dropship Vendor",                    "dropship_vendor_lov", "", false, l_dropship_vendor_lov));
    }
    else
        l_form.add( new wds_hidden( l_form, "dropship_vendor_lov", wds_form.f_null_option));
    

    //=========================================================================
    // Get Data to Load
    //=========================================================================
    //wds_query l_new_vector = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNSupplierPage.load_form", l_sku, l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmASNSupplierPage.load_form"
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
    
    wds_query l_new_vector = l_sp.getQuery( 0, 0, l_iNewData);
    wds_query l_old_vector = l_sp.getQuery( 0, 0, l_iOldData);
    //=========================================================================

    if( l_page.isDebug()) l_new_vector.dump( l_out, "l_new_vector");
    if( l_page.isDebug()) l_old_vector.dump( l_out, "l_old_vector");

    if( l_new_vector.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmASNSupplierPage.load_form returns more then one row.");

    if( !l_mode.equals( "new"))
    {
        //l_old_vector.col( 0, 1).changeValue( "1");
        l_form.load_new_old_vector( l_out, l_new_vector, l_old_vector);
    }
    
    //=====================================================================
    // Now, make the main submit button.
    //=====================================================================
  //l_form.addButton( "prev_page",    "< Prev. Page",   "", "");
  //l_form.addButton( "next_page",    "Next Page >",    "", "");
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
    l_form.addButton( "save",         "Next Page >",    "", "");
    if( !l_mode.equals( "edit"))
    l_form.addButton( "send",         "Send",           "", "");
  //l_form.addButton( "not_Supplier", "Not a DropShip", "", "");
    
    l_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                , ""
                                                , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + "return false; "
                                                );

    l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));
    l_form.add( new wds_hidden( l_form, "mode", l_mode));
    // A little trick here to HIDE the main form which has no form elements
    l_form.render_all();
    if( l_page.isDebug()) l_out.println( "<h3>CP12</h3>");
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());
        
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
