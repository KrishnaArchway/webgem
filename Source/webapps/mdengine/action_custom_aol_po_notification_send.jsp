<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out   = new mde_skinstream (out);
mde_custom_page l_db    = null;
wds_oracle_sp   l_sp    = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Retrieve the page data via wds_oracle_sp object access to stored procedure
    //=========================================================================
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmAOLSKUNotification.send_email"
                             , 25);
    
    l_sp.setStringBlank( l_page.getParameterStringNullable( "AS_STOCK_NUMBER"));
    l_sp.setStringBlank( l_page.getParameterStringNullable( "DS_STOCK_NUMBER"));
    l_sp.setString(      l_page.getParameterString(         "STOCK_NUMBER"));
    l_sp.setStringBlank( l_page.getParameterString(         "NOMENCLATURE_ID"));
    l_sp.setString(      l_page.getParameterString(         "DIRECT_TO_STORE"));
    l_sp.setString(      l_page.getParameterString(         "DESCRIPTION"));
    l_sp.setStringDrop(  l_page.getParameterString(         "PARTNER_ID"),    wds_form.f_null_option);
    l_sp.setStringDrop(  l_page.getParameterString(         "PROFILE_ID"),    wds_form.f_null_option);
    l_sp.setString(      l_page.getParameterString(         "CLIENT"));
    l_sp.setString(      l_page.getParameterString(         "SHIP_UOFM"));
    l_sp.setString(      l_page.getParameterString(         "UNIT_COST"));
    l_sp.setStringBlank( l_page.getParameterStringNullable( "ROM_PER_BOK"));
    l_sp.setStringBlank( l_page.getParameterStringNullable( "PO_NUMBER"));
    l_sp.setString(      l_page.getParameterString(         "DROPSHIP_FLAG"));
    l_sp.setString(      l_page.getParameterString(         "BUSINESS_PARTNER"));
    l_sp.setString(      l_page.getParameterStringNullable( "DELIVERY_DATE"));
    l_sp.setString(      l_page.getParameterStringNullable( "DELIVERY_QUANTITY"));
    l_sp.setStringBlank( l_page.getParameterStringNullable( "VENDOR_LABLES_DATE"));
    l_sp.setStringBlank( l_page.getParameterStringNullable( "LABEL_QUANTITY"));
    l_sp.setString(      l_page.getParameterString(         "IN_STORE_DATE"));
    if( l_page.parameterExists( "CARRIER"))
    {
    l_sp.setStringDrop(  l_page.getParameterString(         "CARRIER"),       wds_form.f_null_option);
    l_sp.setStringDrop(  l_page.getParameterString(         "SHIPMENT_TYPE"), wds_form.f_null_option);
    }
    else
    {
    l_sp.setStringNull();
    l_sp.setStringNull();
    }
    l_sp.setStringBlank( l_page.getParameterStringNullable( "BUSINESS_PARTNER2"));

    int l_iIdxCode = l_sp.setOutInt();
    int l_iIdxErrm = l_sp.setOutString();
    
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( l_out);
    
    if( l_page.isDebug()) l_out.println( "<h2>SQL Returns (" 
                                       + l_sp.getOutInt( l_iIdxCode)
                                       + "|"
                                       + l_sp.getOutString( l_iIdxErrm)
                                       + ")</h2>"
                                       );
    
    if( l_sp.getOutInt( l_iIdxCode) != 0)
    {
        //throw new wds_form_exception( "** UNEXPECTED DATABASE ERROR: " + l_sp.getOutString( l_iIdxErrm));
        Vector l_errs = wds_utils.split( l_sp.getOutString( l_iIdxErrm).substring( 1, l_sp.getOutString( l_iIdxErrm).length()), "|");
        l_out.println( "<div class=\"known-exception-text\">");
        l_out.println( "<ul>");
        for( int i = 0; i < l_errs.size(); ++i)
            l_out.println( "<li>"
                         + (String)l_errs.get( i)
                         + "</li>"
                         );
        l_out.println( "</ul>");
        l_out.println( "</div>");

        l_out.println( "<form><input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;</form>");
    }
    else
    {
        //wds_form l_form = new wds_form (l_out, "main", "action_custom_aol_po_notification_p.jsp?self=Y");
        //l_form.create_from_request( request);
        //l_form.setSubmitButtonText( "Send Again");
        //l_form.render();
        
        l_out.println( "<form name=\"main\" method=\"post\" action=\"action_custom_aol_po_notification_p.jsp?self=Y\">");
        Enumeration l_enum = request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name  = (String)l_enum.nextElement();
            String l_arg_value = request.getParameter( l_arg_name);
            l_out.println( "<input type=\"hidden\" name=\"" + l_arg_name + "\" value=\"" + l_arg_value + "\"/>");
        }
        l_out.println( "<input type=\"hidden\" name=\"message\" value=\"" + l_sp.getOutString( l_iIdxErrm) + "\"/>");
        if( l_page.isDebug())
            l_out.println( "<input type=\"submit\" name=\"continue\" value=\"Skip To Next Page\"/>");
        l_out.println( "</form>");
        if( !l_page.isDebug())
        {
            l_out.println( "<script language=\"JavaScript\">");
            l_out.println( "function onPageLoad()");
            l_out.println( "{");
            l_out.println( "    main.submit();");
            l_out.println( "}");
            l_out.println( "</script>");
        }
    }
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin( l_page.session());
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
