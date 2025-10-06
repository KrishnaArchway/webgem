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
    wds_html_page.printParameters( session, request, l_out);

    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmGMBPDetailMaint.wg_save"
                              , 11	//ARCHGM 864
                              );

    l_sp2.setStringDrop( l_page.getParameterString( "BUSINESS_PARTNER_ID"), wds_form.f_null_option);
    l_sp2.setString(     l_page.getParameterString( "RESPONSIBILITY_ID"));
    l_sp2.setStringDrop( l_page.getParameterString( "DLR_COUN_RESP_ID"),    wds_form.f_null_option);	//ARCHGM 864
//  l_sp2.setString(     l_page.getParameterString( "DEALER_WORLD_ID"));								//ARCHGM 864
//	code changed by Vikrant Khenat on August 26, 2008 to force Delaer World Id to upper case
    l_sp2.setString(     (l_page.getParameterString( "DEALER_WORLD_ID")).toUpperCase()	);				//ARCHGM 864
    l_sp2.setStringDrop( l_page.getParameterString( "ESTORE_RL_ID"),        wds_form.f_null_option);
    l_sp2.setString(     l_page.getParameterString( "STAKE_HLDR_RSP_ID"));
    l_sp2.setStringDrop( l_page.getParameterString( "IMANEG_RL_ID"),        wds_form.f_null_option);
    l_sp2.setString(     l_page.getParameterString( "ORDER_LIMITS_CAT_ID"));
    l_sp2.setString(     l_page.getParameterString( wds_form.f_button_field));

    int l_iIdxCode = l_sp2.setOutInt();
    int l_iIdxMsg  = l_sp2.setOutString();

    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    if( l_page.isDebug()) l_sp2.dump( l_out);
    
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 27
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 28
    
    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    
    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    
    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        l_page.session().generate_bc_html( l_out);
        l_out.println( "<div class=\"action-add-response-success-text\">"
                     + "Successfully Updated User Security"
                     + "</div>"
                     );
            
        l_out.println( "<input class=\"form-button\" "
                            + "type=\"button\" "
                            + "value=\"Continue\" "
                            + "onClick=\"location.href = '" + l_page.session().get_next_to_last_bc_url() + "';\"/>&nbsp;&nbsp;");
            
        //wds_html_page.forwardURL( session, request, response, out, l_next_page);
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
