<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<script  src="csjs/new_profile.js"><b></b></script>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    return copyProfileVerify( p_form, p_force);
}
-->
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
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Copy Profile</div>");

    l_page.session().popAdjustList( 3);
    l_page.addCustomPageBreadCrumbs( l_out
                                   , "APROCPY"
                                   , "Update ROMs Screen"
                                   , "action_custom_rom_profile_update_request.jsp"
                                   + "?AID="    + request.getParameter( "AID")
                                   + "&I="      + request.getParameter( "I")
                                   + "&PRES_ID" + request.getParameter( "PRES_ID")
                                   );
    l_out.println( "<br/>");

    //=============================================================================
    // The form
    //=============================================================================
    Vector v_aol_profile_id  = l_db.db().selectNameValueVector( "select aol_profile_id, profile from aol_profile where aol_profile_id = " + l_aol_profile_id);
    Vector v_rom_profile_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLPackageProfile.rom_profile_lov");
    Vector v_profile_group   = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmAOLPackageProfile.profile_group_lov");
    Vector v_profile_type    = new Vector ();
    v_profile_type.add( new wds_ro_pair( "R", "ROM"));
    v_profile_type.add( new wds_ro_pair( "D", "Display"));

    wds_form l_form = new wds_form( l_out, "main", "action_custom_profile_copy_profile_p.jsp");
        
    l_form.add( new wds_sel_query( l_form, true,  "Existing Profile",                                           "OLD_AOL_PROFILE_ID",       l_aol_profile_id, true,  v_aol_profile_id));
    l_form.add( new wds_text(      l_form, false, "New Profile Name",                                           "PROFILE",                  "",               true,  40));
    l_form.add( new wds_text(      l_form, false, "New Profile Abbreviation",                                   "ABBREVIATION",             "",               true,  10));
    l_form.add( new wds_int(       l_form, false, "Ship U of M",                                                "SHIP_UOFM",                "",               true,  10));
    l_form.add( new wds_int(       l_form, false, "ROM per box",                                                "ROM_PER_BOX",              "",               true,  10));
    l_form.add( new wds_int(       l_form, false, "ROM per Display",                                            "ROM_PER_DISPLAY",          "",               true,  10));
    l_form.add( new wds_sel_query( l_form, true,  "Profile Type",                                               "PROFILE_TYPE",             "",               true,  v_profile_type));
    l_form.add( new wds_checkbox(  l_form, true,  "Refillable?",                                                "refillable_flag",          "",               true));
    l_form.add( new wds_sel_query( l_form, false, "Profile Group",                                              "PROFILE_GROUP_ID",         "",               false, v_profile_group));
    l_form.add( new wds_checkbox(  l_form, true,  "Are the ROMs included in the display?",                      "included_flag",            "",               true));
    l_form.add( new wds_checkbox(  l_form, false, "Should these ROMs be included in Store Limit Calculations?", "store_limit_include_flag", "",               true));
    l_form.add( new wds_checkbox(  l_form, false, "Active?",                                                    "valid_flag",               "",               true));
    
    wds_query l_vector = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                   , "frmAOLPackageProfile.copy_values"
                                                   , l_aol_profile_id);
    if( l_page.isDebug()) l_vector.dump( l_out, "l_vector");
    l_form.load_values( l_vector);
    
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
