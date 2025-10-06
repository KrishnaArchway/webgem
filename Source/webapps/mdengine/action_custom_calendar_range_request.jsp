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

	// action procedure is: CALE_API_PKG.GET_CALENDAR_VIEW	   

    if( l_page.isDebug()) l_out.println( "<h3>Page Body goes here, ACTION_PROCEDURE: " + wds_utils.decrypt(request.getParameter( "ACTION_PROCEDURE")) + "</h3>");
    if( l_page.isDebug()) l_out.println( "<h3>Page Body goes here, ACTION_NUM_PARMS: " + request.getParameter( "ACTION_NUM_PARMS") + "</h3>");

    //=============================================================================
    // Get input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters" + "</h3>");

    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Client" + "</h3>");
    l_sp.setString( request.getParameter( "K_0_CLIENT"));								  // 1 - client

    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Job Number" + "</h3>");
    if( request.getParameter( "K_0_JOB_NUMBER").equals( wds_form.f_null_option))		  // 2 - Job Number
        l_sp.setStringNull();
    else
        l_sp.setString( request.getParameter( "K_0_JOB_NUMBER"));

    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Partner" + "</h3>");
    if( request.getParameter( "K_0_PARTNER").equals( wds_form.f_null_option))			  // 3 - Partner
        l_sp.setStringNull();
    else
        l_sp.setString( request.getParameter( "K_0_PARTNER"));
		
    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Owner" + "</h3>");
    if( request.getParameter( "K_0_OWNER").equals( wds_form.f_null_option))				  // 4 - owner
        l_sp.setStringNull();
    else
        l_sp.setString( request.getParameter( "K_0_OWNER"));

    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Userid" + "</h3>");
    if( request.getParameter( "K_0_USER_ID").equals( wds_form.f_null_option))			  // 5 - userid
        l_sp.setStringNull();
    else
        l_sp.setString( request.getParameter( "K_0_USER_ID"));

    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Start Date" + "</h3>");
    l_sp.setDate( new wds_dateobj( l_page.getParameterString( "K_0_START_DATE")));		  // 6  - start date
    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters End Date" + "</h3>");
    l_sp.setDate( new wds_dateobj( l_page.getParameterString( "K_0_END_DATE")));		  // 7  - end date

    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters Begin Date" + "</h3>");
    int i_out_begin_date  = l_sp.setOutDate();											  // 8	- date
    if( l_page.isDebug()) l_out.println( "<h3>" + "Get Input Parameters End Date" + "</h3>");
    int i_out_end_date    = l_sp.setOutDate();											  // 9	- date
    int i_out_sql_code    = l_sp.setOutInt();											  // 10	- int
    int i_out_sql_err_num = l_sp.setOutString();										  // 11	- string
    int i_out_cursor      = l_sp.setOutCursor();										  // 12	- cursor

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
        wds_query l_cal_events = l_sp.getQuery();
        if( l_page.isDebug()) l_cal_events.dump( l_out);

        wds_dateobj l_cal = l_sp.getOutDate( i_out_begin_date);
        wds_dateobj l_end = l_sp.getOutDate( i_out_end_date  );

        l_cal.zeroTime();
        l_end.zeroTime();
        if( l_page.isDebug())
        {
            l_out.println( "<h4>" + l_cal.dateTimeStr() + ":" + l_cal.dayOfWeek() + "</h4>");
            l_out.println( "<h4>" + l_end.dateTimeStr() + ":" + l_cal.dayOfWeek() + "</h4>");
        }

        l_out.println( "<span class=\"calendar-grid\">");
        l_out.println( "<table class=\"calendar-table\" cellspacing=\"0\">");
        l_out.print( "<tr>");
        for( int i = 1; i < 6; ++i)
            l_out.print( "<th>" + l_cal.dayOfWeek( i) + "</th>");
        l_out.print( "</tr>");

        int l_iCount = 0;
        while(    (!l_cal.dateStr().equals( l_end.dateStr()))
               && (l_iCount < 10000)
             )
        {
            if( l_iCount % 7 == 0)
            	l_out.println( "<tr>");

            if(    ((l_iCount % 7) != 0)
                && ((l_iCount % 7) != 6))
			{
                l_out.println( "<td>");

            	l_out.println( "<span class=\"day-table\">");
            	l_out.println( "<table cellspacing=\"0\"><tr><th>");
            	l_out.println( "<span class=\"calendar-date-text\">" + l_cal.dateStr() + "</span>");
            	l_out.println( "</th></tr><tr><td>");
				
            	l_out.println( "<span class=\"calendar-date-tasks\">");
            	for( int k = 0; k < l_cal_events.num_rows(); ++k)
            	{
            	    wds_sstream l_oss = new wds_sstream ();
            	    String l_task_date = l_cal_events.col( k, 4).getString();
            	    if( l_cal.dateStr().equals( l_task_date))
            	    {
            	        wds_hash l_pk = new wds_hash ();
            	        l_pk.add( "JOB_TASK_ID", l_cal_events.col( k, 2).getString());
				
            	        l_oss.print( "<img src=\"images/red_dot.gif\" alt=\""
            	                        + "Job Name: "
            	                        + l_cal_events.col( k, 0).getString()
            	                        + "&#10;"
            	                        + "Job Status: "
            	                        + l_cal_events.col( k, 1).getString()
            	                        + "&#10;"
            	                        + "Task Name: "
            	                        + l_cal_events.col( k, 3).getString()
            	                        + "&#10;"
            	                        + "Task Status: "
            	                        + l_cal_events.col( k, 5).getString()
            	                        + "\">&nbsp;");
				
            	        l_oss.print( "<a href=\"action_search_results.jsp?PRES_ID=108&AID=" + l_action.wg_screen_action_id() + "&I=" + l_pk.encrypt() + "\">");
            	        l_oss.print( l_cal_events.col( k, 0).getString());
            	        l_oss.print( ":");
            	        l_oss.print( l_cal_events.col( k, 3).getString());
            	        l_oss.print( "</a>");
            	        l_oss.println( "<br/>");
            	    }
            	    l_out.println( l_oss.str());
				
            	}
            	l_out.println( "</span>");
            	l_out.println( "</td></tr></table>");
            	l_out.println( "</span>");
				
            	l_out.println( "</td>");
			}

            if( (l_iCount % 7) == 6)
                l_out.println( "</tr>");

            l_cal.addDays( 1);
            l_iCount++;
        }

        if( l_iCount % 7 == 1)
            l_out.println( "</tr>");
        
        l_out.println( "</table>");
        l_out.println( "</span>");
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
    wds_properties.GetProperties().process_exception_email( e, "action_custom_calendar_range_request");
}
finally
{
    if( l_sp != null)
        l_sp.closeStmt();
    if( m_pres != null)
        m_pres.close();
}    
%>
