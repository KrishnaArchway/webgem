<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.io.*
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream l_out = new mde_skinstream (out);
wds_html_page.isDebug( request, session);
mde_screen l_scrn  = null;
mde_tests  l_tests = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_out.println( "<h1>Hello There</h1>");

    l_tests = new mde_tests( l_out);
    l_out.println( "<pre>");
    //l_tests.calculate_times( 101);
    l_tests.edge_analysis( 297);
    l_out.println( "</pre>");
    //mde_tests l_tests = new com.wds.mde.mde_tests( l_out);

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
}
finally
{
    if( l_tests != null)
        l_tests.close();
}
%>
