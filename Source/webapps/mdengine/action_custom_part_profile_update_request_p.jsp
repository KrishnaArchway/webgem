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
    // Process action_cutom_package_profile_part.xlt form submission
    //=========================================================================
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmAOLPackageProfile.update_part_status"
                             , 5);

    l_sp.setArray( l_page.getParameterArray( "V_AOL_PROFILE_CATEGORY_ID_"));
    l_sp.setArray( l_page.getParameterArray( "V_LAST_ACTIVE_"));
    l_sp.setArray( l_page.getParameterArray( "V_IS_ACTIVE_"));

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
        l_page.passControl( l_out, "Successfully Updated Partners Status", l_page.session().get_next_to_last_bc_url());
    else
        throw new wds_form_exception ("** UNEXPECTED SQL ERROR: " + l_sp.getOutString( l_iIdxErrm));
    
    //int l_iCount = 1;    
    //while( l_page.parameterExists( "V_AOL_PROFILE_CATEGORY_ID_" + l_iCount))
    //{
    //    String l_new_val = l_page.parameterExists( "V_ACTIVE_" + l_iCount) ? "Y" : "N";
    //    String l_old_val = l_page.getParameterString( "V_LAST_ACTIVE_" + l_iCount);
    //    if( !l_new_val.equals( l_old_val))
    //    {
    //        l_db.db().execute( "update aol_profile_detail "
    //                         + "set valid_flag = '" + l_new_val + "' "
    //                         + "where aol_profile_detail_id = " + l_page.getParameterString( "V_AOL_PROFILE_CATEGORY_ID_" + l_iCount));
    //        if( l_page.isDebug()) l_out.println( "<p>Update SQL " + l_iCount + "</p><pre>" + l_db.db().sql() + "</pre>");
    //    }
    //    ++l_iCount;
    //}
    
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
