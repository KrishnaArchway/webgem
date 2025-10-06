<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    dalert( 'action_custom_push_man_addr::makemainChecks');
    var l_err = '';    
    dalert( 'action_custom_push_man_addr::makemainChecks: l_err so far;\r\n\r\n' + l_err);
    return l_err;
}
-->
</script>
<%
//=============================================================================
// For this next phase of development, this page will need two query parameters
// for testing it:
//
// 1) SKU - This is the STOCK_NUMBER value that we are loading into the page.
//
// 2) MODE - This is in opation parameter that is defaulted below if not set
//           in the query parameter.  It values are in the set ( 'new',
//           'edit'}.
//
// All query parmaters and values are case sensitive.
//=============================================================================
String l_client         = "1";
int    l_num_comp_skus  = 20;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    String l_mode = "";
    if( l_page.parameterExists( "MODE"))
        l_mode = l_page.getParameterString( "MODE"); // "new" or anything else....not new

    //=============================================================================
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Push Order Manual Additional Addresses</div>");
    
    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP0a</h4>");
    String l_im_push_request_id = "0";
    if( l_page.parameterExists( "IM_PUSH_REQUEST_ID"))
        l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID");
    
    //=====================================================================
    // Load the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP0e</h3>");
    wds_query l_load_form = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushManAddrPage.load_form", l_im_push_request_id, l_mode);
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");
    if( l_page.isDebug()) l_load_form.dump( l_out);
    if( l_load_form.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmPushManAddrPage.load_form returns more then one row.");
    
    //=====================================================================
    // Create the form
    //=====================================================================
    wds_form l_form = new wds_form ( l_out, "main", "action_custom_push_man_addr.jsp");
    
    //=====================================================================
    // Drop downs
    //=====================================================================
    Vector l_countries = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "GM_WG_COMMON_LOV_PKG.cCOUNTRY");
    
    //=====================================================================
    // Create the top form for SKU data.
    //=====================================================================
    
	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  					  + "'action_custom_push_order_page.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, false); dalert('x3');\""
					  ;
    
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    
    String l_current_country = l_page.parameterExists( "self") ? l_page.getParameterString( "COUNTRY")  : l_load_form.col( 0, 6).getString();
    String l_current_zip     = l_page.parameterExists( "self") ? l_page.getParameterString( "ZIP_CODE") : l_load_form.col( 0, 7).getString();
    if( l_page.isDebug()) l_out.println( "<h4>l_current_country: " + l_current_country + " l_current_zip: " + l_current_zip + "</h4>");
    
    Vector l_states = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                          , ( l_current_country.equals( "USA")
                                            ? "GM_WG_COMMON_LOV_PKG.cSTATE_ZIP"
                                            : "GM_WG_COMMON_LOV_PKG.cSTATE_COUNTRY"
                                            )
                                          , ( l_current_country.equals( "USA")
                                            ? l_current_zip
                                            : l_current_country
                                            )
                                          );

    l_form.add(       new wds_sel_query( l_form, true,  "Push Name",  "IM_PUSH_REQUEST_ID", l_im_push_request_id, true, l_hash_vector));
    l_form.add(       new wds_text(      l_form, false, "First Name", "FIRST_NAME",         "",    false, 20, 20));
    l_form.add(       new wds_text(      l_form, false, "Last Name",  "LAST_NAME",          "",    false, 40, 40));
    l_form.add(       new wds_text(      l_form, false, "Company",    "COMPANY",            "",    false, 40, 40));
    l_form.add(       new wds_text(      l_form, false, "Address",    "ADDRESS1",           "",    true,  40, 40));
    l_form.add(       new wds_text(      l_form, false, "Address2",   "ADDRESS2",           "",    false, 40, 40));
    l_form.add(       new wds_sel_query( l_form, false, "Country",    "COUNTRY",            "",    true,  l_countries));
    l_e.setMoreAttrib( l_onChange);
    l_form.add(       new wds_text(      l_form, false, "Zip",        "ZIP_CODE",           "",    false, 10, 10));
    if( l_current_country.equals( "USA"))
    l_e.setMoreAttrib( l_onChange);
    if( l_current_country.equals( "USA"))
    l_form.add(       new wds_sel_query( l_form, false, "City",       "CITY",               "",    false, l_cities));
    else
    l_form.add(       new wds_text(      l_form, false, "City",       "CITY",               "",    true,  40, 40));
    l_form.add(       new wds_sel_query( l_form, false, "State",      "STATE",              "",    false, l_states));
    l_form.add(       new wds_text(      l_form, false, "Phone",      "PHONE",              "",    false, 20, 20));
    
    l_form.render_all();
    if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");
    //
    ////=========================================================================
    //// Close the page up
    ////=========================================================================
    ////wds_htmlstream l_hstr = new wds_htmlstream ();
    ////l_hstr.print( l_out.str());
    ////l_out.print( l_hstr.str());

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
