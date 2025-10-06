<%@ page import="com.wds.html.*
,com.wds.utils.*                                
,com.wds.xml.*
,com.wds.mde.*
,org.apache.regexp.RE
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;

String          l_cache_prefix      = "rs_";
String          l_cache_name_stores = "stores";

try
{
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");

    //=============================================================================
    // Page Header
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Page Header" + "</h3>");

    l_cust_page = new mde_custom_page (l_page, l_out);

    //=========================================================================
    // Forward the page
    //=========================================================================

        wds_hash l_values = new wds_hash ();
        l_values.add( "SEARCH"       , "SEARCHING" );
        l_values.add( "BUYER"        , l_page.getParameterString( "BUYER"         ));
        l_values.add( "CLIENT"       , l_page.getParameterString( "CLIENT"        ));
        l_values.add( "CLOSE_DATE"   , l_page.getParameterString( "CLOSE_DATE"    ));
        l_values.add( "COMMENTS"     , l_page.getParameterString( "COMMENTS"      ));
        l_values.add( "DC"           , l_page.getParameterString( "DC"            ));
        l_values.add( "DUE_DATE"     , l_page.getParameterString( "DUE_DATE"      ));
        l_values.add( "JOB_NUMBER"   , l_page.getParameterString( "JOB_NUMBER"    ));
        l_values.add( "JOB_NUMBERS"  , l_page.getParameterString( "JOB_NUMBERS"   ));
        l_values.add( "PO_NUMBER"    , l_page.getParameterString( "PO_NUMBER"     ));
        l_values.add( "PURCHASE_DATE", l_page.getParameterString( "PURCHASE_DATE" ));
//      l_values.add( "REQUIRED_DATE", l_page.getParameterString( "REQUIRED_DATE" ));
        l_values.add( "STATUS"       , l_page.getParameterString( "STATUS"        ));
        l_values.add( "SUPPLIER"     , l_page.getParameterString( "SUPPLIER"      ));
        l_values.add( "SUPPLIERS"    , l_page.getParameterString( "SUPPLIERS"     ));
        l_values.add( "TERMS"        , l_page.getParameterString( "TERMS"         ));

        String l_next_page = "action_custom_purchase_order_search_page.jsp?I=" + l_values.encrypt();
        wds_html_page.forwardURL( session, request, response, out, l_next_page);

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
