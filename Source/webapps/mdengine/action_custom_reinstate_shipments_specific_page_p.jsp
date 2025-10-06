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
mde_custom_page l_db    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");

    //=============================================================================
    // Page Header
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Page Header" + "</h3>");

    l_db = new mde_custom_page (l_page, l_out);

    //=============================================================================
    // Reinstate
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Reinstate" + "</h3>");

    int    l_iSQLCode = 0;
    String l_SQLMsg   = "";

	String parameter_ship_inactive_id = l_page.getParameterString( "SHIP_INACTIVE_ID");
	String parameter_profiles_except  = l_page.getParameterString( "PROFILES_EXCEPT" );

    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
    		                  , "frmAOLInactiveShipment.reinstate_specific"
            		          , 4
                    		  );
	
	l_sp2.setString( parameter_ship_inactive_id );
	l_sp2.setString( parameter_profiles_except  );
    
    int l_iIdxCode = l_sp2.setOutInt();
    int l_iIdxMsg  = l_sp2.setOutString();
    l_sp2.execute();
    
    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   
    l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); 
	
	String l_message = "";
    if( l_iSQLCode == 0 ) 
		l_message = "Reinstated Profiles";
	else
		l_message = "Error reinstating Profiles.";
	   
    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    //=========================================================================
    // Forward the page
    //=========================================================================
/*
    wds_hash l_values = new wds_hash ();
    l_values.add( "PARTNER_ID", l_page.getParameterString( "PARTNER_ID"));
    l_values.add( "MESSAGE"   , l_message );
    l_values.add( "SPECIFIC"  , "2"       );
    String l_next_page = "action_custom_reinstate_shipments_results_page.jsp?I=" + l_values.encrypt();
    
    wds_html_page.forwardURL( session, request, response, out, l_next_page);
*/
    l_out.println( "<h4>Changes Written</h4>");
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
    l_out.println( "<input type=\"HIDDEN\" name=\"PARTNER_ID\" value=\"" + l_page.getParameterString( "PARTNER_ID") + "\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"MESSAGE\"    value=\"" + l_message + "\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"SPECIFIC\"   value=\"" + "2"       + "\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"PKG_PROFILE\" value=\""+ (l_page.getParameterExists("PKG_PROFILE") ? l_page.getParameterString( "PKG_PROFILE") : "-null-") +"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"START_DATE\" value=\""+ (l_page.getParameterExists("START_DATE") ? l_page.getParameterString( "START_DATE") : "-null-") +"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"END_DATE\" value=\""+ (l_page.getParameterExists("END_DATE") ? l_page.getParameterString( "END_DATE") : "-null-") +"\">");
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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
