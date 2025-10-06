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
    wds_xml_page l_page = new wds_xml_page (session, request, l_out, "Show Data");

    //=============================================================================	 
    // Page Header
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Page Header</h4>");

    m_pres = new mde_presentation( l_page, Integer.parseInt( request.getParameter( "PRES_ID")), 0);
    if( l_page.isDebug()) m_pres.setDebug( l_out);
    Vector l_screens = m_pres.prepare_screens();
    l_scrn = (mde_screen)l_screens.get( 0);
    l_page.session().generate_bc_html( l_out);

    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Screen Title" + ":</h3>");

    l_out.println( "<div class=\"screen-description\">" + l_scrn.description() + "</div>");
    
    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Page Body goes here</h3>");

    mde_actions l_actions = new mde_actions( m_pres, l_page.getParameterInt( "AID"));
    mde_action_item l_action = l_actions.get_action_item( 0);

    l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                             , wds_utils.decrypt( request.getParameter( "ACTION_PROCEDURE"))
                             , Integer.parseInt( request.getParameter( "ACTION_NUM_PARMS"))
                             );
									   
	// action procedure is: CALE_API_PKG.GET_JOB_TASK_VIEW	   

    if( l_page.isDebug()) l_out.println( "<h3>Page Body goes here, ACTION_PROCEDURE: " + wds_utils.decrypt(request.getParameter( "ACTION_PROCEDURE")) + "</h3>");
    if( l_page.isDebug()) l_out.println( "<h3>Page Body goes here, ACTION_NUM_PARMS: " + request.getParameter( "ACTION_NUM_PARMS") + "</h3>");

    //=============================================================================
    // Get input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters" + "</h3>");

    // procedure get_job_task_view
    // 00) (i_client                in     job_number.client%type
    // 01) ,i_cale_job_id           in     cale_jobs.cale_job_id%type
    // 02) ,i_job_number_id         in     job_number.job_number_id%type
	// 03  ,i_partner_desc          in     varchar2
    // 04) ,i_owner                 in     cale_job_tasks.owner%type
    // 05) ,i_job_task_id           in     cale_job_tasks.job_task_id%type
    // 06) ,i_beg_plan_start_date   in     cale_job_tasks.plan_start_date%type
    // 07) ,i_end_plan_start_date   in     cale_job_tasks.plan_start_date%type
    // 08) ,i_beg_plan_end_date     in     cale_job_tasks.plan_end_date%type
    // 09) ,i_end_plan_end_date     in     cale_job_tasks.plan_end_date%type
    // 10) ,i_beg_actual_start_date in     cale_job_tasks.actual_start_date%type
    // 11) ,i_end_actual_start_date in     cale_job_tasks.actual_start_date%type
    // 12) ,i_beg_actual_end_date   in     cale_job_tasks.actual_end_date%type
    // 13) ,i_end_actual_end_date   in     cale_job_tasks.actual_end_date%type
    // 14) ,i_status                in     cale_jobs.status_ind%type
    // 15) ,i_task_status           in     cale_job_tasks.status%type
    // 16) ,i_user_id               in     cale_job_task_users.user_id%type
    // 17) ,o_sqlcode                  out number
    // 18) ,o_sqlerrm                  out varchar2
    // 19) ,o_task_view_rec            out t_view_ref);

    l_sp.setString(     request.getParameter( "K_0_CLIENT"       ));						      	    // 1 - client
    l_sp.setIntDrop(    request.getParameter( "K_0_CALE_JOB_ID"), wds_form.f_null_option);              // 2
    l_sp.setString(     request.getParameter( "K_0_JOB_NUMBER_ID"));							  	    // 3
    l_sp.setStringDrop( request.getParameter( "K_0_PARTNER"),     wds_form.f_null_option);              // 4
    l_sp.setStringDrop( request.getParameter( "K_0_OWNER"),       wds_form.f_null_option);              // 5
    l_sp.setStringDrop( request.getParameter( "K_0_JOB_TASK_ID"), wds_form.f_null_option);              // 6
    l_sp.setDateBlank(  request.getParameter( "K_0_BEG_PLAN_START_DATE"));                              // 7
    l_sp.setDateBlank(  request.getParameter( "K_0_END_PLAN_START_DATE"));                              // 8
    l_sp.setDateBlank(  request.getParameter( "K_0_BEG_PLAN_END_DATE"));                                // 9
    l_sp.setDateBlank(  request.getParameter( "K_0_END_PLAN_END_DATE"));                                // 10
    l_sp.setDateBlank(  request.getParameter( "K_0_BEG_ACTUAL_START_DATE"));                            // 11
    l_sp.setDateBlank(  request.getParameter( "K_0_END_ACTUAL_START_DATE"));                            // 12
    l_sp.setDateBlank(  request.getParameter( "K_0_BEG_ACTUAL_END_DATE"));                              // 13
    l_sp.setDateBlank(  request.getParameter( "K_0_END_ACTUAL_END_DATE"));                              // 14
    l_sp.setStringDrop( request.getParameter( "K_0_STATUS_IND"),  wds_form.f_null_option);              // 15
    l_sp.setStringDrop( request.getParameter( "K_0_STATUS"),      wds_form.f_null_option);              // 16
    l_sp.setStringDrop( request.getParameter( "K_0_USER_ID"),     wds_form.f_null_option);              // 17

    int i_out_sql_code    = l_sp.setOutInt();											      	    // 18	- int
    int i_out_sql_err_num = l_sp.setOutString();										      	    // 19	- string
    int i_out_cursor      = l_sp.setOutCursor();										      	    // 20	- cursor

    //=============================================================================
    // Execute Query
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Execute Query" + "</h3>");

    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);

    int    l_sqlcode = l_sp.getOutInt( i_out_sql_code);
    String l_sqlerrm = l_sp.getOutString( i_out_sql_err_num );

    if( l_page.isDebug()) l_out.println( "<h3>" + "Execute Query, l_sqlcode = " + l_sqlcode + "</h3>");
    if( l_page.isDebug()) l_out.println( "<h3>" + "Execute Query, l_sqlerrm = " + l_sqlerrm + "</h3>");

    if( l_sqlcode == 0)
    {
        if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 16</h4>");
        wds_query l_cal_events = l_sp.getQuery();
        if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 17</h4>");
        if( l_page.isDebug()) l_cal_events.dump( l_out);

        if( l_cal_events.num_rows() == 0)
            l_out.println( "<div class=\"no-results-found\">No Records Found</div>");
        else
        {
            l_out.println( "<span class=\"job-task-grid\">");
            l_out.println( "<table class=\"calendar-table\" cellspacing=\"0\">");
            l_out.println( "<tr>");
            l_out.println( "<th>Job Name</th>");
            l_out.println( "<th>Task Name</th>");
            l_out.println( "<th>Owner</th>");
            l_out.println( "<th>Est. Start Date</th>");
            l_out.println( "<th>Est. End Date</th>");
            l_out.println( "<th>Task Status</th>");
            l_out.println( "</tr>");
            for( int i = 0; i < l_cal_events.num_rows(); ++i)
            {
                wds_hash l_pk = new wds_hash ();
                l_pk.add( "JOB_TASK_ID", l_cal_events.col( i, 1).getString());

                l_out.println( ( l_cal_events.col( i, 7).getString().equals( "C")
                               ? "<tr class=\"calendar-date-job-task-children\">"
                               : "<tr class=\"calendar-date-job-task-parents\">"
                               ));
                l_out.println( l_cal_events.col( i, 7).getString().equals( "C")
                             ? "<span class=\"calendar-date-job-task-children-title\">"
                             : "<span class=\"calendar-date-job-task-parents-title\">");
                l_out.println( "<td>"
                             + ( l_cal_events.col( i, 7).getString().equals( "C")
                               ? "&nbsp;&nbsp;&nbsp;&nbsp;"
                               : "")
                             + l_cal_events.col( i, 0).getString()
                             + "</td>");
                l_out.println( "</span>");
                l_out.println( l_cal_events.col( i, 7).getString().equals( "C")
                             ? "<span class=\"calendar-date-job-task-children\">"
                             : "<span class=\"calendar-date-job-task-parents\">");
                l_out.println( "<td>"
                             + ( l_cal_events.col( i, 7).getString().equals( "C")
                               ? "<a class=\"calendar-date-job-task-children\" href=\"action_search_results.jsp?PRES_ID=108&AID=" + l_action.wg_screen_action_id() + "&I=" + l_pk.encrypt() + "\">"
                               : "<a class=\"calendar-date-job-task-parents\" href=\"action_search_results.jsp?PRES_ID=108&AID=" + l_action.wg_screen_action_id() + "&I=" + l_pk.encrypt() + "\">")
                             + l_cal_events.col( i, 2).getString()
                             + "</a>"
                             + "</td>");
                for( int k = 3; k < 7; ++k)
                    l_out.println( "<td>"
                                 + ( l_cal_events.col( i, k).isNull()
                                   ? "&nbsp;"
                                   : l_cal_events.col( i, k).getString())
                                 + "</td>");
                l_out.println( "</span>");
                l_out.println( "</tr>");
            }
            l_out.println( "</table>");
            l_out.println( "</span>");
        }
        if( l_page.isDebug()) l_out.println( "<h4>Checkpoint 17</h4>");
    }
    else
    {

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
    wds_properties.GetProperties().process_exception_email( e, "action_custom_jobs_request");
}
finally
{
    if( l_sp != null)
        l_sp.closeStmt();
    if( m_pres != null)
        m_pres.close();
}
%>
