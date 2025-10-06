<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,javax.xml.parsers.DocumentBuilderFactory
,javax.xml.parsers.DocumentBuilder
,javax.xml.transform.TransformerFactory
,javax.xml.transform.Transformer
,javax.xml.transform.stream.StreamSource
,javax.xml.transform.stream.StreamResult
,java.io.*
,org.w3c.dom.*
,org.xml.sax.SAXParseException
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream l_out = new mde_skinstream (out);

mde_screen  l_scrn = null;
mde_presentation m_pres = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page l_page = new wds_xml_page (session, request, l_out, "Show Data");
    m_pres = new mde_presentation( l_page, Integer.parseInt( request.getParameter( "PRES_ID")), 0);
    if( l_page.isDebug()) m_pres.setDebug( l_out);
    Vector l_screens = m_pres.prepare_screens();
    l_scrn = (mde_screen)l_screens.get( 0);

    l_page.session().generate_bc_html( l_out);

    l_scrn.header( l_out);

    //=============================================================================
    //=============================================================================
    mde_actions     l_actions = new mde_actions( m_pres, l_page.getParameterInt( "AID"));
    mde_action_item l_action  = l_actions.get_action_item( 0);
    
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
    wds_properties.GetProperties().process_exception_email( e, "action_custom_calendar_request");
}
finally
{
    if( m_pres != null)
        m_pres.close();
}
%>
