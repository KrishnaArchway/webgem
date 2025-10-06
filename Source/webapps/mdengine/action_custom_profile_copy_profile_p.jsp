<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
</script>
<%
//=============================================================================
// For this next phase of development, this page will need two query parameters
// for testing it:
//
// 1) SKU - This is the STOCK_NUMBER value that we are loading into the page.
//
// 2) MODE - This is in opation parameter that is defaulted below if not set
//           in the query parameter.  It values are in the set ( 'new',
//           'edit'}.
//
// All query parmaters and values are case sensitive.
//=============================================================================
String l_client         = "195";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page    l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // make the call to the back end.
    //=========================================================================
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmAOLPackageProfile.copy_profile"
                             , 14);

    l_sp.setStringDrop(  l_page.getParameterString( "OLD_AOL_PROFILE_ID"), wds_form.f_null_option);
    l_sp.setStringBlank( l_page.getParameterString( "PROFILE"));
    l_sp.setStringBlank( l_page.getParameterString( "ABBREVIATION"));
    l_sp.setStringBlank( l_page.getParameterString( "SHIP_UOFM"));
    l_sp.setStringBlank( l_page.getParameterString( "ROM_PER_BOX"));
    l_sp.setStringBlank( l_page.getParameterString( "ROM_PER_DISPLAY"));
    l_sp.setStringDrop(  l_page.getParameterString( "PROFILE_TYPE"),       wds_form.f_null_option);
    l_sp.setStringBlank( l_page.getParameterString( "REFILLABLE_FLAG"));
    l_sp.setStringDrop(  l_page.getParameterString( "PROFILE_GROUP_ID"),   wds_form.f_null_option);
    l_sp.setString(      l_page.getParameterString( "INCLUDED_FLAG"));
    l_sp.setString(      l_page.getParameterString( "STORE_LIMIT_INCLUDE_FLAG"));
    l_sp.setString(      l_page.getParameterString( "VALID_FLAG"));
    
    int l_iIdxCode = l_sp.setOutInt();
    int l_iIdxErrm = l_sp.setOutString();
    
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    
    if( l_page.isDebug()) l_out.println( "<h2>SQL Returns (" 
                                       + l_sp.getOutInt( l_iIdxCode)
                                       + "|"
                                       + l_sp.getOutString( l_iIdxErrm)
                                       + ")</h2>"
                                       );
    
    if( l_sp.getOutInt( l_iIdxCode) == 0)
        l_page.passControl( l_out, "Successfully Added Profile", l_page.session().get_next_to_last_bc_url());
    else
    {
        l_out.println( "<div class=\"known-exception-text\">");
        l_out.println( l_sp.getOutString( l_iIdxErrm));
        l_out.println( "</div>");
        l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    }
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());

    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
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
    if( l_db != null)
        l_db.close();
}
%>
