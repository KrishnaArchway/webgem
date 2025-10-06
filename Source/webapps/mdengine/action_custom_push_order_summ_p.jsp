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
    wds_html_page.printParameters( session, request, l_out);

    
    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmPushOrderSumm.wg_save"
                              , 5
                              );
    
    l_sp2.setString( l_page.getParameterString( "IM_PUSH_REQUEST_ID"));     // 01
    l_sp2.setArray(  l_page.getParameterArray (  "V_REMOVE_"));             // 02
    l_sp2.setArray(  l_page.getParameterArray (  "V_KEY_"   ));             // 03
    
    int l_iIdxCode = l_sp2.setOutInt();                                     // 04
    int l_iIdxMsg  = l_sp2.setOutString();                                  // 05
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);
    
    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    
    if( l_iSQLCode == 0)
    {
        wds_hash l_hash = new wds_hash ();
        l_hash.add( "IM_PUSH_REQUEST_ID", l_page.getParameterString( "IM_PUSH_REQUEST_ID"));
        String l_next_page = "action_custom_push_order_summ.jsp?I=" + l_hash.encrypt();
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
