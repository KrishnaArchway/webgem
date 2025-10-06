<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,org.apache.regexp.RE
,java.util.*
,java.io.*" %>
<%
String l_SrchSNAid  = "581";
int    l_num_rows   = 10;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;
wds_oracle_sp   l_sp_email     = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    String   l_business_partner_list = l_page.getParameterString( "BUSINESS_PARTNERS_LIST");
    RE       l_re                    = new RE( "([ \n\r\t,]+)");
    String[] l_bps                   = l_re.split( l_business_partner_list.toUpperCase());

    int    l_iSQLCode = 0;
    String l_SQLMsg   = "";

    if( l_bps.length > 1000)
    {
        l_out.println( "<h4>You cannot have more the 1000 Business Partners Entered</h4>");
        l_out.println( "<form name=\"tomany_error\" action=\"\" method=\"POST\">");
        l_out.println( "<input type=\"submit\" class=\"form-button\" name=\"ok\" value=\"Continue\" onClick=\"history.go( -1); return false;\"/>");
        l_out.println( "</form>");
    }
    else
    {
        // Now, take the form input from the previous page
        l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                                  , "frmPushOrderShipPage.wg_save"
                                  , 30
                                  );

        String l_button = l_page.getParameterString( wds_form.f_button_field);
        boolean l_bAddresses = false;
        boolean l_bAddresses_new = false;
        if( l_button.equals( "addresses"))
        {
            l_button = "save";
            l_bAddresses = true;
        }
        if( l_button.equals( "addresses_new"))
        {
            l_button = "save";
            l_bAddresses_new = true;
        }

        l_sp2.setString(      l_page.getParameterString( "IM_PUSH_REQUEST_ID"));                              // 01
        l_sp2.setString(      "");                                                                            // 02
        l_sp2.setStringBlank( l_page.getParameterString( "DISTRIBUTION_LIST_ORDER"));                         // 03
        l_sp2.setStringBlank( l_page.getParameterString( "DIVISION_DIST_LIST"));                              // 04
        l_sp2.setStringBlank( l_page.getParameterString( "FLEET_SUBSCRIPTIONS"));                             // 05
        l_sp2.setStringBlank( l_page.getParameterString( "SUBSCRIPTION_LIST"));                               // 06
        l_sp2.setStringBlank( l_page.getParameterString( "SUBSCRIP_DIVIS_LINE"));                             // 07
        l_sp2.setStringDrop(  l_page.getParameterString( "TYPE_SHIP_TO"),          wds_form.f_null_option);   // 08
        l_sp2.setStringBlank( l_page.getParameterString( "DIV_DEALER_LINE"));                                 // 09
        l_sp2.setStringDrop(  l_page.getParameterString( "DEALER_FUNC_GROUP"),     wds_form.f_null_option);   // 10
        l_sp2.setStringDrop(  l_page.getParameterString( "RCC_OR_DCD"),            wds_form.f_null_option);   // 11
        l_sp2.setStringDrop(  l_page.getParameterString( "REGION"),                wds_form.f_null_option);   // 12
        l_sp2.setStringDrop(  l_page.getParameterString( "GMMA"),                  wds_form.f_null_option);   // 13
        l_sp2.setStringDrop(  l_page.getParameterString( "ABC"),                   wds_form.f_null_option);   // 14
        l_sp2.setStringDrop(  l_page.getParameterString( "COMMERCIAL_VEHICLE"),    wds_form.f_null_option);   // 15
        l_sp2.setStringBlank( l_page.getParameterString( "FIELD_EMPLOY_FUNC_ROL"));                           // 16
        l_sp2.setStringBlank( l_page.getParameterString( "DIVISION_WHOLESALE"));                              // 17
        l_sp2.setStringBlank( l_page.getParameterString( "MAIL_LIST"));                                       // 18
        l_sp2.setStringBlank( l_page.getParameterString( "SPO_LINE"));                                        // 19
        l_sp2.setString(     l_business_partner_list);                                                        // 20
        l_sp2.setStringDrop(  l_page.getParameterString( "ATTENTION"),             wds_form.f_null_option);   // 21

        l_sp2.setArray(      l_page.getParameterArray ( "V_SKU_"));                                           // 22
        l_sp2.setArray(      l_page.getParameterArray ( "V_FQ_"));                                            // 23
        l_sp2.setArray(      l_page.getParameterArray ( "V_SUB_",      wds_form.f_null_option));              // 24
        l_sp2.setArray(      l_page.getParameterArray ( "V_MAILLIST_", wds_form.f_null_option));              // 25
        l_sp2.setArray(      l_page.getParameterArray ( "V_QTYTHISSCRN_"));                                   // 26
        l_sp2.setArray(      l_page.getParameterArray ( "V_ID_"));                                            // 27

        l_sp2.setString(     l_button);                                                                       // 28

        int l_iIdxCode = l_sp2.setOutInt();                                                                   // 29
        int l_iIdxMsg  = l_sp2.setOutString();                                                                // 30

        if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
        l_sp2.execute();

        l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
        l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);

        if( l_page.isDebug())
            l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

        l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);

        //=============================================================================
        // Forward to the correct page based on the button press
        //=============================================================================
        String l_next_page = "";
        if( l_iSQLCode == 0)
        {
            wds_hash l_values = new wds_hash ();
            l_values.add( "IM_PUSH_REQUEST_ID"    , l_page.getParameterString( "IM_PUSH_REQUEST_ID"));
            //l_values.add( "FIELD"                 , l_page.getParameterString( "FIELD"));
            //l_values.add( "EMPLOYEE_FUNCTION_ROLE", l_page.getParameterString( "EMPLOYEE_FUNCTION_ROLE"));
            if( l_bAddresses)
                l_next_page ="action_search_final_results.jsp?x=x"
                            + "&PRES_ID=638"
                            + "&AID=1064"
                            + "&I=" + l_values.encrypt()
                            ;
            if( l_bAddresses_new)
                l_next_page ="action_custom_push_manual_addresses.jsp?x=x"
                            + "&I=" + l_values.encrypt()
                            ;
            if(    (l_page.getParameterString( wds_form.f_button_field).equals( "calculate"))
                || (l_page.getParameterString( wds_form.f_button_field).equals("save_and_add_more")))
                l_next_page = "action_custom_push_order_ship_page.jsp?I=" + l_values.encrypt();
            else if( l_page.getParameterString( wds_form.f_button_field).equals( "see_summary"))
                l_next_page = "action_custom_push_order_summ.jsp?I=" + l_values.encrypt();
            else if( l_page.getParameterString( wds_form.f_button_field).equals( "see_detail"))
                l_next_page = "action_custom_push_counts_search2.jsp?I=" + l_values.encrypt();
            else if( l_page.getParameterString( wds_form.f_button_field).equals( "complete_and_send"))
            {
                l_next_page = "action_menu_request.jsp?x=x&PRES_ID=0";
                l_out.println( "<div class=\"action-add-response-success-text\">"
                             + l_SQLMsg
                             + "</div>");
                l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Continue\" onClick=\"location.href = '" + l_next_page + "';\"/>");
                l_next_page = "";
            }
            else if( l_page.getParameterString( wds_form.f_button_field).equals( "email"))
                l_next_page = "action_menu_request.jsp?x=x&PRES_ID=0";

            else if( l_page.getParameterString( wds_form.f_button_field).equals( "exit"))
                l_next_page = "action_menu_request.jsp?x=x&PRES_ID=0";

            if( l_SQLMsg != null && l_SQLMsg.indexOf( '|') != -1)
            {
                l_out.println( "<div class=\"known-exception-text\">");
                l_out.println( "<p>The Calculate / Save was successfully completed, with the following exceptions:</p>");
                //=================================================================
                // Divide the error messages into a list byt the pipe '|' character.
                //=================================================================
                l_out.println( "<ul><li>" + wds_utils.regex_replace( l_SQLMsg.substring( 0, l_SQLMsg.length() - 1), "[\\x7C]", "</li><li>") + "</ul>");
                l_out.println( "</div>");
                if ( l_next_page.length() > 0)
                l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Continue\" onClick=\"location.href = '" + l_next_page + "';\"/>");
            }
            else if ( l_next_page.length() > 0)
            wds_html_page.forwardURL( session, request, response, out, l_next_page);
        }
    }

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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_cust_page != null)
        l_cust_page.close();
}
%>
