<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moremainChecks( p_form, p_force)
{
    p_form = document.pstmain;

    if(    (p_form.<%= wds_form.f_button_field %>.value == 'exit')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Exit Ignored';

    if( p_force != null)
        return '';
    
    dalert( 'action_custom_asn_subscription_page::moreMainChecks');
    
    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';

    return '';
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
    wds_xml_parm_page  l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku   = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode  = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");
    
    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - Autoship Subscription Page</div>");
    
    //=============================================================================
    // Create the form
    //=============================================================================
    wds_form l_form = new wds_form ( l_out, "main", "action_custom_asn_subscription_page_p.jsp");
    l_form.ShowChanges( l_show_changes.equals( "Y"));
    if( l_page.isDebug()) l_out.println( "<h3>CP1</h3>");
    
    //=============================================================================
    // Retrieve the loaded form values
    //=============================================================================
    //wds_query l_new_vector = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNSubscriptionPage.load_form", l_sku, l_mode);
    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmASNSubscriptionPage.load_form"
                             , 6);
                     l_sp2.setString( l_sku);
                     l_sp2.setString( l_mode);
    int l_iNewData = l_sp2.setOutCursor();
    int l_iOldData = l_sp2.setOutCursor();
    int l_iSQLCode = l_sp2.setOutInt();
    int l_iSQLMsg  = l_sp2.setOutString();
    
    if( l_page.isDebug()) l_sp2.dump( l_out);
    l_sp2.execute();
    
    int l_SQLCode    = l_sp2.getOutInt( l_iSQLCode);
    String l_SQLMsg  = l_sp2.getOutString( l_iSQLMsg);
    
    if( l_SQLCode != 0)
    {
        l_sp2.closeStmt();
        throw new wds_form_exception( "** UNEXPECTED: frmASNEstorePage.load_form fails with " + l_SQLCode + ": " + l_SQLMsg);
    }
    
    wds_query l_new_vector = l_sp2.getQuery( 0, 0, l_iNewData);
    wds_query l_old_vector = l_sp2.getQuery( 0, 0, l_iOldData);
    //=========================================================================

    if( l_page.isDebug()) l_new_vector.dump( l_out, "l_new_vector");
    if( l_page.isDebug()) l_old_vector.dump( l_out, "l_old_vector");
    if( l_new_vector.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmASNSubscription.load_form returns more then one row.");

    String l_dep_val = "0";
    if( l_page.parameterExists( "self"))
        l_dep_val = l_page.getParameterString( "YEAR");
    else
        l_dep_val = l_new_vector.col( 0, 7).getString();
    
    Vector l_job_number_lov                = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSubscriptionPage.job_number_lov",                l_mode);
    Vector l_subscription_profile_lov      = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSubscriptionPage.subscription_profile_lov",      l_mode);
    Vector l_subscription_qty_code_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSubscriptionPage.subscription_qty_code_lov",     l_mode);
    Vector l_subscription_vendor_order_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSubscriptionPage.subscription_vendor_order_lov", l_mode);
    Vector l_year_lov                      = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSubscriptionPage.year_lov",                      l_mode);
    Vector l_week_number_lov               = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNSubscriptionPage.week_number_lov",               l_dep_val);
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    wds_element l_e0 = null;
    wds_element l_e1 = null;
    wds_element l_e2 = null;
    wds_element l_e3 = null;
    wds_element l_e4 = null;
    
    String l_is_acs = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') "
                                                 + "from dual");
    
    l_form.add(        new wds_text(      l_form, true,  "Item Number",                                  "stock_number",               l_sku, false, 20));
    if( l_is_acs.equals( "Y"))
    l_form.add(        new wds_sel_query( l_form, false, "Job Number",                                   "subscription_job_number_id", "",    false,  l_job_number_lov));
    else
    l_form.add(        new wds_hidden(    l_form, "subscription_job_number_id", wds_form.f_null_option));
    l_form.add( l_e0 = new wds_sel_query( l_form, false, "(*) Subscription",                                 "subscription_profile_id",    "",    false,  l_subscription_profile_lov));
    l_form.add( l_e1 = new wds_sel_query( l_form, false, "(*) Quantity Code",                                "subscription_qty_code",      "",    false,  l_subscription_qty_code_lov));
    l_form.add( l_e2 = new wds_int      ( l_form, true,  "Number of Orders",                             "number_of_orders",           "",    false,  12));
    l_form.add( l_e3 = new wds_int      ( l_form, true,  "Number of Pieces",                             "number_of_pieces",           "",    false,  12));
    // DAE: 8/9/2005: The following field was made required becuase of concern ARCHGM:268
    l_form.add(        new wds_sel_query( l_form, false, "(*) Will Archer Order Inventory From Vendor",      "subscription_vendor_order",  "",    true,   l_subscription_vendor_order_lov));
    l_form.add( l_e4 = new wds_sel_query( l_form, false, "What year should the orders arrive",           "year",                       "",    false,  l_year_lov));
    l_form.add(        new wds_sel_query( l_form, false, "What week should the orders arrive",           "week_number",                "",    false,  l_week_number_lov));
    
	String l_onChange = " onChange=\"document.pst" 
                      + l_form.form_name() 
                      + ".action = "
  					  + "'action_custom_asn_subscription_page.jsp?self=Y'; dalert('x2');"
  					  + "process" 
  					  + l_form.form_name() 
  					  + "(this.form, true); dalert('x3');\" "
					  ;
	l_e0.setMoreAttrib( l_onChange );
    l_e1.setMoreAttrib( l_onChange );
	l_e4.setMoreAttrib( l_onChange );

    if( l_page.parameterExists( "self"))
        l_form.load_request( request, l_old_vector);
    else
    {
        //l_old_vector.col( 0, 1).changeValue( "191");
        l_form.load_new_old_vector( l_out, l_new_vector, l_old_vector);
    }
    //=====================================================================
    // We need to load if the page is refresh, the NEW values of orders
    // and pieces
    //=====================================================================
    if(    (l_page.parameterExists( "self"))
        && (!l_page.getParameterString( "SUBSCRIPTION_PROFILE_ID").equals( wds_form.f_null_option)))
    {
        if( l_page.isDebug()) l_out.println( "<h3>Getting Number: CP1</h3>");
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                                , "frmASNSubscriptionPage.get_number_orders_and_pieces"
                                , 6);
                                
        l_sp.setInt(    l_page.getParameterInt(    "SUBSCRIPTION_PROFILE_ID"));
        l_sp.setString( l_page.getParameterString( "SUBSCRIPTION_QTY_CODE"));
        
        int l_iNumOrdersIdx = l_sp.setOutInt();
        int l_iNumPiecesIdx = l_sp.setOutInt();
            l_iSQLCode      = l_sp.setOutInt();
            l_iSQLMsg       = l_sp.setOutString();
        
        if( l_page.isDebug()) l_out.println( "<h3>Excuting: CP2</h3>");
        l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
        if( l_page.isDebug()) l_out.println( "<h3>Excecuted: CP3</h3>");
        if( l_page.isDebug())
        {
            l_out.println( "<h3>l_iNumOrders: " + l_sp.getOutInt( l_iNumOrdersIdx) + "</h3>");
            l_out.println( "<h3>l_iNumPieces: " + l_sp.getOutInt( l_iNumPiecesIdx) + "</h3>");
            l_out.println( "<h3>l_iSQLCode: "   + l_sp.getOutInt( l_iSQLCode)      + "</h3>");
            l_out.println( "<h3>l_iSQLMsg: "    + l_sp.getOutString( l_iSQLMsg)    + "</h3>");
        }        

        if( l_sp.getOutInt( l_iSQLCode) != 0)
            throw new wds_form_exception ( "** UNEPECTED ERROR CALLING: frmASNSubscriptionPage.number_orders_and_pieces: "
                                         + l_sp.getOutInt( l_iSQLCode)
                                         + ": "
                                         + l_sp.getOutString( l_iSQLMsg));
        
        if( l_page.isDebug()) l_out.println( "<h3>Return_Value: " + l_sp.getOutString( l_iSQLMsg) + "</h3>");
        l_e2.setVal( "" + l_sp.getOutInt( l_iNumOrdersIdx));
        l_e3.setVal( "" + l_sp.getOutInt( l_iNumPiecesIdx));
        if( l_page.isDebug()) l_out.println( "<h3>Getting Number: CP5</h3>");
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
    l_form.addButton( "save",         "Next Page &gt;", "", "");
    if( !l_mode.equals( "edit"))
    l_form.addButton( "send",         "Send",           "", "");

    //wds_hash l_vars = new wds_hash ();
    //l_vars.add( "STOCK_NUMBER", l_page.getParameterString( "STOCK_NUMBER"));
    //l_vars.add( "MODE", l_page.getParameterString( "MODE"));
    //    
    //l_form.addButton( "next", "Next Page &gt;",      "action_custom_asn_main_page.jsp"
    //                                            , ""
    //                                            + "document.pstmain.action = 'action_custom_asn_main_page.jsp?I=" + l_vars.encrypt() + "'; "
    //                                            + "processmain( this, true); "
    //                                            + "return true; "
    //                                            );

    l_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                , ""
                                                , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + "return false; "
                                                );

    l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));
    l_form.add( new wds_hidden( l_form, "mode", l_mode));
    // A little trick here to HIDE the main form which has no form elements
    l_form.render_all();
    l_out.println( "<div class=\"extra-form-instructions\">(*) Marks Required Fields needed for Sending this ASN item.</div>");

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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
