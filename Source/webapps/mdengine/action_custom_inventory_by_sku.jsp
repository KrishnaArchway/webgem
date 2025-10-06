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
wds_oracle_sp   l_sp   = null;

try
{
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    
    //=========================================================================
    // Page title and breadcrumbs...
    //=========================================================================
    l_page.addCustomPageBreadCrumbs( l_out, "invbysku", "Inventory by SKU", "action_custom_inventory_by_sku.jsp");
    l_out.println( "<div class=\"screen-description\">Inventory by SKU</div>");

    //=========================================================================
    // Create the search form
    //=========================================================================
    wds_form l_form = new wds_form( l_out, "main", "action_custom_inventory_by_sku_p.jsp");
	String l_onChange = " onChange=\"document.pst" + l_form.form_name() + ".action = 'action_custom_inventory_by_sku.jsp?self=Y'; "
  					  + "process" + l_form.form_name() + "(this.form, true); dalert('x3');\" "
					  ;

    String l_client = l_page.session().getValue( "CLIENT");
    if( l_page.parameterExists( "self"))
        l_client = l_page.getParameterString( "CLIENT_LOV");
    
    Vector l_client_lov = l_db.db().selectNameValueVector( "select a.CLIENT, a.DESCRIPTION from CLIENT a where 1=1 order by DESCRIPTION");
    Vector l_dc_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "rptInventorySummary.DC_LOV", l_client);
    
    wds_element l_e = null;
    l_form.add( l_e = new wds_sel_query( l_form, false, "Client", "CLIENT_LOV",       l_client, true, l_client_lov));
	l_e.setMoreAttrib( l_onChange );
    l_form.add(       new wds_sel_query( l_form, false, "DC",     "DC_LOV",           "",       true, l_dc_lov));
    l_form.add(       new wds_srch_text( l_form, false, "SKU",    "STOCK_NUMBER_LOV", "",       true, 40, "392", "504", "", "CLIENT_LOV->CLIENT"));
    
    if( l_page.parameterExists( "self"))
        l_form.load_request( request);

    l_form.setSubmitButtonText( "Search");
    l_form.addExtraResetButton();
    l_form.addExtraBackButton();
    l_form.render_all();

    //=========================================================================
    // End of page
    //=========================================================================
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
