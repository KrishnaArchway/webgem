<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moref1Checks( p_form, p_force)
{
    dalert( 'moref1Checks');

    if( p_force == true)
        return '';
        
    dalert( 'moreMainChecks Called p_force: ' + ( p_force == null
                                                ? 'null'
                                                : ( p_force == true
                                                  ? 'true'
                                                  : 'false')));
    if( !confirm( 'Are you sure you want to release this Push?'))
        return 'Release Request Canceled';
    if( !isNumeric( document.pstf1.EST_NUM_ORD.value))
        return 'Push cannot be released until the number of Orders has been calculated.  Please run the "Summary Email" first.'
    return '';
}
</script>
<%
String l_client         = "1";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Push Release</div>");
    
    String l_im_push_request_id = "0";
    if( l_page.parameterExists( "IM_PUSH_REQUEST_ID"))
        l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID").equals( wds_form.f_null_option)
                             ? "0"
                             : l_page.getParameterString( "IM_PUSH_REQUEST_ID")
                             ;
    if( l_page.isDebug()) l_out.println( "<h4>l_im_push_request_id: " + l_im_push_request_id + "</h4>");
	String l_onChange = " onChange=\"dalert('x1'); document.pstf1.action = "
  					  + "'action_custom_push_order_release.jsp?self=Y'; dalert('x2:'+this.form.action);"
  					  + "processf1(this.form, true); dalert('x3');\" "
					  ;

    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    wds_form l_form = new wds_form (l_out, "f1", "action_custom_push_order_release_p.jsp");

    Vector l_im_push_request_id_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmGMPushOrders.process_push_id_lov");

    if( l_im_push_request_id_lov.size() == 0)
        l_out.println( "<h3>There are no Push Request items ready to be released</h3>");
    else
    {
        wds_element l_e = null;    
        l_form.add( l_e = new wds_sel_query_nf( l_form, false, "Push ID",               "im_push_request_id", "", true, l_im_push_request_id_lov));
        l_e.setMoreAttrib( l_onChange);
        l_form.add( l_e = new wds_text(         l_form, true,  "Job Number",            "job_number",         "", false, 40, 120));
        l_form.add( l_e = new wds_text(         l_form, true,  "Owners Name",           "owners_name",        "", false, 28, 60));
        l_form.add( l_e = new wds_text(         l_form, true,  "Contact Name",          "contact_name",       "", false, 28, 60));
        l_form.add( l_e = new wds_text(         l_form, true,  "Contact Phone",         "contact_phone",      "", false, 18, 60));
        l_form.add( l_e = new wds_text(         l_form, true,  "Contact Email",         "contact_email",      "", false, 18, 60));
        l_form.add( l_e = new wds_text(         l_form, true,  "Date Approved",         "date_approved",      "", false, 10));
        l_form.add( l_e = new wds_text(         l_form, true,  "Approved By",           "approved_by",        "", false, 28, 60));
        l_e.setAppend();
        l_form.add( l_e = new wds_text(         l_form, true,  "Est. Number of Orders", "est_num_ord",        "", false, 25));

        if( !l_im_push_request_id.equals( "0"))    
            l_form.addButton( "release_push", "Release Push", "", "");
        l_form.addButton( "exit", "Back", "", "", "location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
        
        if( !l_im_push_request_id.equals( "0"))
        {
            wds_query l_load_form = wds_oracle_sp.get_cursor_1( l_db.get_base_connection(), "frmGMPushOrders.get_release_info", l_im_push_request_id);
            if( l_page.isDebug()) l_load_form.dump( l_out, "frmGMPushOrders.get_release_info");
            if( l_load_form.num_rows() != 1)
                throw new wds_form_exception ("** UNEXPECTED: Did not get one record for call to frmGMPushOrders.get_release_info(" + l_im_push_request_id + ")");
            l_form.load_values_by_name( l_load_form, 0);
        }
        
        l_form.render_all();

        l_out.println( "<div class=\"push-warning-text\">");
        l_out.println( "<p>WARNING:  This process will tie up system resources and should not be");
        l_out.println( "used for large quantity pushes.</p>\n");
        l_out.println( "<p>Do not use unless it is an emergency and you have Management approval.</p>");
        l_out.println( "</div>");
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
    if( l_db != null)
        l_db.close();
}
%>
