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
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_aol_profile_id = l_page.getParameterString( "AOL_PROFILE_ID");
    if( l_page.isDebug()) l_out.println( "<h4>l_aol_profile_id: " + l_aol_profile_id + "</h4>");
    
    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Add ROMs</div>");

    l_page.session().popAdjustList( 3);
    l_page.addCustomPageBreadCrumbs( l_out
                                   , "APRFROM"
                                   , "Add Profile ROMs"
                                   , "action_custom_profile_add_roms.jsp"
                                   + "?AID="    + request.getParameter( "AID")
                                   + "&I="      + request.getParameter( "I")
                                   + "&PRES_ID" + request.getParameter( "PRES_ID")
                                   );
    l_out.println( "<br/>");

    //=============================================================================
    // The form
    //=============================================================================
    Vector v_aol_profile_id  = l_db.db().selectNameValueVector( "select aol_profile_id, profile from aol_profile where aol_profile_id = " + l_aol_profile_id);
    //Vector v_rom_profile_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLPackageProfile.rom_profile_lov");
    Vector v_rom_profile_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLPackageProfile.rom_profile_filter_lov", l_aol_profile_id);

    wds_form l_form = new wds_form( l_out, "main", "action_custom_profile_add_roms_p.jsp");
        
    l_form.add( new wds_sel_query( l_form, true,  "Profile",          "AOL_PROFILE_ID",   l_aol_profile_id, true, v_aol_profile_id));
    l_form.add( new wds_sel_query( l_form, false, "ROM Profile",      "rom_profile_id",   "",               true, v_rom_profile_lov));
    l_form.add( new wds_frm_txt(   l_form, "ROM profile dropdown is filtered to show only ROM profiles which are assigned to the partners attached to the display profile."));
    l_form.add( new wds_int(       l_form, false, "ROMs Per Display", "roms_per_display", "",               true, 10, 10));
    l_form.add( new wds_checkbox(  l_form, false, "Active?",          "valid_flag",       "Y",              true));
    
    l_form.addExtraBackButton();
    l_form.addExtraResetButton();
    
    l_form.render_all();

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
