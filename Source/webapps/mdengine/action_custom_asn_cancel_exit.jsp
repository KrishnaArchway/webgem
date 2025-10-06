<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
String l_SrchSNAid  = "581";
int    l_num_rows   = 10;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Confirm Cancel");
    l_db                     = new mde_custom_page (l_page, l_out);
    
    wds_dateobj l_now = new wds_dateobj ();

    if( l_page.parameterExists( "SELF"))
    {
                         l_sp2 = new wds_oracle_sp( l_db.get_base_connection(), "frmASNMainPage.cancel_asn", 3);
                         l_sp2.setString( l_page.getParameterString( "STOCK_NUMBER"));    // 03
        int l_iIdxCode = l_sp2.setOutInt();     // 37
        int l_iIdxMsg  = l_sp2.setOutString();  // 38

        if( l_page.isDebug()) l_sp2.dump( l_out);
        l_sp2.execute();
        
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");
        int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 37
        String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 38
        
        if( l_page.isDebug()) l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

        if( l_iSQLCode != 0)
        {
            l_out.println( "<div class=\"known-exception-text\">Could not find distinct ASN_NOMENCLATURE record with STOCK_NUMBER = '" + l_page.getParameterString( "STOCK_NUMBER") + "' and ASN_TYPE = 'N'.</div>");
            //l_out.println( "<h3>** UNEXPECTED: " + l_SQLMsg + "</h3>");
        }
        else
        {
            String l_next_page = "action_custom_asn_sku_search.jsp";
            wds_html_page.forwardURL( session, request, response, out, l_next_page);
        }
    }
    else
    {
        if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
        wds_form l_form = new wds_form (l_out, "main", "action_custom_asn_cancel_exit.jsp");
        l_form.create_from_request( request);
        l_form.add( new wds_hidden( l_form, "self", "Y"));
        l_form.addButton( "cancel", "Yes", "", ""); // , "document.pst"+ l_form.form_name() +".encoding='multipart/form-data'; if( setButtonPresses( 'pst"+ l_form.form_name() +"', 'BTN_PRESSED', 'cancel')) process"+ l_form.form_name() +"( this);");
        l_form.addButton( "cancel", "No",  "", "", "history.go( -1);");
        l_form.m_table_class = "form-table-hide";
        l_out.println( "<p class=\"message-verifify\">If this is a new ASN (has not been approved by ACS) the entire ASN will be deleted.</p>");
        l_out.println( "<p class=\"message-verifify\">If this ASN is a change to an existing SKU, only the changes will be deleted.</p><br/>");
        l_out.println( "<p class=\"message-verifify\">Are you sure you wish to cancel this ASN?</p><br/><br/>");
        if( l_page.isDebug()) l_form.dump( l_out, "Form is");
        l_form.render_all();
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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
