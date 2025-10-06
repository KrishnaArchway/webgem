<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,org.apache.regexp.RE
,java.util.*
,java.io.*" %>
<script >
</script>
<%
//=================================================================================  
// Inactive Shipment Maint - SOW_30248_05_Inactive_Shipment_Screen.doc
//
//
//=================================================================================
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);

String          l_cache_prefix      = "rs_";
String          l_cache_name_stores = "stores";

try
{
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");

    //=============================================================================
    // Page Header
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Page Header" + "</h3>");

    //=========================================================================
    // Cache the stores because there could by many of them 
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Cache the stores because there could by many of them" + "</h3>");

    if( l_page.session().cachedQueryExists( l_cache_prefix + l_cache_name_stores))
        l_page.session().removeCachedQuery( l_cache_prefix + l_cache_name_stores);
    
    RE l_re = new RE( "([ \n\r\t,]+)");
    String[] l_stores = l_re.split( l_page.getParameterString( "STORES"));
    
    if(l_stores.length == 0)
        l_stores =  l_re.split( l_page.getParameterString( "STORE_LIST"));
        
//  if( l_page.isDebug())
//      for( int l_idx = 0; l_idx < l_stores.length; ++l_idx)
//          if( l_page.isDebug()) l_out.println( "<h3>Found Store: " + l_stores[ l_idx] + "</h3>");
    
    wds_query     l_query_stores     = new wds_query(l_stores);
    wds_xml_query l_query_stores_doc = new wds_xml_query(l_query_stores);

    if( l_page.isDebug())
    {
        l_out.println( "<h4>Display Stores XML</h4>");    l_query_stores_doc.htmlXmlOut( l_out);
        l_out.println( "<h4>Display Stores Matrix</h4>"); l_query_stores.dump( l_out);
    }

    l_page.session().cacheQuery( l_cache_prefix + l_cache_name_stores, l_query_stores);
    l_page.writeSession();

    //=========================================================================	 
    // Forward the page
    //=========================================================================
/*							
    wds_hash l_values = new wds_hash ();
    l_values.add( "PARTNER_ID", l_page.getParameterString( "PARTNER_ID"));
    String l_next_page = "action_custom_reinstate_shipments_results_page.jsp?I=" + l_values.encrypt();
    wds_html_page.forwardURL( session, request, response, out, l_next_page);
*/
    l_out.println( "<h4>Retrieving Data</h4>");
    if( !l_page.isDebug())
    {
        l_out.println( "<script language=\"JavaScript\">");
        l_out.println( "function onPageLoad()");
        l_out.println( "{");
        l_out.println( "    main_form.submit();");
        l_out.println( "}");
        l_out.println( "</script>");
    }
    l_out.println( "<form name=\"main_form\" action=\"action_custom_reinstate_shipments_results_page.jsp\" method=\"POST\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"PARTNER_ID\" value=\"" + l_page.getParameterString( "PARTNER_ID")                        + "\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"PKG_PROFILE\" value=\"" + l_page.getParameterString( "PKG_PROFILE")                        + "\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"START_DATE\" value=\"" + l_page.getParameterString( "START_DATE")                        + "\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"END_DATE\" value=\"" + l_page.getParameterString( "END_DATE")                        + "\">");
    if( !l_page.isDebug())
        l_out.println( "<p>Please wait a moment while forwarding to	the results page....</p>");
    else
        l_out.println( "<input class=\"form-button\" type=\"submit\"name=\"second_page\" value=\"Search Page\">");
    l_out.println( "</form>");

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
}
%>
