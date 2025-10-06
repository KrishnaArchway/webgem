<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.util.*
,java.io.*" %>
<%
String l_SrchSNAid  = "581";
int    l_num_rows   = 10;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmASNInitPage.verify_sku"
                              , 4
                              );
    
    l_sp2.setString( l_page.getParameterString( "STOCK_NUMBER"));                   // 01
    l_sp2.setString( l_page.getParameterButton( wds_form.f_button_field)); // 02

    int l_iIdxCode = l_sp2.setOutInt();    // 08
    int l_iIdxMsg  = l_sp2.setOutString(); // 09
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);

    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);

    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        String   l_button = l_page.getParameterString( wds_form.f_button_field);
        String   l_url    = "";
        wds_hash l_i      = new wds_hash ();

        l_i.add( "STOCK_NUMBER"
               , l_page.getParameterString( "STOCK_NUMBER"));

        if( l_button.equals( "new_sku"))
        {
            l_url = "action_custom_asn_main_page.jsp";
            l_i.add( "MODE", "new");
        }
        else if( l_button.equals( "new_sku2"))
        {
            l_url = "action_custom_asn_main_page.jsp";
            l_i.add( "MODE", "continue");
        }
        else if( l_button.equals( "clone_sku"))
        {
            l_url = "action_custom_asn_clone_sku.jsp";
        }
        else if( l_button.equals( "repl_sku"))
        {
            l_url = "action_custom_asn_replenish_sku.jsp";
        }
        else if( l_button.equals( "edit_sku"))
        {
            l_url = "action_custom_asn_main_page.jsp";
            //=================================================================
            // Edit mode is gone as of ARCHGM:822
            //=================================================================
          //l_i.add( "MODE", "edit");
            l_i.add( "MODE", "continue");
        }

        if( l_url.length() > 0)
            wds_html_page.forwardURL( session, request, response, out, l_url + "?I=" + l_i.encrypt());
        else
            l_out.println( "<h1>** UNRCOGNIZED BUTTON: " + l_button + "</h1>");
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
    if( l_cust_page != null)
        l_cust_page.close();
}
%>
