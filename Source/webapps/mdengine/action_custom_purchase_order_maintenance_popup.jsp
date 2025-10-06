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
wds_oracle_sp   l_sp           = null;

try
{
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_cust_page = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    
    l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
    	                    , "PO_API_PKG.print_po"
        		            , 5
                            );
    
    String l_po_purchase_order_id = l_page.getParameterString( "PURCHASE_ORDER_ID");
    String l_po_report_name       = l_page.getParameterString( "REPORT_NAME"      ); 

                     l_sp.setString( l_po_purchase_order_id ); // 1  in_action          
                     l_sp.setString( l_po_report_name);        // 2  in_action          
	int l_iIdxURL  = l_sp.setOutString();                      // 3 out_job_number_id    
	int l_iIdxCode = l_sp.setOutInt();                         // 4 
	int l_iIdxMsg  = l_sp.setOutString();		               // 5 
    if( l_page.isDebug()) l_sp.dump( l_out);
	l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
	
	int    l_iSQLCode  = l_sp.getOutInt   ( l_iIdxCode);                                                            
	String l_SQLMsg    = l_sp.getOutString( l_iIdxMsg ); 
    String l_RetURL    = l_sp.getOutString( l_iIdxURL );
    
	if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
    l_sp.closeStmt();

    if(    (l_RetURL == null)
        || (l_RetURL.equals( "")))
        throw new wds_form_exception( "** UNEXPECTED: Nothing was returned in the URL.");
	
	//Added by Shrinivas as per the heat ticket# 169957
    //String l_url = wds_properties.GetProperties().http_report_base() + l_RetURL;
	String l_url = l_RetURL;
	//Ended by Shrinivas as per the heat ticket# 169957
	
    if( l_page.isDebug()) l_out.println( "<h3>l_url: " + l_url + "</h3>");
    wds_html_page.forwardRawURL( session, request, response, l_out, l_url);
    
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
//  if( l_sp != null)
//      l_sp.closeStmt();
//  if( l_cust_page != null)
//      l_cust_page.close();
}
%>
