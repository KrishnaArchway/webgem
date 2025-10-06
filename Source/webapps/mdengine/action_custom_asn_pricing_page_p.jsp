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
    if( l_page.isDebug()) l_out.println( "<pre>" + "Debug 0" + "</pre>");


    if( l_page.isDebug()) l_out.println( "<pre>" + "Debug 1" + "</pre>");
    
    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmASNPricingPage.wg_save"
                              , 27
                              );

    if( l_page.isDebug()) l_out.println( "<pre>" + "Debug 2" + "</pre>");

    l_sp2.setString(      l_page.getParameterString( "STOCK_NUMBER"));                               // 01
    l_sp2.setString(      l_page.getParameterString( "COST_CENTER"));                                // 02
    l_sp2.setStringDrop(  l_page.getParameterString( "TAXABLE"),           wds_form.f_null_option);  // 03
//Start - Changes made as per the heat ticket# 139715    
	//l_sp2.setStringDrop(  l_page.getParameterString( "COOP_SERVICE_ELIGIBLE"),     wds_form.f_null_option);  // 04
	l_sp2.setStringDrop(  l_page.getParameterString( "COOP_SALES_ELIGIBLE"),     wds_form.f_null_option);  // 04
//Ends - Changes made as per the heat ticket# 139715    
    l_sp2.setStringDrop(  l_page.getParameterString( "BARS_PROGRAM_CODE"), wds_form.f_null_option);  // 05
    l_sp2.setString(      l_page.getParameterString( "TRADE_ONE_ACCOUNT"));                          // 06
    l_sp2.setString(      l_page.getParameterString( "UNIT_COST"));                                  // 07
    l_sp2.setString(      l_page.getParameterString( "INSURANCE_VALUE"));                            // 08
    l_sp2.setString(      l_page.getParameterString( "DEFAULT_UNIT_PRICE"));                         // 09
    l_sp2.setStringDrop(  l_page.getParameterString( "BILLING_SYSTEM"),    wds_form.f_null_option);  // 10
    l_sp2.setStringDrop(  l_page.getParameterString( "BARS_TYPE_OF_SALE"), wds_form.f_null_option);  // 11
    l_sp2.setString(      l_page.getParameterString( "TRADE_ONE_SKU_BRIDGE"));                       // 12

    l_sp2.setArray(       l_page.getParameterArray( "V_BPG_",             wds_form.f_null_option));  // 13
    l_sp2.setArray(       l_page.getParameterArray( "V_STC_",             wds_form.f_null_option));  // 14
    l_sp2.setArray(       l_page.getParameterArray( "V_MINOQ_"));                                    // 15
    l_sp2.setArray(       l_page.getParameterArray( "V_MAXOQ_"));                                    // 16
    l_sp2.setArray(       l_page.getParameterArray( "V_SP_"));                                       // 17
    l_sp2.setArray(       l_page.getParameterArray( "V_ID_"));                                       // 18
	l_sp2.setArray(       l_page.getParameterArray( "V_DEL_"));                                      // 19
    l_sp2.setString( l_page.getParameterButton( wds_form.f_button_field));                           // 20
    l_sp2.setString( l_page.getParameterString( "MODE"));                                            // 21
//Start - Changes made as per the heat ticket# 139715        
	l_sp2.setStringDrop(  l_page.getParameterString( "COOP_SERVICE_ELIGIBLE"),     wds_form.f_null_option);  // 22
	//l_sp2.setStringDrop(  l_page.getParameterString( "COOP_SALES_ELIGIBLE"),     wds_form.f_null_option);  // 22
//End - Changes made as per the heat ticket# 139715    	
    //  -- Added by Vikrant for Cadillac Calenders: Refund amoount and Refund Site Code
	String ownreRebateAmount = l_page.getParameterString("OWNER_REBATE_AMOUNT");
    if(ownreRebateAmount==null || ownreRebateAmount.length()<1){
    	l_sp2.setDouble(0);	
    }else{
	    l_sp2.setDouble(		Double.parseDouble(ownreRebateAmount));	 //23
    }
    String ownerRebateSite = l_page.getParameterString("OWNER_REBATE_SITE");
    if(ownerRebateSite==null || ownerRebateSite.length()<1){
    	l_sp2.setString("");
    }else{
    	l_sp2.setString(		l_page.getParameterString("OWNER_REBATE_SITE"));						 //24
    }
    
	//Added by Shrinivas for WMAF changes
	l_sp2.setString( l_page.getParameterString( "COOP_WMAF_ELIGIBLE"));                                            // 25
	//Ends

    if( l_page.isDebug()) l_out.println( "<pre>" + "Debug 3" + "</pre>");

    int l_iIdxCode = l_sp2.setOutInt(); //26
    int l_iIdxMsg  = l_sp2.setOutString(); //27
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 26
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 27

    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);

    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        wds_hash l_values = new wds_hash ();
        l_values.add( "MODE", l_page.getParameterString( "MODE"));
        l_values.add( "STOCK_NUMBER", l_page.getParameterString( "STOCK_NUMBER"));
        
        String l_next_page = l_page.nextPage( "asn_wiz", "action_custom_asn_pricing_page.jsp")
                                            + "&I=" + l_values.encrypt()
                                            ;
        
        if(  ( l_page.getParameterString( wds_form.f_button_field).equals( "save_exit") )
          || ( l_page.getParameterString( wds_form.f_button_field).equals( "send"     ) ) )
            l_next_page = "action_custom_asn_sku_search.jsp?I=" + l_values.encrypt();

        wds_html_page.forwardURL( session, request, response, out, l_next_page);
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
