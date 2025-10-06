<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_screen      l_scrn = null;
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_db   = new mde_custom_page (l_page, l_out);

    l_out.println( "<h1>Code goes here</h1>");

    //=============================================================================
    // The Query
    //
    // Use
    //
    //  l_sp = new wds_oracle_sp( l_db.get_base_connection(), a_proc_name, a_num_params);
    //
    // To execute stored procedures, and the below for select queries.
    // For various dabase operations use
    //
    //=============================================================================
    wds_query l_test_query = l_db.db().select( "select 'x' from dual");
    l_out.println( "<h4>Test database connection</h4>");
    if( l_page.isDebug()) l_test_query.dump( l_out);
    
    //=========================================================================
    // Create the initial form
    //=========================================================================
    wds_form l_form = new wds_form ( l_out, "f1", "action_custom_stul_p.jsp");
    boolean l_bRO = false;

    wds_element l_e = null;        
    l_form.add( l_e = new wds_text(      l_form, l_bRO, "Contact Name", "contact_name", "", true, 50));
    l_form.add( l_e = new wds_phone_num( l_form, l_bRO, "Phone Number", "phone_num",    "", false));
    l_e.setAppend();
    
    Vector l_cat_descr = l_db.db().selectNameValueVector( "select 'C1', 'Value 1' from dual "
                                                   + "union "
                                               + "select 'C2', 'Value 2' from dual ");
    l_form.add( l_e = new wds_sel_query( l_form, l_bRO, "Sction",            "category_id",  "",  false, l_cat_descr));
    l_form.add( l_e = new wds_text(      l_form, l_bRO, "Program Name",      "program_name", "",  true, 50));
    l_form.add( l_e = new wds_date(      l_form, l_bRO, "Distribution Date", "dist_date",    "",  true));
    l_e.setAppend();
    
    l_form.render_all();
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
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
    if(    wds_properties.GetProperties().show_unknown_exceptions()
        || (l_scrn == null))
    {
        l_out.println( "<h2>System Error</h2>");
        if( wds_properties.GetProperties().show_unknown_exceptions())
        {
            l_out.println( "<h2>Illegal</h2>");
            l_out.println( "<div class=\"known-exception-text\">"
                         + (l_scrn == null ? "l_scrn == null" : l_scrn.process_error( e.getMessage()).output_error_text())
                         + "</div>");
            l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
            l_out.println( "<pre>");
            l_out.dumpStackTrace( e);
            l_out.println( "</pre>");
        }
    }
    else
    {
        l_out.println( "<h2>Illegal</h2>");
        l_out.println( "<div class=\"known-exception-text\">"
                     + l_scrn.process_error( e.getMessage()).output_error_text()
                     + "</div>");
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
