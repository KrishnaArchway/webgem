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
    l_out.println( "<div class=\"screen-description\">Update Partners Screen</div>");

    l_page.session().popAdjustList( 3);
    l_page.addCustomPageBreadCrumbs( l_out
                                   , "ACPPUR"
                                   , "Update Partners Screen"
                                   , "action_custom_part_profile_update_request.jsp"
                                   + "?AID="    + request.getParameter( "AID")
                                   + "&I="      + request.getParameter( "I")
                                   + "&PRES_ID" + request.getParameter( "PRES_ID")
                                   );
    l_out.println( "<br/>");

    //=========================================================================
    //=========================================================================
    // Get the header information
    //=========================================================================
    //=========================================================================
    wds_query l_vector = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                   , "frmAOLPackageProfile.aol_packages_search_id"
                                                   , l_aol_profile_id);
    Vector l_partners = wds_utils.split( l_vector.col( 0, 9).getString(), "|");
    l_vector.col( 0, 9).changeValue( "");
    if( l_page.isDebug()) l_vector.dump( l_out, "l_vector");
    wds_xml_query l_vector_xml_query = new wds_xml_query (l_vector);
    wds_xml_doc   l_vector_xml_doc   = l_vector_xml_query.get_wds_xml_doc();

    //=========================================================================
    // Here, we are going to make one of the columns have nested sub-nodes.
    //=========================================================================
    Element  l_root          = l_vector_xml_doc.getDocumentElement();
    Element  l_partner_list  = l_vector_xml_doc.createElement( "partners");
    for( int i = 0; i < l_partners.size(); ++i)
    {
        Text    l_textNode = l_vector_xml_doc.createTextNode( (String)l_partners.get( i));
        Element l_partner  = l_vector_xml_doc.createElement( "partner");
        l_partner.appendChild( l_textNode);
        l_partner_list.appendChild( l_partner);
    }
    l_root.appendChild( l_partner_list);

    String l_tx_file1 = l_page.properties().http_base() + "/xlt/action_cutom_package_profile_record.xlt";
    if( l_page.isDebug()) l_out.println( "<h5>l_tx_file1</h5><pre>" + l_tx_file1 + "</pre>");
    if( l_page.isDebug()) l_vector_xml_doc.dump( l_out, "l_vector_xml_doc");
    l_vector_xml_doc.transform( l_tx_file1, l_out.getWriter());

    //=========================================================================
    //=========================================================================
    // The the main matrix information.
    //=========================================================================
    //=========================================================================
    wds_query l_profiles = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                     , "frmAOLPackageProfile.partner_profile_matrix"
                                                     , l_aol_profile_id);
    if( l_page.isDebug()) l_profiles.dump( l_out, "l_profiles");
    wds_xml_query l_profiles_xml_query = new wds_xml_query (l_profiles);
    wds_xml_doc   l_profiles_xml_doc   = l_profiles_xml_query.get_wds_xml_doc();
    if( l_page.isDebug()) l_profiles_xml_doc.dump( l_out, "l_profiles_xml_doc");
    String l_tx_file2 = l_page.properties().http_base() + "/xlt/action_cutom_package_profile_part.xlt";
    if( l_page.isDebug()) l_out.println( "<h5>l_tx_file2</h5><pre>" + l_tx_file2 + "</pre>");
    l_profiles_xml_doc.transform( l_tx_file2, l_out.getWriter());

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
