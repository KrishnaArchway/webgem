<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moref1Checks( p_form, p_force)
{
    var l_errs = new Array ();

    if( p_force != null)
        return '';

    p_form = document.pstf1;
    if( p_form.BEFORE_OWNER.value == p_form.AFTER_OWNER.value)
        l_errs.push( "The values are the same for Before SKU Owner (EDSNet ID) and After SKU Owner (EDSNet ID)\r\n\r\n"
                   + "There is nothing to do");

    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '\r\n   - ')
          : '';
}

function moref2Checks( p_form, p_force)
{
    var l_errs = new Array ();

    if( p_force != null)
        return '';

    p_form = document.pstf2;
    if( p_form.BEFORE_EMAIL_ADDR.value == p_form.AFTER_EMAIL_ADDR.value)
        l_errs.push( "The values are the same for Before Email Address and After Email Address\r\n\r\n"
                   + "There is nothing to do");

    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '\r\n   - ')
          : '';
}

function moref3Checks( p_form, p_force)
{
    var l_errs = new Array ();

    if( p_force != null)
        return '';

    p_form = document.pstf3;
    if( p_form.BEFORE_COST_CENTER.value == p_form.AFTER_COST_CENTER.value)
        l_errs.push( "The values are the same for Before Cost Center and After Cost Center\r\n\r\n"
                   + "There is nothing to do");

    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '\r\n   - ')
          : '';
}

function moref4Checks( p_form, p_force)
{
    var l_errs = new Array ();

    if( p_force != null)
        return '';

    p_form = document.pstf4;
    if( p_form.BEFORE_OWNER.value == p_form.AFTER_OWNER.value)
        l_errs.push( "The values are the same for Before Owner and After Owner\r\n\r\n"
                   + "There is nothing to do");

    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '\r\n   - ')
          : '';
}
</script>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp0  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    l_db   = new mde_custom_page (l_page, l_out);

    l_out.println( "<div class=\"screen-description\">Before / After Updates</div>");

    //=========================================================================
    // Get the drop down lists needed to complete this page.
    //=========================================================================
    String l_dep_stakeholder1 = "0";
    String l_dep_stakeholder2 = "0";
    String l_dep_stakeholder3 = "0";
    if( l_page.parameterExists( "self"))
    {
        if (l_page.parameterExists("STAKE_HOLDER1"))
           l_dep_stakeholder1 = l_page.getParameterString( "STAKE_HOLDER1");
        if (l_page.parameterExists("STAKE_HOLDER2"))
           l_dep_stakeholder2 = l_page.getParameterString( "STAKE_HOLDER2");
        if (l_page.parameterExists("STAKE_HOLDER3"))
           l_dep_stakeholder3 = l_page.getParameterString( "STAKE_HOLDER3");
    }

    if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");
    Vector l_stakeholder_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.stakeholder_lov",     "");
    Vector l_business_unit_lov1   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.business_unit_lov",   l_dep_stakeholder1);
    Vector l_business_unit_lov2   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.business_unit_lov",   l_dep_stakeholder2);
    Vector l_business_unit_lov3   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.business_unit_lov",   l_dep_stakeholder3);
    if( l_page.isDebug()) l_out.println( "<h4>frmASNMainPage.business_unit_lov(" + l_dep_stakeholder1 + ")</h4>");

    //=========================================================================
    // The following forms are all independent.
    //=========================================================================

    //=========================================================================
    // Create the Owner form (EDSNet ID)
    //=========================================================================
    wds_form l_form1 = new wds_form( l_out, "f1", "action_custom_asn_bef_aft_upd_p.jsp?MODE=sku_owner");
	String l_onChange = "onChange=\"dalert('x1'); document.pstf1.action = "
  					  + "'action_custom_asn_bef_aft_upd.jsp?self=Y'; dalert('x2');"
  					  + "processf1(this.form, true); dalert('x3');\""
					  ;


    wds_srch_base s = null;
    l_form1.add(s=new wds_srch_text( l_form1, false, "Before SKU Owner (EDSNet ID)", "before_owner",  "", true,  20
                                   , "552"
                                   , "1017"
                                   , ""
                                   , "BEFORE_OWNER->BUSINESS_PARTNER"
                                   ));
    s.ForceUpper();
    wds_sel_query e = null;
    l_form1.add(e=new wds_sel_query( l_form1, false, "Stakeholder",                  "stake_holder1",  "", false, l_stakeholder_lov));
	e.setMoreAttrib( l_onChange );
    e.set_null( wds_form.f_null_option, "*All");
    l_form1.add(e=new wds_sel_query( l_form1, false, "Business Unit",                "business_unit", "", false, l_business_unit_lov1));
    e.set_null( wds_form.f_null_option, "*All");
    l_form1.add(s=new wds_srch_text( l_form1, false, "After SKU Owner (EDSNet ID)",  "after_owner",   "", true,  20
                                   , "552"
                                   , "1017"
                                   , ""
                                   , "AFTER_OWNER->BUSINESS_PARTNER"
                                   ));
    s.ForceUpper();

    l_form1.addButton( "list_skus", "List SKUs",     ""
                                                   , ""
                                                   , "if(    (setButtonPresses( 'f1', 'BTN_PRESSED', 'list_skus')) "
                                                   +    " && (processf1( this.form, false, true))) "
                                                   + "{ "
                                                     + "var l_form_" + l_form1.form_name() + " = openList( 'win_" + l_form1.form_name() + "', 'action_custom_asn_bef_aft_upd_popup.jsp?MODE=sku_owner'); "
                                                     + "l_form_" + l_form1.form_name() + ".target = 'win_" + l_form1.form_name() + "'; "
                                                   + "} "
                                                   + "return false; "
                                                   );
    l_form1.addButton( "update",    "Update",        "", "");
    l_form1.addButton( "exit",      "Cancel / Exit", ""
                                                   , ""
                                                   , "location.href = 'action_menu_request.jsp?PRES_ID=0'; "
                                                   + "return false; "
                                                   );
    if( l_page.parameterExists( "self"))
        l_form1.load_request( request);
    l_form1.render_all();

    //=========================================================================
    // Create the Email Address form
    //=========================================================================
    l_out.println( "<hr/>");
    wds_form l_form2 = new wds_form( l_out, "f2", "action_custom_asn_bef_aft_upd_p.jsp?MODE=email_addr");
	l_onChange = "onChange=\"dalert('x1'); document.pstf2.action = "
  			  + "'action_custom_asn_bef_aft_upd.jsp?self=Y'; dalert('x2');"
  			  + "processf2(this.form, true); dalert('x3');\""
			  ;

    l_form2.add(  new wds_email_addr( l_form2, false, "Before Email Address", "before_email_addr", "", true,  60, 100));
    l_form2.add(e=new wds_sel_query(  l_form2, false, "Stakeholder",          "stake_holder2",      "", false, l_stakeholder_lov));
	e.setMoreAttrib( l_onChange );
    e.set_null( wds_form.f_null_option, "*All");
    l_form2.add(e=new wds_sel_query(  l_form2, false, "Business Unit",        "business_unit",     "", false, l_business_unit_lov2));
    e.set_null( wds_form.f_null_option, "*All");
    l_form2.add(  new wds_email_addr( l_form2, false, "After Email Address",  "after_email_addr",  "", false, 60, 100));

    l_form2.addButton( "list_skus", "List SKUs",     ""
                                                   , ""
                                                   , "if(    (setButtonPresses( 'f2', 'BTN_PRESSED', 'list_skus')) "
                                                   +    " && (processf2( this.form, false, true))) "
                                                   + "{ "
                                                     + "var l_form_" + l_form2.form_name() + " = openList( 'win_" + l_form2.form_name() + "', 'action_custom_asn_bef_aft_upd_popup.jsp?MODE=email_addr'); "
                                                     + "l_form_" + l_form2.form_name() + ".target = 'win_" + l_form2.form_name() + "'; "
                                                   + "} "
                                                   + "return false; "
                                                   );
    l_form2.addButton( "update",    "Update",         "", "");
    l_form2.addButton( "exit",       "Cancel / Exit", ""
                                                    , ""
                                                    , "location.href = 'action_menu_request.jsp?PRES_ID=0'; "
                                                    + "return false; "
                                                    );
    if( l_page.parameterExists( "self"))
        l_form2.load_request( request);
    l_form2.render_all();

    //=========================================================================
    // Create the Cost Center form
    //=========================================================================
    l_out.println( "<hr/>");
    wds_form l_form3 = new wds_form( l_out, "f3", "action_custom_asn_bef_aft_upd_p.jsp?MODE=cost_cntr");
	l_onChange = "onChange=\"dalert('x1'); document.pstf3.action = "
  			  + "'action_custom_asn_bef_aft_upd.jsp?self=Y'; dalert('x2');"
  			  + "processf3(this.form, true); dalert('x3');\""
			  ;

    if( l_page.isDebug())
    l_form3.add(  new wds_text(       l_form3, false, "Before Cost Center",   "before_cost_center", "", true, 26));
    else
    l_form3.add(  new wds_cost_cntr(  l_form3, false, "Before Cost Center",   "before_cost_center", "", true));
    l_form3.add(e=new wds_sel_query(  l_form3, false, "Stakeholder",          "stake_holder3",       "", false, l_stakeholder_lov));
	e.setMoreAttrib( l_onChange );
    e.set_null( wds_form.f_null_option, "*All");
    l_form3.add(e=new wds_sel_query(  l_form3, false, "Business Unit",        "business_unit",      "", false, l_business_unit_lov3));
    e.set_null( wds_form.f_null_option, "*All");
    if( l_page.isDebug())
    l_form3.add(  new wds_text(       l_form3, false, "After Cost Center",    "after_cost_center",  "", true, 26));
    else
    l_form3.add(  new wds_cost_cntr(  l_form3, false, "After Cost Center",    "after_cost_center",  "", true));

    l_form3.addButton( "list_skus", "List SKUs",     ""
                                                   , ""
                                                   , "if(    (setButtonPresses( 'f3', 'BTN_PRESSED', 'list_skus')) "
                                                   +    " && (processf3( this.form, false, true))) "
                                                   + "{ "
                                                     + "var l_form_" + l_form3.form_name() + " = openList( 'win_" + l_form3.form_name() + "', 'action_custom_asn_bef_aft_upd_popup.jsp?MODE=cost_cntr'); "
                                                     + "l_form_" + l_form3.form_name() + ".target = 'win_" + l_form3.form_name() + "'; "
                                                   + "} "
                                                   + "return false; "
                                                   );
    l_form3.addButton( "update",     "Update",        "", "");
    l_form3.addButton( "exit",       "Cancel / Exit", ""
                                                    , ""
                                                    , "location.href = 'action_menu_request.jsp?PRES_ID=0'; "
                                                    + "return false; "
                                                    );
    if( l_page.parameterExists( "self"))
        l_form3.load_request( request);
    l_form3.render_all();

    //=========================================================================
    // Create the Distribution List Owner (user_id) form
    //=========================================================================
    String l_can_change_dist_list = l_db.db().selectValueString( "select frmASNBatch.can_change_dist_list( '" + l_page.session().getValue( "USER_ID") + "') from dual");
    if( l_can_change_dist_list.equals( "Y"))
    {
        l_out.println( "<hr/>");

        Vector l_dist_list_users_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmASNBatch.get_dist_list_owner_lov");

        wds_form l_form4 = new wds_form( l_out, "f4", "action_custom_asn_bef_aft_upd_p.jsp?MODE=dist_list_own");

        l_form4.add( new wds_sel_query( l_form4, false, "Before Distribution List Owner", "before_owner", "", true, l_dist_list_users_lov));
        l_form4.add( new wds_text(      l_form4, false, "After Distribution List Owner",  "after_owner",  "", true, 30));

        l_form4.addButton( "list_skus", "List Lists",    ""
                                                       , ""
                                                       , "if(    (setButtonPresses( 'f4', 'BTN_PRESSED', 'list_skus')) "
                                                       +    " && (processf4( this.form, false, true))) "
                                                       + "{ "
                                                         + "var l_form_" + l_form4.form_name() + " = openList( 'win_" + l_form4.form_name() + "', 'action_custom_asn_bef_aft_upd_popup.jsp?MODE=dist_list_own'); "
                                                         + "l_form_" + l_form4.form_name() + ".target = 'win_" + l_form4.form_name() + "'; "
                                                       + "} "
                                                       + "return false; "
                                                       );
        l_form4.addButton( "update",    "Update",        "", "");
        l_form4.addButton( "exit",      "Cancel / Exit", ""
                                                       , ""
                                                       , "location.href = 'action_menu_request.jsp?PRES_ID=0'; "
                                                       + "return false; "
                                                       );
        if( l_page.parameterExists( "self"))
            l_form4.load_request( request);
        l_form4.render_all();
    }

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
//    l_out.add_skin();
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
    if( l_sp0 != null)
        l_sp0.closeStmt();
    if( l_db != null)
       l_db.close();
}
%>
