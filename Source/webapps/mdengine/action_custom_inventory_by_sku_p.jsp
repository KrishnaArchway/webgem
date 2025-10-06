<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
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

    String l_client     = l_page.getParameterString( "CLIENT_LOV");
    Vector l_client_lov = l_db.db().selectNameValueVector( "select client, description from client order by description");
    Vector l_dc_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "rptInventorySummary.DC_LOV", l_client);
    
    wds_element l_e = null;
    l_form.add( l_e = new wds_sel_query( l_form, false, "Client", "CLIENT_LOV",       l_client, true, l_client_lov));
	l_e.setMoreAttrib( l_onChange );
    l_form.add(       new wds_sel_query( l_form, false, "DC",     "DC_LOV",           "",       true, l_dc_lov));
    l_form.add(       new wds_srch_text( l_form, false, "SKU",    "STOCK_NUMBER_LOV", "",       true, 14, "392", "504", "", "CLIENT_LOV->CLIENT"));
    
    l_form.load_request( request);

    l_form.setSubmitButtonText( "Search");
    l_form.addExtraResetButton();
    l_form.addExtraBackButton();
    l_form.render_all();

    //=========================================================================
    // Get the first vector of data.
    //=========================================================================
    wds_query l_header = l_db.db().select( "select distinct (b.DESCRIPTION) as CLIENT_LOV "
                                         + ", a.STATUS as STATUS "
                                         + ", a.TYPE as TYPE "
                                         + ", to_char(a.DATE_CREATED, 'mm/dd/yyyy') as DATE_CREATED "
                                         + ", a.UNIT_COST as UNIT_COST "
                                         + ", a.DEPARTMENT as DEPARTMENT "
                                         + ", a.UNIT_OF_MEASURE as UNIT_OF_MEASURE "
                                         + ", a.UOFM_QUANTITY as UOFM_QUANTITY "
                                         + ", a.UOFM_DESCRIPTION as UOFM_DESCRIPTION "
                                         + ", a.DESCRIPTION as DESCRIPTION "
                                         + ", a.DC_LOV as DC_LOV "
                                         + ", a.STOCK_NUMBER_LOV as STOCK_NUMBER_LOV "
                                         + ", a.CLIENT as CLIENT "
                                         + ", a.DC as DC "
                                         + ", a.STOCK_NUMBER as STOCK_NUMBER "
                                         + "from VW_INVBYSKU a "
                                         + ", CLIENT b "
                                         + "where 1=1 "
                                         + "and a.CLIENT_LOV = b.CLIENT "
                                         + "and a.CLIENT_LOV = '" + l_page.getParameterString( "CLIENT_LOV") + "' "
                                         + "and a.DC_LOV = '" + l_page.getParameterString( "DC_LOV") + "' "
                                         + "and a.STOCK_NUMBER_LOV = '" + l_page.getParameterString( "STOCK_NUMBER_LOV") + "' "
                                         );
    if( l_page.isDebug())
        l_header.dump( l_out, "HEADER");
        
    //=========================================================================
    // Get the second matrix of data.
    //=========================================================================
    wds_query l_matrix = l_db.db().select( "select distinct a.JOB_NUMBER as JOB_NUMBER "
                                         + ", a.QUANTITY_ON_HAND as QUANTITY_ON_HAND "
                                         + ", a.QUANTITY_RECEIVED as QUANTITY_RECEIVED "
                                         + ", a.QUANTITY_DAMAGED as QUANTITY_DAMAGED "
                                         + ", a.QUANTITY_ALLOCATED as QUANTITY_ALLOCATED "
                                         + ", a.QUANTITY_BACKORDER as QUANTITY_BACKORDER "
                                         + ", a.QUANTITY_USAGE as QUANTITY_USAGE "
                                         + ", a.REORDER_POINT as REORDER_POINT "
                                         + ", a.QUANTITY_REORDER as QUANTITY_REORDER "
                                         + ", a.QTY_AVAILABLE as QTY_AVAILABLE "
                                         + ", a.QTY_ON_ORDER as QTY_ON_ORDER "
                                         + ", to_char(a.NEXT_RECEIVING_DATE, 'mm/dd/yyyy') as NEXT_RECEIVING_DATE "
                                         + ", to_char(a.LAST_RECEIVING_DATE, 'mm/dd/yyyy') as LAST_RECEIVING_DATE "
                                         + ", to_char(a.LAST_SHIPPING_DATE, 'mm/dd/yyyy') as LAST_SHIPPING_DATE "
                                         + ", a.CLIENT_LOV as CLIENT_LOV "
                                         + ", a.DC_LOV as DC_LOV "
                                         + ", a.STOCK_NUMBER_LOV as STOCK_NUMBER_LOV "
                                         + ", to_char(a.DATE_CREATED, 'mm/dd/yyyy') as DATE_CREATED "
                                         + ", a.DEPARTMENT as DEPARTMENT "
                                         + ", a.STATUS as STATUS "
                                         + ", a.TYPE as TYPE "
                                         + ", a.UNIT_COST as UNIT_COST "
                                         + ", a.UNIT_OF_MEASURE as UNIT_OF_MEASURE "
                                         + ", a.UOFM_DESCRIPTION as UOFM_DESCRIPTION "
                                         + ", a.UOFM_QUANTITY as UOFM_QUANTITY "
                                         + ", a.CLIENT as CLIENT "
                                         + ", a.DC as DC "
                                         + ", a.STOCK_NUMBER as STOCK_NUMBER "
                                         + ", a.QUANTITY_UNSHIPPED as QUANTITY_UNSHIPPED "
                                         + "from VW_INVBYSKU a "
                                         + "where 1=1 "
                                         + "and a.CLIENT = '" + l_page.getParameterString( "CLIENT_LOV") + "' "
                                         + "and a.DC = '" + l_page.getParameterString( "DC_LOV") + "' "
                                         + "and a.STOCK_NUMBER = '" + l_page.getParameterString( "STOCK_NUMBER_LOV") + "' "
                                         );
    if( l_page.isDebug())
        l_matrix.dump( l_out, "MATRIX");
        
    //=========================================================================
    // Now, create the composite XML doument before final translation.
    //=========================================================================
    Vector l_queries = new Vector ();
    Vector l_names   = new Vector ();
    
    l_queries.add( l_header);  l_names.add( "header");
    l_queries.add( l_matrix);  l_names.add( "matrix");

    wds_xml_doc l_composite = wds_xml_doc.bindQueries( l_queries, l_names, "inv_by_sku_results");
    
    if( l_page.isDebug())
        l_composite.dump( l_out, "COMPOSITE XML");
        
    //=========================================================================
    // Transform the final document.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Transposing Document</h3>");
    l_composite.transform( wds_properties.GetProperties().http_base() + "/xlt/search_inv_by_sku.xlt", l_out.getWriter());
    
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
