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
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Page title and breadcrumbs...
    //=========================================================================
    l_page.addCustomPageBreadCrumbs( l_out, "QUESMAIN", "Question Maintenance", "action_custom_question_maintenance.jsp");
    l_out.println( "<div class=\"screen-description\">Question Maintenance</div>");

    if( l_page.parameterExists( "CHANGES_APPLIED"))
        l_out.println( "<div class=\"changes-applied-text\">CHANGES APPLIED</div>");

    //=========================================================================
    // Dependent Variables
    //=========================================================================
    String l_client  = "195";
    String l_partner = l_page.getParameterString( "PARTNER");

    if( l_page.isDebug())
    {
        l_out.println( "<table cellspacing=\"0\" class=\"data-table\">");
        l_out.println( "<tr><th>client</th><td>"  + l_client  + "</td></tr>");
        l_out.println( "<tr><th>partner</th><td>" + l_partner + "</td></tr>");
        l_out.println( "</table>");
    }

    //=========================================================================
    //=========================================================================
    // Create the search form
    //=========================================================================
    //=========================================================================
    wds_form l_form = new wds_form( l_out, "main", "action_custom_question_maintenance.jsp");

    String l_onChange = " onChange=\"document.pst" + l_form.form_name() + ".action = 'action_custom_question_maintenance.jsp?self=Y'; "
  					  + "process" + l_form.form_name() + "(this.form, true); dalert('x3');\" "
					  ;

    //=========================================================================
    // Vectors for the drop downs
    //=========================================================================
    Vector l_client_lov  = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmMetaAOLQuesMaint.client_lov");
    Vector l_partner_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmMetaAOLQuesMaint.partner_lov", l_client);
    Vector l_cycle_lov   = wds_oracle_sp.get_dd_2( l_db.get_base_connection(), "frmMetaAOLQuesMaint.cycle_lov",   l_client, l_partner);

    wds_element   e = null;
    wds_sel_query s = null;
    l_form.add( s = new wds_sel_query( l_form, true,  "Client",              "client",        l_client, true,  l_client_lov));
    s.set_null( wds_form.f_null_option, "*ALL");
    l_form.add( s = new wds_sel_query( l_form, false, "Partner",             "partner",       "",       true,  l_partner_lov));
	s.setMoreAttrib( l_onChange );
    l_form.add( s = new wds_sel_query( l_form, false, "* Cycle",             "cycle",         "",       false, l_cycle_lov));
    s.set_null( wds_form.f_null_option, "*ALL");
    s.setHelpText( "Only cycles that have not closed are displayed.");
    l_form.add( e = new wds_date(      l_form, false, "Question End Date",   "ques_end_date", "",       false));

  //l_form.add(     new wds_frm_txt( l_form, "* Select from the drop down or leave blank for all"));

    if( request.getParameter( "I") != null)
        l_form.load_request( new wds_hash( request.getParameter( "I")));
    else
        l_form.load_request( request);

    l_form.setSubmitButtonText( "Search");
    l_form.addExtraResetButton();
    l_form.addExtraBackButton();
    l_form.render_all();

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Get the matrix
    //=========================================================================
    l_sp = new wds_oracle_sp( l_db.get_base_connection()
                            , "frmMetaAOLQuesMaint.questions_matrix"
                            , 7
                            );

    l_sp.setString(      l_page.getParameterString( "CLIENT"));
    l_sp.setString(      l_page.getParameterString( "PARTNER"));
    l_sp.setStringBlank( l_page.getParameterString( "QUES_END_DATE"));
    l_sp.setStringDrop(  l_page.getParameterString( "CYCLE"),         wds_form.f_null_option);
    int l_iIdxCur  = l_sp.setOutCursor();
    int l_iIdxCode = l_sp.setOutInt();
    int l_iIdxErrm = l_sp.setOutString();

    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    
    int    l_SqlCode = l_sp.getOutInt( l_iIdxCode);
    String l_SqlErrm = l_sp.getOutString( l_iIdxErrm);
    
    if( l_page.isDebug()) l_out.println( "<h3>SQL Returns( " + l_SqlCode + ", '" + l_SqlErrm + "')</h3>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    wds_query l_questions = l_sp.getQuery();
    if( l_questions.num_rows() > 0)
    {
        l_questions.regexReplace( "[\\x12\\x13\\x14]", "");

        //=========================================================================
        // I need to add a "Key" to use a query parameter when the profile button
        // is pressed.  This key should contain everything needed to render the
        // page properly.
        //=========================================================================
        boolean     l_bAtLeastOneIsEditable = false;
        for( int i = 0; i < l_questions.num_rows(); ++i)
        {
            wds_hash l_hash = new wds_hash ();
            l_hash.add( "CLIENT",          l_page.getParameterString( "CLIENT"));
            l_hash.add( "PARTNER",         l_page.getParameterString( "PARTNER"));
            l_hash.add( "CYCLE",           l_page.getParameterString( "CYCLE"));
            l_hash.add( "QUES_END_DATE",   l_page.getParameterString( "QUES_END_DATE"));
            l_hash.add( "JOB_NUMBER_ID",   l_questions.col( i, 1).getString());
            l_hash.add( "QUESTION_NUMBER", l_questions.col( i, 3).getString());
            l_questions.col( i, l_questions.num_cols() - 1).changeValue( l_hash.encrypt());

            wds_dateobj l_open_date = new wds_dateobj( l_questions.col( i, 6).getString());
            if( l_open_date.lt( l_now))
                l_questions.col( i, 8).changeValue( "1");
            else
                l_bAtLeastOneIsEditable = true;
        }
        
        if( l_page.isDebug()) l_questions.dump( l_out, "Matrix");

        //=========================================================================
        // Create a matrix for the Gen Ord drop down list
        //=========================================================================
        Vector l_cols = new Vector ();
        l_cols.add( "code");
        wds_query l_dd = new wds_query (l_cols, 3);
        l_dd.col( 0, 0).changeValue( "D");
        l_dd.col( 1, 0).changeValue( "N");
        l_dd.col( 2, 0).changeValue( "Y");
        
        //=========================================================================
        // Get the aol_profile_lov if the profile button was pressed
        //=========================================================================
        wds_query l_aol_profile_lov = null;
        wds_query l_profile_matrix  = null;
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
        if( l_page.parameterExists( "QUESTION_NUMBER"))
        {
            l_aol_profile_lov = wds_oracle_sp.get_cursor_1( l_db.get_base_connection(), "frmMetaAOLQuesMaint.aol_profiles_lov", l_partner);
            if( l_page.isDebug()) l_aol_profile_lov.dump( l_out, "AOL Profile LOV");
            
            l_profile_matrix = wds_oracle_sp.get_cursor_4( l_db.get_base_connection()
                                                         , "frmMetaAOLQuesMaint.profiles_matrix"
                                                         , l_client
                                                         , l_partner
                                                         , l_page.getParameterString( "JOB_NUMBER_ID")
                                                         , l_page.getParameterString( "QUESTION_NUMBER"));
            if( l_page.isDebug()) l_profile_matrix.dump( l_out, "Profile Matrix");
        }
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");
        //=========================================================================
        // Bind the matrix and ready to make the presentation for the single or
        // double matrix.
        //=========================================================================
        Vector l_queries = new Vector ();
        Vector l_names   = new Vector ();
        
        l_queries.add( l_questions);  l_names.add( "questions");
        l_queries.add( l_dd);         l_names.add( "gen_ord_dd");
        if( l_aol_profile_lov != null)
        {
            l_queries.add( l_aol_profile_lov); l_names.add( "aol_profile_lov");
            l_queries.add( l_profile_matrix);  l_names.add( "profile_matrix");
        }
        
        wds_xml_doc l_xml_doc = wds_xml_doc.bindQueries( l_queries, l_names);
        
        l_xml_doc.getDocumentElement().setAttribute( "same_page",      "action_custom_question_maintenance_p.jsp");
        l_xml_doc.getDocumentElement().setAttribute( "next_page",      "action_custom_question_maintenance2_p.jsp");
        l_xml_doc.getDocumentElement().setAttribute( "http_base",      l_page.isDebug() ? l_page.properties().http_base() : "");
        
        l_xml_doc.getDocumentElement().setAttribute( "lck_aa_open",    l_bAtLeastOneIsEditable ? "0" : "1");

        l_xml_doc.getDocumentElement().setAttribute( "CLIENT",         l_page.getParameterString( "CLIENT"));
        l_xml_doc.getDocumentElement().setAttribute( "CYCLE",          l_page.getParameterString( "CYCLE"));
        l_xml_doc.getDocumentElement().setAttribute( "PARTNER",        l_page.getParameterString( "PARTNER"));
        l_xml_doc.getDocumentElement().setAttribute( "QUES_END_DATE",  l_page.getParameterString( "QUES_END_DATE"));
        
        if( l_page.parameterExists( "JOB_NUMBER_ID"))
        {
        l_xml_doc.getDocumentElement().setAttribute( "PROFILE_JOB_NUMBER_ID",   l_page.getParameterString( "JOB_NUMBER_ID"));
        l_xml_doc.getDocumentElement().setAttribute( "PROFILE_QUESTION_NUMBER", l_page.getParameterString( "QUESTION_NUMBER"));
        }

        if( l_aol_profile_lov != null)
        l_xml_doc.getDocumentElement().setAttribute( "profiles",  "Y");
        
        if( l_page.isDebug())
            l_xml_doc.dump( l_out, "Composite Matrix");

        l_xml_doc.transform( l_page.properties().http_base() + "/xlt/action_custom_question_maintenance.xlt", l_out.getWriter());
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");
    }
    else
        l_out.println( "<h3>No Results Found</h3>");

    //=========================================================================
    // End of page
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>End of Page</h3>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");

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
