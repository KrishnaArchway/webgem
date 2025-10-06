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
    
    if( l_screens.size() != 1)
        throw new wds_form_exception ("This action or action class action_add_request is intended to run with a presentation with one screen.");

    //=====================================================================
    // Get the screen and the query of values from the screen...
    //=====================================================================
    l_scrn = (mde_screen)l_screens.get( 0);

    l_page.session().generate_bc_html( l_out);

    l_scrn.header( l_out);

    //=========================================================================
    //=========================================================================
    mde_actions     l_page_actions = l_scrn.get_page_actions();
    if( l_page.isDebug()) l_page_actions.dump( l_out);
    //if( l_page_actions.num_rows() != 1)
    //    throw new wds_form_exception ("There can only be on action for this screen: " + l_scrn.wg_screen_id());
    mde_action_item l_action       = l_page_actions.get_action_item( 0);

    if( m_pres != null)
    {
        m_pres.close();
        m_pres = null;
    }
    m_pres = new mde_presentation( l_page, Integer.parseInt( l_action.wg_presentation_id()), 0);
    if( l_page.isDebug()) m_pres.setDebug( l_out);
    if( l_page.isDebug()) m_pres.dump( l_out);
    l_screens = m_pres.prepare_screens();
    if( l_screens.size() != 1)
        throw new wds_form_exception ("(2) This action or action class action_add_request is intended to run with a presentation with one screen.");
    
    //=========================================================================
    // Now we have the second presentation that we are really looking at for
    // this page
    //=========================================================================
    l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                             , l_scrn.action_procedure()
                             , Integer.parseInt( l_scrn.action_num_parms())
                             );
    int l_iOutIdx = l_scrn.get_proc_cur_filled( request, l_sp, "K_0");
    if( l_page.isDebug()) l_out.println( "<h1>CP 1: " + l_iOutIdx + "</h1>");
    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    if( l_page.isDebug()) l_out.println( "<h1>CP 2</h1>");

    int    l_sqlcode = l_sp.getOutInt(    l_iOutIdx);
    if( l_page.isDebug()) l_out.println( "<h1>CP 3: " + l_sqlcode + "</h1>");
    String l_sqlerrm = l_sp.getOutString( l_iOutIdx + 1);
    if( l_page.isDebug()) l_out.println( "<h1>CP 4: " + l_sqlerrm + "</h1>");

    wds_query l_value_hash = l_sp.getQuery();
    if( l_page.isDebug()) l_value_hash.dump( l_out);
        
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
    if( l_sp != null)
        l_sp.closeStmt();
    if( m_pres != null)
        m_pres.close();
}
%>
