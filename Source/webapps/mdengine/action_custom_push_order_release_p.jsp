<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out       = new mde_skinstream (out);
mde_custom_page l_cust_page = null;
wds_oracle_sp   l_sp        = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);

    // Now, take the form input from the previous page
    if( l_page.isDebug()) l_out.println( "<h4>CP2</h4>");
    l_sp = new wds_oracle_sp ( l_cust_page.get_base_connection()
                             , "frmGMPushOrders.manual_approve"
                             , 3
                             );
    
    l_sp.setString( l_page.getParameterString( "IM_PUSH_REQUEST_ID")); // 01
    int l_iIdxCode = l_sp.setOutInt();                                 // 02
    int l_iIdxMsg  = l_sp.setOutString();                              // 03
    
    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    
    int    l_iSQLCode = l_sp.getOutInt(    l_iIdxCode);
    String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg);
    
    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    
    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    
    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        //=========================================================================
        // Move the files
        //=========================================================================
        l_out.println( "<div class=\"action-add-response-success-text\">");
        l_out.println( "Push " + l_page.getParameterString( "IM_PUSH_REQUEST_ID") + " has been successfully released.");
        l_out.println( "</div>");
    
        l_out.println( "<form>");
        l_out.println( "<input class=\"form-button\" type=\"button\" name=\"continue\" value=\"Continue\" "
                     + " onClick=\"location.href='action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';\" "
                     + ">");
        l_out.println( "</form>");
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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_cust_page != null)
        l_cust_page.close();
}
%>
