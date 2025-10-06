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
mde_skinstream   l_out  = new mde_skinstream (out);
mde_screen       l_scrn = null;
mde_presentation m_pres = null;
wds_oracle_sp    l_sp   = null;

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

    l_out.println( "<div class=\"screen-description\">" + l_scrn.description() + "</div>");

    //=============================================================================
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP 1</h1>");
    mde_actions     l_actions = new mde_actions( m_pres, l_page.getParameterInt( "AID"));
    if( l_page.isDebug()) l_out.println( "<h1>CP 2</h1>");
    mde_action_item l_action  = l_actions.get_action_item( 0);
    if( l_page.isDebug()) l_out.println( "<h1>CP 3</h1>");

    l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                             , l_scrn.action_procedure()
                             , Integer.parseInt( l_scrn.action_num_parms())
                             );

    if( l_page.isDebug()) l_out.println( "<h1>CP 4</h1>");

    int l_iOutIdx = l_scrn.get_proc_filled( request, l_sp, "K_0");
    if( l_page.isDebug()) l_out.println( "<h1>CP 5</h1>");

    if( l_page.isDebug()) l_sp.dump( l_out);
    if( l_page.isDebug()) l_out.println( "<h1>CP 6</h1>");
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    if( l_page.isDebug()) l_out.println( "<h1>CP 7</h1>");

    int    l_sqlcode = l_sp.getOutInt(    l_iOutIdx);
    if( l_page.isDebug()) l_out.println( "<h1>CP 8</h1>");
    String l_sqlerrm = l_sp.getOutString( l_iOutIdx + 1);
    if( l_page.isDebug()) l_out.println( "<h1>CP 9</h1>");

    if( l_sqlcode >= 0)
    {
        l_out.println( "<h1>Sucessfully Executed</h1>");
        l_out.println( "<h4>Code: " + l_sqlcode + "</h4>");
        l_out.println( "<h4>Code: " + l_sqlerrm + "</h4>");
    }
    else
    {
        l_out.println( "<h1>Error during Execution:</h1>");
        l_out.println( "<h4>Code: " + l_sqlcode + "</h4>");
        l_out.println( "<h4>Code: " + l_sqlerrm + "</h4>");
    }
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
    wds_properties.GetProperties().process_exception_email( e, "action_custom_proc_exec");
}
finally
{
    if( l_sp != null)
        l_sp.closeStmt();
    if( m_pres != null)
        m_pres.close();
}
%>
