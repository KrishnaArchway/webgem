<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
String l_SrchSNAid  = "581";
int    l_num_rows   = 10;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, ( request.getParameter( wds_form.f_button_field).equals( "upload")
                                                  ? " multi_form=\"Y\" "
                                                  : ""
                                                  ));
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    
    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmPushManAddrPage.wg_save"
                              , 16
                              );

    String l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID");
    l_sp2.setString(     l_im_push_request_id);                                                // 01
    l_sp2.setArray(      l_page.getParameterArray(  "V_STFN_", wds_form.f_null_option));       // 02
    l_sp2.setArray(      l_page.getParameterArray(  "V_STLN_", wds_form.f_null_option));       // 03
    l_sp2.setArray(      l_page.getParameterArray(  "V_STCO_", wds_form.f_null_option));       // 04
    l_sp2.setArray(      l_page.getParameterArray(  "V_ADDR_", wds_form.f_null_option));       // 05
    l_sp2.setArray(      l_page.getParameterArray(  "V_ADDR2_", wds_form.f_null_option));      // 06
    l_sp2.setArray(      l_page.getParameterArray(  "V_CITY_", wds_form.f_null_option));       // 07
    l_sp2.setArray(      l_page.getParameterArray(  "V_STATE_", wds_form.f_null_option));      // 08
    l_sp2.setArray(      l_page.getParameterArray(  "V_ZIP_", wds_form.f_null_option));        // 09
    l_sp2.setArray(      l_page.getParameterArray(  "V_COUNTRY_", wds_form.f_null_option));    // 10
    l_sp2.setArray(      l_page.getParameterArray(  "V_PHONE_", wds_form.f_null_option));      // 11
    l_sp2.setArray(      l_page.getParameterArray(  "V_ID_", wds_form.f_null_option));         // 12

    l_sp2.setString(     l_page.getParameterString( wds_form.f_button_field));                 // 13
    l_sp2.setString(     l_page.getParameterString( "MODE"));                                  // 14

    int l_iIdxCode = l_sp2.setOutInt();                                                        // 15
    int l_iIdxMsg  = l_sp2.setOutString();                                                     // 16
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);

    if( l_page.isDebug())
	{
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
	    l_out.println( "<h2>Button Pressed Returns: (" + l_page.getParameterString( wds_form.f_button_field) + ")</h2>");
	}

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    
    //=============================================================================
    // Forward to the correct page based on the button press
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP_p 1</h4>");    

    if( l_page.isDebug()) l_out.println( "<h2>SQL Returns again: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    if( l_iSQLCode == 0)
    {
        if( l_page.isDebug()) l_out.println( "<h1>NOT IMPLEMENTED YET</h4>");    
        wds_hash l_hash = new wds_hash ();
        l_hash.add( "IM_PUSH_REQUEST_ID", l_im_push_request_id);
        l_hash.add( "MODE", "edit");
        //String l_next_page = "action_custom_push_order_ship_page.jsp?I=" + l_hash.encrypt();
        String l_next_page = "action_custom_push_manual_addresses.jsp?I=" + l_hash.encrypt();
        wds_html_page.forwardURL( session, request, response, out, l_next_page);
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
