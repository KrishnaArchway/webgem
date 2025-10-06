<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " hide_branding=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp0  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    l_db   = new mde_custom_page (l_page, l_out);

    l_out.println( "<div class=\"screen-description\">This is a popup</div>");

    if( l_page.getParameterString( "MODE").equals( "sku_owner"))
    {
        l_out.println( "<form action=\"action_custom_asn_bef_aft_upd_popup_p.jsp\" method=\"POST\" name=\"main\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"AFTER_OWNER\"   value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BEFORE_OWNER\"  value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BUSINESS_UNIT\" value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"MODE\"          value=\"" + l_page.getParameterString( "MODE") + "\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"STAKE_HOLDER\"  value=\"\">");
        l_out.println( "</form>");

        l_out.println( "<script language=\"JavaScript\">");
        l_out.println( "document.main.AFTER_OWNER.value   = opener.document.pstf1.AFTER_OWNER.value;");
        l_out.println( "document.main.BEFORE_OWNER.value  = opener.document.pstf1.BEFORE_OWNER.value;");
        l_out.println( "document.main.BUSINESS_UNIT.value = opener.document.pstf1.BUSINESS_UNIT.value;");
        l_out.println( "document.main.STAKE_HOLDER.value  = opener.document.pstf1.STAKE_HOLDER1.value;");
        l_out.println( "document.main.submit();");
        l_out.println( "</script>");
    }
    else if( l_page.getParameterString( "MODE").equals( "email_addr"))
    {
        l_out.println( "<form action=\"action_custom_asn_bef_aft_upd_popup_p.jsp\" method=\"POST\" name=\"main\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"AFTER_EMAIL_ADDR\"  value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BEFORE_EMAIL_ADDR\" value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BUSINESS_UNIT\"     value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"MODE\"              value=\"" + l_page.getParameterString( "MODE") + "\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"STAKE_HOLDER\"      value=\"\">");
        l_out.println( "</form>");

        l_out.println( "<script language=\"JavaScript\">");
        l_out.println( "document.main.AFTER_EMAIL_ADDR.value  = opener.document.pstf2.AFTER_EMAIL_ADDR.value;");
        l_out.println( "document.main.BEFORE_EMAIL_ADDR.value = opener.document.pstf2.BEFORE_EMAIL_ADDR.value;");
        l_out.println( "document.main.BUSINESS_UNIT.value     = opener.document.pstf2.BUSINESS_UNIT.value;");
        l_out.println( "document.main.STAKE_HOLDER.value      = opener.document.pstf2.STAKE_HOLDER2.value;");
        l_out.println( "document.main.submit();");
        l_out.println( "</script>");
    }
    else if( l_page.getParameterString( "MODE").equals( "cost_cntr"))
    {
        l_out.println( "<form action=\"action_custom_asn_bef_aft_upd_popup_p.jsp\" method=\"POST\" name=\"main\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"AFTER_COST_CENTER\"  value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BEFORE_COST_CENTER\" value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BUSINESS_UNIT\"      value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"MODE\"               value=\"" + l_page.getParameterString( "MODE") + "\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"STAKE_HOLDER\"       value=\"\">");
        //l_out.println( "document.main.submit();");
        l_out.println( "</form>");

        l_out.println( "<script language=\"JavaScript\">");
        l_out.println( "document.main.AFTER_COST_CENTER.value  = opener.document.pstf3.AFTER_COST_CENTER.value;");
        l_out.println( "document.main.BEFORE_COST_CENTER.value = opener.document.pstf3.BEFORE_COST_CENTER.value;");
        l_out.println( "document.main.BUSINESS_UNIT.value      = opener.document.pstf3.BUSINESS_UNIT.value;");
        l_out.println( "document.main.STAKE_HOLDER.value       = opener.document.pstf3.STAKE_HOLDER3.value;");
        l_out.println( "document.main.submit();");
        l_out.println( "</script>");
    }
    else if( l_page.getParameterString( "MODE").equals( "dist_list_own"))
    {
        l_out.println( "<form action=\"action_custom_asn_bef_aft_upd_popup_p.jsp\" method=\"POST\" name=\"main\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"AFTER_OWNER\"  value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"BEFORE_OWNER\" value=\"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"MODE\"         value=\"" + l_page.getParameterString( "MODE") + "\">");
        l_out.println( "</form>");

        l_out.println( "<script language=\"JavaScript\">");
        l_out.println( "document.main.AFTER_OWNER.value  = opener.document.pstf4.AFTER_OWNER.value;");
        l_out.println( "document.main.BEFORE_OWNER.value = opener.document.pstf4.BEFORE_OWNER.value;");
        l_out.println( "document.main.submit();");
        l_out.println( "</script>");
    }
    else
        throw new wds_stream_exception( "This page does not recognize a MODE of " + l_page.getParameterString( "MODE"));
        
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
//catch( wds_matrix_exception e)
//{
//    //=========================================================================
//    // This will trap any of the matrix and vector functions used in loading
//    // the form.
//    //=========================================================================
//    String l_errMsg = e.getMessage();
//    l_out.println( "<div class=\"known-exception-text\">");
//    if( l_errMsg.indexOf( "|") != -1)
//    {
//        Vector l_messages = wds_utils.split( l_errMsg, "|");
//        l_out.println( "<ul>");
//        for( int i = 0; i < l_messages.size(); ++i)
//            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
//        l_out.println( "</ul>");
//
//    }
//    else
//        l_out.println( l_errMsg);
//    l_out.println( "</div>");
//
//    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
//    l_out.add_skin();
//}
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
    if( l_sp0 != null)
        l_sp0.closeStmt();
    if( l_db != null)
       l_db.close();
}
%>
