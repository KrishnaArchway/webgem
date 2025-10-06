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
mde_skinstream  l_out  = new mde_skinstream (out);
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
    
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmASNEmailPage.wg_save"
                              , 9
                              );
    
    l_sp2.setString( l_page.getParameterString( "STOCK_NUMBER"));          // 01
    l_sp2.setArray(  l_page.getParameterArray(  "V_SECTION_"));            // 02
    l_sp2.setArray(  l_page.getParameterArray(  "V_EMAIL_TYPE_"));         // 03
    l_sp2.setArray(  l_page.getParameterArray(  "V_EMAIL_ADDR_"));         // 04
    l_sp2.setArray(  l_page.getParameterArray(  "V_ID_"));                 // 05
    l_sp2.setString( l_page.getParameterButton( wds_form.f_button_field)); // 06
    l_sp2.setString( l_page.getParameterString( "MODE"));                  // 07

    int l_iIdxCode = l_sp2.setOutInt();    // 08
    int l_iIdxMsg  = l_sp2.setOutString(); // 09
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);

    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        wds_hash l_values = new wds_hash ();
        l_values.add( "MODE", l_page.getParameterString( "MODE"));
        l_values.add( "STOCK_NUMBER", l_page.getParameterString( "STOCK_NUMBER"));

        String l_str = (String)session.getAttribute( "asn_wiz");
        if( l_page.isDebug()) l_out.println( "<pre>" + l_str + "</pre>");
        String l_next_page = l_page.nextPage( "asn_wiz", "action_custom_asn_email_page.jsp")
                                            + "&I=" + l_values.encrypt()
                                            ;

        //=====================================================================
        // We need to account for escapes back to the search screen
        //=====================================================================
        if(    (l_page.getParameterString( wds_form.f_button_field).equals( "send"))
            || (l_page.getParameterString( wds_form.f_button_field).equals( "save_exit")))
            l_next_page = "action_custom_asn_sku_search.jsp?I=" + l_values.encrypt();

        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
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
