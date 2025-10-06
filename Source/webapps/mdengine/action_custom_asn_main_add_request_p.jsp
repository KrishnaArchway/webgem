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
mde_screen      l_scrn = null;
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);
    wds_html_page.printParameters( session, request, l_out);

    wds_xml_session l_xsession = new wds_xml_session ((String)session.getAttribute( "setvars"));
    l_xsession.xmlTXHtml( l_out);
    
    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmASNMainPage.wg_save"
                              , 21
                              );

    l_sp2.setString(     l_page.getParameterString( "K_0_STOCK_NUMBER"));           // 01
    l_sp2.setStringDrop( l_page.getParameterString( "K_0_STATUS"),        wds_form.f_null_option);  // 02
    l_sp2.setString(     l_page.getParameterString( "K_0_ASN_NOMENCLATURE_ID"));    // 03
    l_sp2.setString(     l_page.getParameterString( "K_0_DESCRIPTION"));            // 04
    l_sp2.setStringDrop( l_page.getParameterString( "K_0_UNIT_OF_MEASURE"), wds_form.f_null_option); // 05
    l_sp2.setString(     l_page.getParameterString( "K_0_UOFM_QUANTITY"));          // 06
    l_sp2.setString(     l_page.getParameterString( "K_0_LOW_WATER"));              // 07
    l_sp2.setString(     l_page.getParameterString( "K_0_LEAD_TIME"));              // 08
    l_sp2.setString(     l_page.getParameterString( "K_0_IDEAL_MAX_QUANTITY"));     // 09
    l_sp2.setString(     l_page.getParameterString( "K_0_REVIEW_FOR_SCRAP_DATE"));  // 10
    l_sp2.setStringDrop( l_page.getParameterString( "K_0_SKU_TYPE"),      wds_form.f_null_option);  // 11
    l_sp2.setStringDrop( l_page.getParameterString( "K_0_STAKEHOLDER"),   wds_form.f_null_option);  // 12
    l_sp2.setStringDrop( l_page.getParameterString( "K_0_BUSINESS_UNIT"), wds_form.f_null_option);  // 13
    l_sp2.setString( l_page.getParameterString( "K_0_OWNER"));                  // 14
    l_sp2.setString( l_page.getParameterString( "K_0_REGULAR_FREQUENCY"));      // 15
    l_sp2.setString( l_page.getParameterString( "K_0_SUBSCRIPTION_ITEM"));      // 16
    l_sp2.setString( l_page.getParameterString( "K_0_COMMENTS"));               // 17
    l_sp2.setString( l_page.getParameterString( wds_form.f_button_field));      // 18
    l_sp2.setString( l_page.getParameterString( "MODE"));                       // 19

    int l_iIdxCode = l_sp2.setOutInt();
    int l_iIdxMsg  = l_sp2.setOutString();
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 20
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 21

    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    
    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        String l_flags = l_page.getParameterString( "K_0_GM_STORE_FLAG"); // 0
        l_flags += l_page.getParameterString( "K_0_CONSUMER_STORE_FLAG"); // 1
        l_flags += l_page.getParameterString( "K_0_PUSH_ONLY_FLAG");      // 2
        l_flags += l_page.getParameterString( "K_0_PRINTED_POD_FLAG");    // 3
        l_flags += l_page.getParameterString( "K_0_EFULFILLMENT_FLAG");   // 4
        l_flags += l_page.getParameterString( "K_0_DROPSHIP_FLAG");       // 5
        l_flags += l_page.getParameterString( "K_0_KIT_FLAG");            // 6
        
        mde_hash l_values = new mde_hash ();
        l_values.add( "MODE", l_page.getParameterString( "MODE").equals( "new")
                            ? "continue"
                            : l_page.getParameterString( "MODE"));
        l_values.add( "SKU", l_page.getParameterString( "K_0_STOCK_NUMBER"));
        l_values.add( "FLAGS", l_flags);
        
        String l_next_page = "action_custom_asn_pricing_page.jsp?I=" + l_values.encrypt();
        if(    (l_flags.substring( 0, 1).equals( "Y"))
            || (l_flags.substring( 1, 2).equals( "Y")))
            l_next_page = "action_custom_asn_estore_page.jsp?I=" + l_values.encrypt();            
        else if( l_flags.substring( 6, 7).equals( "Y"))
            l_next_page = "action_custom_asn_kit_page.jsp?I=" + l_values.encrypt();            
        
        wds_html_page.forwardURL( session, request, response, out, l_next_page);
    }

    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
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
    if(    wds_properties.GetProperties().show_unknown_exceptions()
        || (l_scrn == null))
    {
        l_out.println( "<h2>System Error</h2>");
        if( wds_properties.GetProperties().show_unknown_exceptions())
        {
            l_out.println( "<h2>Illegal</h2>");
            l_out.println( "<div class=\"known-exception-text\">"
                         + (l_scrn == null ? "l_scrn == null" : l_scrn.process_error( e.getMessage()).output_error_text())
                         + "</div>");
            l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
            l_out.println( "<pre>");
            l_out.dumpStackTrace( e);
            l_out.println( "</pre>");
        }
    }
    else
    {
        l_out.println( "<h2>Illegal</h2>");
        l_out.println( "<div class=\"known-exception-text\">"
                     + l_scrn.process_error( e.getMessage()).output_error_text()
                     + "</div>");
    }
    l_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
}
finally
{
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_cust_page == null)
        l_cust_page.close();
}
%>
