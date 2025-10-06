<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moremainChecks( p_form, p_force)
{
    dalert( 'action_custom_reinstate_shipment_page:moreMainChecks');

    return '';
}
</script>
<%
//=================================================================================
// Inactive Shipment Maint - SOW_30248_05_Inactive_Shipment_Screen.doc
//
//
//=================================================================================
String l_client = "1";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================

    wds_xml_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Set Input Parameters</h3>");

	String l_bp_id = "";
	if( l_page.parameterExists("BUSINESS_PARTNER_ID") ) 
		l_bp_id = l_page.getParameterString( "BUSINESS_PARTNER_ID");
	else
		l_bp_id = "*ALL";

    if( l_page.isDebug()) l_out.println( "<h4>l_bp_id: " + l_bp_id + "</h4>");    

    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");

    l_out.println( "<div class=\"screen-description\">Reinstate Shipments Screen</div>");

    //=============================================================================
    // Initialize the vectors
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Initialize the vectors</h3>");

    wds_query l_vect_query_partner = l_db.db().select( "select valid_category_value,valid_category_value from valid_category_values where category_id = aol_web_gem.F_GetAOLPartnerID");
    Vector    l_partner_codes      = l_db.db().nameValueVector( l_vect_query_partner);
    if( l_page.isDebug()) l_page.dump( l_out, "Partners", l_partner_codes );
  
    //=====================================================================
    // Create the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");							 

	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  					  + "'action_custom_inactive_shipment_maint.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, false); dalert('x3');\""
					  ;

    wds_form l_form = new wds_form ( l_out, "main", "action_custom_reinstate_shipment_page_p.jsp");

    wds_element l_e = null;

    l_form.add(       new wds_frm_txt   ( l_form, "Choose either a Cycle or a Date Range:"));															   // -
    l_form.add(       new wds_frm_txt   ( l_form, "Effective Date:","wds-frm-txt-normal"));																				       // -
    l_form.add(       new wds_date      ( l_form, false,  "From",                              "effective_date_from" ,      "" ,false) ); 						   // 1
    l_form.add(       new wds_date      ( l_form, false,  "To",                                "effective_date_to"   ,      "" ,false) ); 						   // 2
    l_form.add(       new wds_frm_txt   ( l_form, "Or", "class=\"screen-description\"" ));															                                       // -
    l_form.add(       new wds_sel_query ( l_form, false, "Cycle",                              "cycle",                     "" ,false,  l_cycle_lov));			   // 3

    l_form.add(       new wds_frm_txt   ( l_form, "Specify the stores to inactivate shipping"));														   // -
    l_form.add( l_e = new wds_textarea  ( l_form, false, "Stores (Comma Delimited)"          , "stores",                    "", false, 1000, 4, 60, "Soft")); // 4
	l_e.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
																																							   
    l_form.add(       new wds_checkbox  ( l_form, false, "All Profiles"                      , "profiles_all_flag"        , "", false));				   // 5
     																																						   
    l_form.add(       new wds_checkbox  ( l_form, false, "All Profiles Except Those Selected", "profiles_except_flag"     , "", false));                   // 6
    l_form.add(       new wds_cb_values ( l_form, false, ""                                  , "profiles_except"          , "", false, l_profiles_lov));   // 7 
     
    l_form.add(       new wds_checkbox  ( l_form, false, "Selected Profiles"                 , "profiles_selected_flag"   , "", false));                   // 8 
    l_form.add(       new wds_cb_values ( l_form, false, ""                                  , "profiles_selected"        , "", false, l_profiles_lov));   // 9 

    if( l_page.parameterExists( "self"))
     	l_form.load_request( request);

    //=====================================================================
    // Load the matrix of values...
    //=====================================================================
	l_out.println( "<h3>Buttons</h3>" );

    l_form.setSubmitButtonText( "Suspend Shipping");

	l_form.render_all();

    //=========================================================================
    // Close the page up
    //=========================================================================
	l_out.println( "<h3>Close the page up</h3>" );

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
    if( l_db != null)
        l_db.close();
}
%>
