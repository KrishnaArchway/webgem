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
    mde_actions l_actions = new mde_actions( m_pres, l_page.getParameterInt( "AID"));
    mde_action_item l_action = l_actions.get_action_item( 0);

    l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                             , wds_utils.decrypt( request.getParameter( "ACTION_PROCEDURE"))
                             , Integer.parseInt( request.getParameter( "ACTION_NUM_PARMS")));
    l_sp.setAutoCommit( false);
    // procedure get_job_task_view
    // 00) (i_client                in     job_number.client%type
    // 01) ,i_cale_job_id           in     cale_jobs.cale_job_id%type
    // 02) ,i_job_number_id         in     job_number.job_number_id%type
    // 03) ,i_owner                 in     cale_job_tasks.owner%type
    // 04) ,i_job_task_id           in     cale_job_tasks.job_task_id%type
    // 05) ,i_beg_plan_start_date   in     cale_job_tasks.plan_start_date%type
    // 06) ,i_end_plan_start_date   in     cale_job_tasks.plan_start_date%type
    // 07) ,i_beg_plan_end_date     in     cale_job_tasks.plan_end_date%type
    // 08) ,i_end_plan_end_date     in     cale_job_tasks.plan_end_date%type
    // 09) ,i_beg_actual_start_date in     cale_job_tasks.actual_start_date%type
    // 10) ,i_end_actual_start_date in     cale_job_tasks.actual_start_date%type
    // 11) ,i_beg_actual_end_date   in     cale_job_tasks.actual_end_date%type
    // 12) ,i_end_actual_end_date   in     cale_job_tasks.actual_end_date%type
    // 13) ,i_status                in     cale_jobs.status_ind%type
    // 14) ,i_task_status           in     cale_job_tasks.status%type
    // 15) ,i_user_id               in     cale_job_task_users.user_id%type
    // 16) ,o_sqlcode                  out number
    // 17) ,o_sqlerrm                  out varchar2
    // 18) ,o_task_view_rec            out t_view_ref);

    mde_screen.setListString( l_sp, new wds_hash( request), "K_0_INTERNAL_FLAG");

    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 1</h4>");
    l_sp.setOutInt();
    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 10</h4>");
    l_sp.setOutString();
    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 11</h4>");
    l_sp.setOutCursor();
    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 12</h4>");

    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);

    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 13</h4>");
    int    l_sqlcode = 0 + l_sp.getOutInt( l_sp.num_params() - 2);
    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 14:" + l_sqlcode + "</h4>");
    String l_sqlerrm = l_sp.getOutString( l_sp.num_params() - 1);
    if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 15:" + l_sqlerrm + "</h4>");

    if( l_sqlcode == 0)
    {
        if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 16</h4>");
        wds_query l_menu_pres = l_sp.getQuery();
        if( l_menu_pres.num_rows() == 0)
            l_out.println( "<div class=\"no-results-found\">No Records Found</div>");
        else
        {
            //l_out.println( "<div class=\"no-results-found\">Records Found !!</div>");
            for( int i = 0; i < l_menu_pres.num_rows(); ++i)
            {
                if( i == 0)
                {
                    l_out.println( "<span class=\"job-task-grid\">");
                    l_out.println( "<table class=\"calendar-table\" cellspacing=\"0\">");
                    l_out.println( "<tr>");
                    l_out.println( "<th>Action ID</th>");
                    l_out.println( "<th>Action Method</th>");
                    l_out.println( "<th>Active</th>");
                    l_out.println( "<th>Internal</th>");
                    l_out.println( "</tr>");
                }
                l_out.println( "<span class=\"action-header\">");
                l_out.println( "<tr>");
                l_out.println( "<td style=\"text-align: center;\">" + l_menu_pres.col( i, 0).getString() + "</th>");
                l_out.println( "<td>" + l_menu_pres.col( i, 1).getString() + "</th>");
                l_out.println( "<td style=\"text-align: center;\">" + l_menu_pres.col( i, 4).getString() + "</th>");
                l_out.println( "<td>" + l_menu_pres.col( i, 9).getString() + "</th>");
                l_out.println( "</tr>");
                l_out.println( "</span>");

                l_out.println( "<tr>");
                    l_out.println( "<td colspan=\"4\" class=\"action-short-descr\">" + l_menu_pres.col( i, 2).getString() + "</th>");
                l_out.println( "<tr>");

                l_out.println( "<tr>");
                    l_out.println( "<td colspan=\"4\" class=\"action-description\">" + l_menu_pres.col( i, 3).getString() + "</th>");
                l_out.println( "<tr>");
            }
            if( l_menu_pres.num_rows() > 0)
                l_out.println( "</table>");
        }
    }
    else
    {
        //l_out.println( "<div class=\"breadcrumb-links\">");
        //l_out.println( "<a href=\"" + wds_utils.decrypt( l_page.getParameterString( "R")) + "\">Back</a><br/>");
        //l_out.println( "</div>");

        l_out.println( "<h2>Illegal</h2>");
        l_out.println( "<div class=\"known-exception-text\">"
                     + l_scrn.process_error( "" + l_sqlcode).output_error_text()
                     + "</div>");

        if( wds_properties.GetProperties().show_unknown_exceptions())
            l_out.println( "<h4>Error</h4><p>" + l_sqlcode + "</p>");
    }
    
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
    if( m_pres != null)
        m_pres.close();
}
%>
