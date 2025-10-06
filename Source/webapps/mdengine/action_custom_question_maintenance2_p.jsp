<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script  src="csjs/aol_question_maintenance.js"><b></b></script>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;

try
{
    String l_profile_field = "PROFILE_ID_1";
    
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    //=========================================================================
    // Page title and breadcrumbs...
    //=========================================================================
    l_page.addCustomPageBreadCrumbs( l_out, "QUESMAIN", "Question Maintenance", "action_custom_question_maintenance.jsp");
    l_out.println( "<div class=\"screen-description\">Question Maintenance</div>");
    
    Vector l_job_ids            = l_page.getParameterArray( "JOB_ID_");
    Vector l_ques_nums          = l_page.getParameterArray( "QUES_NUM_");

    Vector l_new_close_date     = l_page.getParameterArray( "CLOSE_DATE_");
    Vector l_old_close_date     = l_page.getParameterArray( "OLD_CLOSE_DATE_");
    
    Vector l_gen_ord            = l_page.getParameterArray( "GEN_ORD_",     wds_form.f_null_option);
    Vector l_old_gen_ord        = l_page.getParameterArray( "OLD_GEN_ORD_", wds_form.f_null_option);

    Vector l_new_open_date      = l_page.getParameterArray( "OPEN_DATE_");
    Vector l_old_open_date      = l_page.getParameterArray( "OLD_OPEN_DATE_");
    

    Vector l_new_profile_id     = null;
    Vector l_old_profile_id     = null;
    Vector l_new_profile_active = null;
    Vector l_old_profile_active = null;

    if( l_page.parameterExists( l_profile_field))
    {
        l_new_profile_id     = l_page.getParameterArray( "PROFILE_ID_", wds_form.f_null_option);
        l_old_profile_id     = l_page.getParameterArray( "OLD_PROFILE_ID_");

        l_new_profile_active = l_page.getParameterArray( "PROFILE_ACTIVE_");
        l_old_profile_active = l_page.getParameterArray( "OLD_PROFILE_ACTIVE_");
    }

    if( l_page.isDebug())
    {
        l_out.println( "<h4>l_job_ids.size(): "             + l_job_ids.size()             + "</h4>");
        l_out.println( "<h4>l_ques_nums.size(): "           + l_ques_nums.size()           + "</h4>");
        l_out.println( "<h4>l_new_close_date.size(): "      + l_new_close_date.size()      + "</h4>");
        l_out.println( "<h4>l_new_close_date.size(): "      + l_new_close_date.size()      + "</h4>");
        l_out.println( "<h4>l_old_close_date.size(): "      + l_old_close_date.size()      + "</h4>");
        l_out.println( "<h4>l_gen_ord.size(): "             + l_gen_ord.size()             + "</h4>");
        l_out.println( "<h4>l_old_gen_ord.size(): "         + l_old_gen_ord.size()         + "</h4>");
        l_out.println( "<h4>l_new_open_date.size(): "       + l_new_open_date.size()       + "</h4>");
        if( l_page.parameterExists( l_profile_field))
        {
            l_out.println( "<h4>l_new_profile_id.size(): "      + l_new_profile_id.size()      + "</h4>");
            l_out.println( "<h4>l_old_profile_id.size(): "      + l_old_profile_id.size()      + "</h4>");
            l_out.println( "<h4>l_new_profile_active.size(): "  + l_new_profile_active.size()  + "</h4>");
            l_out.println( "<h4>l_old_profile_active.size(): "  + l_old_profile_active.size()  + "</h4>");
        }
    }
    
    //=========================================================================
    // Convert to a matrix of returned values.
    //=========================================================================
    Vector l_matrix_vec = new Vector ();
    l_matrix_vec.add( l_job_ids);
    l_matrix_vec.add( l_ques_nums);
    l_matrix_vec.add( l_new_close_date );
    l_matrix_vec.add( l_old_close_date );
    l_matrix_vec.add( l_gen_ord);
    l_matrix_vec.add( l_old_gen_ord);
    l_matrix_vec.add( l_new_open_date);
    l_matrix_vec.add( l_old_open_date);
    
    wds_query l_matrix = new wds_query (l_matrix_vec);
    if( l_page.isDebug()) l_matrix.dump( l_out, "Coalated Matrix");
    
    wds_query l_profiles = null;
    if( l_page.parameterExists( l_profile_field))
    {
        Vector l_profile_vec = new Vector();
        l_profile_vec.add( l_new_profile_id);
        l_profile_vec.add( l_old_profile_id);
        l_profile_vec.add( l_new_profile_active);
        l_profile_vec.add( l_old_profile_active);
        l_profiles = new wds_query (l_profile_vec);
        if( l_page.isDebug()) l_profiles.dump( l_out, "Coalated Profile Matrix");
    }
        
    //=========================================================================
    // Pass the rest to the back end.
    //=========================================================================
    l_sp = new wds_oracle_sp( l_db.get_base_connection()
                            , "frmMetaAOLQuesMaint.wg_save"
                            , l_page.parameterExists( l_profile_field) ? 20 : 14);
                            
    l_sp.setString(      l_page.getParameter( "CLIENT"));
    l_sp.setString(      l_page.getParameter( "PARTNER"));
    l_sp.setStringDrop(  l_page.getParameter( "CYCLE"), wds_form.f_null_option);
    l_sp.setStringBlank( l_page.getParameter( "QUES_END_DATE"));
    if( l_page.parameterExists( l_profile_field))
    {
    l_sp.setString(      l_page.getParameter( "PROFILE_JOB_NUMBER_ID"));
    l_sp.setString(      l_page.getParameter( "PROFILE_QUESTION_NUMBER"));
    }
    
    l_sp.setMatrix(      l_matrix);
    if( l_page.parameterExists( l_profile_field))
    l_sp.setMatrix(      l_profiles);
    
    int l_iSQLCode = l_sp.setOutInt();
    int l_iSQLErrm = l_sp.setOutString();
    
    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    
    int    l_SQLCode = l_sp.getOutInt(    l_iSQLCode);
    String l_SQLErrm = l_sp.getOutString( l_iSQLErrm);
    
    if( l_page.isDebug()) l_out.println( "<h3>wg_save returns (" + l_SQLCode + ", " + l_SQLErrm + ")</h3>");
    
    if( l_SQLCode == 0)
    {
        // The save worked.
        wds_hash l_hash = new wds_hash ();
        
        l_hash.add( "CLIENT",          l_page.getParameterString( "CLIENT"));
        l_hash.add( "PARTNER",         l_page.getParameterString( "PARTNER"));
        l_hash.add( "CYCLE",           l_page.getParameterString( "CYCLE"));
        l_hash.add( "QUES_END_DATE",   l_page.getParameterString( "QUES_END_DATE"));
        if( l_page.parameterExists( "PROFILE_JOB_NUMBER_ID"))
        {
        l_hash.add( "JOB_NUMBER_ID",   l_page.getParameterString( "PROFILE_JOB_NUMBER_ID"));
        l_hash.add( "QUESTION_NUMBER", l_page.getParameterString( "PROFILE_QUESTION_NUMBER"));
        }
        l_hash.add( "changes_applied", "Y");
        String l_url = "action_custom_question_maintenance_p.jsp?I=" + l_hash.encrypt();
        
        wds_html_page.forwardURL( session, request, response, out, l_url);
    }
    else
        throw new mde_grid_exception ("** UNEXPECTED: failure calling frmMetaAOLQuesMaint.wg_save.");
                            
    //=========================================================================
    // End of page
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>End of Page</h3>");
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_matrix_exception e)
{
    //=========================================================================
    // This will trap any of the matrix and vector functions used in loading
    // the form.
    //=========================================================================
    String l_errMsg = e.getMessage();
    l_out.println( "<div class=\"known-exception-text\">");
    if( l_errMsg.indexOf( "|") != -1)
    {
        Vector l_messages = wds_utils.split( l_errMsg, "|");
        l_out.println( "<ul>");
        for( int i = 0; i < l_messages.size(); ++i)
            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
        l_out.println( "</ul>");

    }
    else
        l_out.println( l_errMsg);
    l_out.println( "</div>");

    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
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
