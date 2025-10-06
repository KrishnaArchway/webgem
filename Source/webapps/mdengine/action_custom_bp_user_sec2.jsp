<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_psp  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db   = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP1</h1>");
    String l_bp_id = l_page.getParameterString( "BUSINESS_PARTNER_ID");
    if( l_page.isDebug()) l_out.println( "<h4>l_bp_id: " + l_bp_id + "</h4>");    

    //=============================================================================
    // Get the privileges for this user.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP2</h1>");
    l_psp = new wds_oracle_sp( l_db.get_base_connection()
                              , "frmGMBPDetailMaint.logged_in_privileges"
                              , 12);

                                     l_psp.setString( l_bp_id);
    int i_logged_owner             = l_psp.setOutString();
    int i_logged_owner_rep         = l_psp.setOutString();
    int i_logged_stakeholder       = l_psp.setOutString();
    int i_logged_admin             = l_psp.setOutString();
    int i_is_update                = l_psp.setOutString();
    int i_logged_non_dlr           = l_psp.setOutString();
    int i_logged_gm_estore_dealers = l_psp.setOutString();
    int i_logged_gm_acs            = l_psp.setOutString();
    int i_setup_responsiblity_id   = l_psp.setOutString();
    int i_sqlcode                  = l_psp.setOutInt();
    int i_sqlerrm                  = l_psp.setOutString();

    if( l_page.isDebug()) l_out.println( "<h1>CP3</h1>");
    if( l_page.isDebug()) l_psp.dump( l_out);    
    l_psp.execute();
    if( l_psp.getOutInt( i_sqlcode) != 0)
        throw new wds_form_exception( "** UNEXPECTED: frmGMBPDetailMaint.logged_in_privileges failed with code: " 
                                    + l_psp.getOutInt( i_sqlcode)
                                    + " message: "
                                    + l_psp.getOutInt( i_sqlerrm));

    if( l_page.isDebug()) l_out.println( "<h1>CP4</h1>");
    String l_logged_owner             = l_psp.getOutString( i_logged_owner);
    String l_logged_owner_rep         = l_psp.getOutString( i_logged_owner_rep);
    String l_logged_stakeholder       = l_psp.getOutString( i_logged_stakeholder);
    String l_logged_admin             = l_psp.getOutString( i_logged_admin);
    String l_is_update                = l_psp.getOutString( i_is_update);
    String l_logged_non_dlr           = l_psp.getOutString( i_logged_non_dlr);
    String l_logged_gm_estore_dealers = l_psp.getOutString( i_logged_gm_estore_dealers);
    String l_logged_gm_acs            = l_psp.getOutString( i_logged_gm_acs);
    String l_setup_responsiblity_id   = l_psp.getOutString( i_setup_responsiblity_id);
    
    if( l_page.isDebug()) l_out.println( "<h1>CP5</h1>");
    if( l_page.isDebug())
    {
        l_out.println( "<div class=\"table-dump\">");
        l_out.println( "<table cellspacing=\"0\">");
        l_out.println( "<tr><td>l_logged_owner</td><td>"             + l_logged_owner             + "</td></tr>");
        l_out.println( "<tr><td>l_logged_owner_rep</td><td>"         + l_logged_owner_rep         + "</td></tr>");
        l_out.println( "<tr><td>l_logged_stakeholder</td><td>"       + l_logged_stakeholder       + "</td></tr>");
        l_out.println( "<tr><td>l_logged_admin</td><td>"             + l_logged_admin             + "</td></tr>");
        l_out.println( "<tr><td>l_is_update</td><td>"                + l_is_update                + "</td></tr>");
        l_out.println( "<tr><td>l_logged_non_dlr</td><td>"           + l_logged_non_dlr           + "</td></tr>");
        l_out.println( "<tr><td>l_logged_gm_estore_dealers</td><td>" + l_logged_gm_estore_dealers + "</td></tr>");
        l_out.println( "<tr><td>l_logged_gm_acs</td><td>"            + l_logged_gm_acs            + "</td></tr>");
        l_out.println( "<tr><td>l_setup_responsiblity_id</td><td>"   + l_setup_responsiblity_id   + "</td></tr>");
        l_out.println( "</table>");
        l_out.println( "</div>");
    }

    //=============================================================================
    // Screen title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">" 
                 + "BP MAINTENANCE SCREEN<BR>"
                 + "User Security Page" 
                 + "</div>");
                 
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    l_page.addCustomPageBreadCrumbs( l_out, "GMBPUS");
    
    //=============================================================================
    // Load the form
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP6</h1>");
    wds_query l_load_form = null;
    if( !l_page.parameterExists( "self"))
    {
        if( l_page.isDebug()) l_out.println( "<h1>CP7</h1>");
        l_load_form = wds_oracle_sp.get_cursor_1( l_db.get_base_connection(), "frmGMBPDetailMaint.load_form", l_bp_id);
        if( l_page.isDebug()) l_out.println( "<h2>Form Vector Returned as</h2>");    
        if( l_page.isDebug()) l_load_form.dump( l_out);
        if( l_load_form.num_rows() > 1)
            throw new wds_matrix_exception ("load_form returned too many rows: " + l_load_form.num_rows());
        if( l_load_form.num_rows() == 0)
            throw new wds_matrix_exception ("frmGMBPDetailMaint.load_form returned no rows.  It must always return one row, even if there is no child records.  In that case, they should all be default");
    }

    //=============================================================================
    // Conditonal enable / disable
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP8</h1>");
    String l_curr_responsiblity_id = "";
    if( l_page.parameterExists( "self"))
        l_curr_responsiblity_id = l_page.getParameterString( "RESPONSIBILITY_ID");
    else
        l_curr_responsiblity_id = l_load_form.col( 0, 1).getString();
        
    if( l_page.isDebug()) l_out.println( "<h1>CP9</h1>");
    String l_setup_imanage_owner_rep    = l_db.db().selectValueString( "select frmGMBPDetailMaint.is_imanage_owner_rep( '"   + l_curr_responsiblity_id + "') from dual");
    String l_setup_imanage_owner        = l_db.db().selectValueString( "select frmGMBPDetailMaint.is_imanage_owner('"        + l_curr_responsiblity_id + "') from dual");
    String l_setup_estore_non_dealer    = l_db.db().selectValueString( "select frmGMBPDetailMaint.is_estore_non_dealer( '"   + l_curr_responsiblity_id + "') from dual");
    String l_setup_imanage_stakeholders = l_db.db().selectValueString( "select frmGMBPDetailMaint.is_imanage_stakeholders('" + l_curr_responsiblity_id + "') from dual");
    String l_setup_estore_dealers       = l_db.db().selectValueString( "select frmGMBPDetailMaint.is_responsibility('"       + l_curr_responsiblity_id + "', 'GM ESTORE - DEALERS') from dual");
    String l_setup_gm_acs               = l_db.db().selectValueString( "select frmGMBPDetailMaint.is_responsibility('"       + l_curr_responsiblity_id + "', 'GM - ACS') from dual");

    if( l_page.isDebug()) l_out.println( "<h1>CP9b</h1>");
    if( l_page.isDebug())
    {
        l_out.println( "<div class=\"table-dump\">");
        l_out.println( "<table cellspacing=\"0\">");
        l_out.println( "<tr><td>l_setup_imanage_owner_rep</td><td>"    + l_setup_imanage_owner_rep    + "</td></tr>");
        l_out.println( "<tr><td>l_setup_imanage_owner</td><td>"        + l_setup_imanage_owner        + "</td></tr>");
        l_out.println( "<tr><td>l_setup_estore_non_dealer</td><td>"    + l_setup_estore_non_dealer    + "</td></tr>");
        l_out.println( "<tr><td>l_setup_imanage_stakeholders</td><td>" + l_setup_imanage_stakeholders + "</td></tr>");
        l_out.println( "<tr><td>l_setup_estore_dealers</td><td>"       + l_setup_estore_dealers       + "</td></tr>");
        l_out.println( "<tr><td>l_setup_gm_acs</td><td>"               + l_setup_gm_acs               + "</td></tr>");
        l_out.println( "</table>");
        l_out.println( "</div>");
    }
 
    if( l_page.isDebug()) l_out.println( "<h1>CP10</h1>");
    boolean l_ro2 = false;    
    boolean l_ro3 = false;    
    boolean l_ro4 = false;    
    boolean l_ro5 = false;    
    boolean l_ro6 = false;    
    if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering</h3>");
    if( l_logged_owner.equals( "Y"))
    {
        if( l_page.isDebug()) l_out.println( "<h1>CP11</h1>");
        // Responsibility
        if(    (l_is_update.equals( "Y"))
            && (l_logged_owner_rep.equals( "N"))
            && (l_logged_non_dlr.equals( "N")))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (1)</h3>");
            l_ro2 = true;
        }
        // E-Store reporting levels
        if( l_setup_imanage_owner_rep.equals( "Y"))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (2)</h3>");
            l_ro3 = true;
        }
        if(    (l_is_update.equals( "Y"))
            && (l_logged_owner_rep.equals( "N"))
            && (l_logged_non_dlr.equals( "N")))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (3)</h3>");
            l_ro3 = false;
        }
        // I-Manage Stakeholder Hierarchy field
        l_ro4 = true;
        // I-Manage Business Unit reporting levels fields
        l_ro5 = true;
        // Order limit Category field
        if(    (l_is_update.equals( "Y"))
            && (l_logged_owner_rep.equals( "N"))
            && (l_logged_non_dlr.equals( "N")))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (4)</h3>");
            l_ro6 = false;
        }
    }
    else if( l_logged_stakeholder.equals( "Y"))
    {
        if( l_page.isDebug()) l_out.println( "<h1>CP12</h1>");
        // Responsibility
        if(    (l_is_update.equals( "Y"))
            && (    (l_logged_gm_estore_dealers.equals( "Y"))
                 || (l_logged_gm_acs.equals( "Y"))))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (5)</h3>");
            l_ro2 = true;
        }
        // E-Store reporting levels
        if(    (l_is_update.equals( "Y"))
            && (    (l_logged_gm_estore_dealers.equals( "Y"))
                 || (l_logged_gm_acs.equals( "Y"))))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (6)</h3>");
            l_ro3 = true;
        }
        // I-Manage Stakeholder Hierarchy field
        if(    (l_is_update.equals( "Y"))
            && (    (l_logged_gm_estore_dealers.equals( "Y"))
                 || (l_logged_gm_acs.equals( "Y"))))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (7)</h3>");
            l_ro4 = true;
        }
        if( l_setup_imanage_owner_rep.equals( "Y"))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (8)</h3>");
            ; // Do nothing
        }
        else if( l_setup_imanage_owner.equals( "Y"))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (9)</h3>");
            ; // Do nothing
        }
        else
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (10)</h3>");
            l_ro4 = true;
        }
        // I-Manage Business Unit reporting levels fields
        if( l_setup_imanage_stakeholders.equals( "Y"))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (11)</h3>");
            l_ro5 = true; 
        }
        else if(    (l_is_update.equals( "Y"))
                 && (    (l_logged_gm_estore_dealers.equals( "Y"))
                      || (l_logged_gm_acs.equals( "Y"))))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (12)</h3>");
            l_ro5 = true;
        }
        // Order limit Category field
        if(    (l_is_update.equals( "Y"))
            && (l_logged_owner_rep.equals( "N"))
            && (l_logged_owner.equals( "N"))
            && (l_logged_stakeholder.equals( "N"))
            && (l_logged_non_dlr.equals( "N")))
        {
            if( l_page.isDebug()) l_out.println( "<h3>ReadOnly Filtering (13)</h3>");
            l_ro6 = false;
        }
    }

    //=============================================================================
    // Get the dependencies for this.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP13</h1>");
    String l_dep_responsibility    = "0";
    String l_dep_stake_hldr_rsp_id = "0";
    if( l_page.parameterExists( "self"))
    {
        if( l_page.isDebug()) l_out.println( "<h1>CP14</h1>");
        l_dep_responsibility    = l_page.getParameterString( "RESPONSIBILITY_ID");
        l_dep_stake_hldr_rsp_id = l_page.getParameterString( "STAKE_HLDR_RSP_ID");
        if( l_page.isDebug()) l_out.println( "<p>Setting self values: <b>l_dep_responsibility</b>: "
                                           + l_dep_responsibility
                                           + " <b>l_dep_stake_hldr_rsp_id</b>: "
                                           + l_dep_stake_hldr_rsp_id
                                           + "</p>");
    }
    else
    {
        if( l_page.isDebug()) l_out.println( "<h1>CP15</h1>");
        l_dep_responsibility    = l_load_form.col( 0, 1).getString();
        l_dep_stake_hldr_rsp_id = l_load_form.col( 0, 3).getString();
        
        if( l_page.isDebug()) l_out.println( "<p>Setting load_form values: <b>l_dep_responsibility</b>: "
                                           + l_dep_responsibility
                                           + " <b>l_dep_stake_hldr_rsp_id</b>: "
                                           + l_dep_stake_hldr_rsp_id
                                           + "</p>");
    }
    if( l_dep_responsibility.equals( wds_form.f_null_option))
    {
        if( l_page.isDebug()) l_out.println( "<p>Setting l_dep_responsibility to 0</p>");
        l_dep_responsibility = "0";
    }
    if( l_dep_stake_hldr_rsp_id.equals( wds_form.f_null_option))
    {
        if( l_page.isDebug()) l_out.println( "<p>Setting l_dep_stake_hldr_rsp_id to 0</p>");
        l_dep_stake_hldr_rsp_id = "0";
    }
                     
    //=============================================================================
    // Get the drop down list vectors
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP16</h1>");
    Vector l_dd_responsibility      = wds_oracle_sp.get_dd_1(   l_db.get_base_connection(), "frmGMBPDetailMaint.responsibility_lov",           l_bp_id);
    Vector l_dd_reporting_levels    = wds_oracle_sp.get_dd_2( l_db.get_base_connection(), "frmGMBPDetailMaint.e_store_reporting_levels_lov", l_bp_id, l_dep_responsibility);
    Vector l_dd_imanage_stkhldr_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmGMBPDetailMaint.imanage_stkhldr_lov");
    Vector l_dd_bu_rpt_lvls         = wds_oracle_sp.get_dd_2( l_db.get_base_connection(), "frmGMBPDetailMaint.imanage_bu_rpt_lvls_lov",      l_bp_id, l_dep_stake_hldr_rsp_id);
    Vector l_dd_order_limits_cat    = wds_oracle_sp.get_dd_2( l_db.get_base_connection(), "frmGMBPDetailMaint.order_limit_category_lov",     l_bp_id, l_dep_responsibility);
    
    if( l_page.isDebug())
    {
        l_page.dump( l_out, "l_dd_responsibility",      l_dd_responsibility);
        l_page.dump( l_out, "l_dd_reporting_levels",    l_dd_reporting_levels);
        l_page.dump( l_out, "l_dd_imanage_stkhldr_lov", l_dd_imanage_stkhldr_lov);
        l_page.dump( l_out, "l_dd_bu_rpt_lvls",         l_dd_bu_rpt_lvls);
        l_page.dump( l_out, "l_dd_order_limits_cat",    l_dd_order_limits_cat);
    }

    boolean l_bReadOnlyScreen = false;
    
    //=============================================================================
    // See if this should be force read only becuase it begins with MA-
    //
    // DAE - 8/25/05: Called By Nick on Dave Neuhouser says that this rule replies
    // to every page except for this page.
    //=============================================================================
    //int l_iCountMA = l_db.db().selectValueInt( "select count(*) "
    //                                         + "from business_partner "
    //                                         + "where business_partner_id = " + l_bp_id + " "
    //                                         + "and business_partner not like 'MA-%' "
    //                                         );
    //// l_iCountMA = 0; // For testing only.
    //if( l_iCountMA == 1)
    //    l_bReadOnlyScreen = l_ro2 = l_ro3 = l_ro4 = l_ro5 = l_ro6 = true;
    //=============================================================================

    if(    (l_logged_owner.equals( "Y"))
        && (l_setup_imanage_owner_rep.equals( "N"))
        && (l_setup_estore_non_dealer.equals( "N")))
    {
        if( l_page.isDebug()) l_out.println( "<h3>ReadOnly (1)</h3>");
        l_bReadOnlyScreen = l_ro2 = l_ro3 = l_ro4 = l_ro5 = l_ro6 = true;
    }
    if(    (l_logged_stakeholder.equals( "Y"))
        && (    (l_setup_estore_dealers.equals( "Y"))
             || (l_setup_gm_acs.equals( "Y"))))
    {
        if( l_page.isDebug()) l_out.println( "<h3>ReadOnly (2)</h3>");
        l_bReadOnlyScreen = l_ro2 = l_ro3 = l_ro4 = l_ro5 = l_ro6 = true;
    }

    //=============================================================================
    // Create the form
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP17</h1>");
    wds_form l_form = new wds_form (l_out, "fmain", "action_custom_bp_user_sec_p.jsp");

    wds_element l_e1 = null;    
    wds_element l_e2 = null;    
    
    l_form.add(        new wds_text(      l_form, true,  "Business Partner",                        "business_partner",    "", true, 10, 10));
    l_form.add( l_e1 = new wds_sel_query( l_form, l_ro2, "Responsibility",                          "responsibility_id",   "", true, l_dd_responsibility));
    l_form.add(        new wds_cb_values( l_form, l_ro3, "E-Store Reporting Levels",                "estore_rl_id",        "", true, l_dd_reporting_levels));
    if(    (l_logged_stakeholder.equals( "Y"))
        && (l_setup_imanage_stakeholders.equals( "Y")))
    l_form.add(        new wds_hidden( l_form, "stake_hldr_rsp_id", ""));
    else
    l_form.add( l_e2 = new wds_sel_query( l_form, l_ro4, "I-Manage Stakeholder Hierarchy",          "stake_hldr_rsp_id",   "", true, l_dd_imanage_stkhldr_lov));
    l_form.add(        new wds_cb_values( l_form, l_ro5, "I-Manage Business Unit Reporting Levels", "imaneg_rl_id",        "", true, l_dd_bu_rpt_lvls));
    l_form.add(        new wds_sel_query( l_form, l_ro6, "Order Limits Category",                   "order_limits_cat_id", "", true, l_dd_order_limits_cat));
    
    //=============================================================================
    // Add dependencies
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP17</h1>");
	String l_onChange = " onChange=\"document.pst" 
                      + l_form.form_name() 
                      + ".action = "
  					  + "'action_custom_bp_user_sec.jsp?self=Y'; dalert('x2');"
  					  + "process" 
  					  + l_form.form_name() 
  					  + "(this.form, true); dalert('x3');\" "
					  ;

    l_e1.setMoreAttrib( l_onChange);
    if(    (l_logged_stakeholder.equals( "N"))
        || (l_setup_imanage_stakeholders.equals( "N")))
    l_e2.setMoreAttrib( l_onChange);
    
    //=============================================================================
    // Load the form with values
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h1>CP18</h1>");
    if( l_page.parameterExists( "self"))
        l_form.load_request( request);
    else
        l_form.load_values( l_load_form);
    if( l_page.isDebug()) l_out.println( l_form.htmlDump( l_form.form_name()));

    l_form.add( new wds_hidden( l_form, "BUSINESS_PARTNER_ID", l_bp_id));
    l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));

    //l_form.addButton( "back",       "Back",           "", "", "history.go( -1);");
    //if(    (l_is_update.equals( "N"))
    //    || (l_logged_owner_rep.equals( "Y"))
    //    || (l_logged_owner.equals( "Y"))
    //    || (l_logged_stakeholder.equals( "Y"))
    //    || (l_logged_non_dlr.equals( "Y")))
    //l_form.addButton( "reset_pwd",  "Reset Password", "", "");

    if( l_page.isDebug()) l_out.println( "<h1>CP19</h1>");
    l_form.setSubmitButtonText( l_bReadOnlyScreen
                              ? ""
                              : "Save");
    if( !l_bReadOnlyScreen)
        l_form.addExtraBackButton();
        
    l_form.render_all();
    
    if( l_bReadOnlyScreen)
        l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
//catch( wds_matrix_exception e)
//{
//    //=========================================================================
//    // This will trap any of the matrix and vector functions used in loading
//    // the form.
//    //=========================================================================
//    String l_errMsg = e.getMessage();
//    l_out.println( "<div class=\"known-exception-text\">");
//    if( l_errMsg.indexOf( "|") != -1)
//    {
//        Vector l_messages = wds_utils.split( l_errMsg, "|");
//        l_out.println( "<ul>");
//        for( int i = 0; i < l_messages.size(); ++i)
//            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
//        l_out.println( "</ul>");
//        
//    }
//    else
//        l_out.println( l_errMsg);
//    l_out.println( "</div>");
//
//    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
//}
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    l_out.println( "<h2>wds_xml_session_exception</h2>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    wds_html_page.forwardURL( session, request, response, out, "logon.jsp");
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
    if( l_psp != null)
        l_psp.closeStmt();
    if( l_db != null)
       l_db.close();
}
%>
