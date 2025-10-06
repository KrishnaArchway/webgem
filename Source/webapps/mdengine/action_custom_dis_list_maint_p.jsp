<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
String l_SrchSNPres = "392";
String l_SrchSNAid  = "581";
int    l_num_rows   = 10;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_screen      l_scrn = null;
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_wg_send      = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page              = new mde_custom_page (l_page, l_out);

    
    
    String l_email_address = l_cust_page.db().selectValueString( "select e_mail "
                                                               + "from user_id "
                                                               + "where user_id = '" + l_page.session().getValue( "user_id") + "'");
    
    if( l_page.isDebug()) l_out.println( "<h4>Sent to " + l_email_address + "</h4>");

    String l_DELETE_DATE       = l_page.parameterExists( "DELETE_DATE")
                               ? l_page.getParameterString( "DELETE_DATE")
                               : ""
                               ;
    String l_SHIPPING_NAME     = l_page.parameterExists( "SHIPPING_NAME")
                               ? l_page.getParameterString( "SHIPPING_NAME")
                               : ""
                               ;
    String l_SHIPPING_ADDRESS1 = l_page.parameterExists( "SHIPPING_ADDRESS1")
                               ? l_page.getParameterString( "SHIPPING_ADDRESS1")
                               : ""
                               ;
    String l_SHIPPING_ADDRESS2 = l_page.parameterExists( "SHIPPING_ADDRESS2")
                               ? l_page.getParameterString( "SHIPPING_ADDRESS2")
                               : ""
                               ;
    String l_SHIPPING_CITY     = l_page.parameterExists( "SHIPPING_CITY")
                               ? l_page.getParameterString( "SHIPPING_CITY")
                               : ""
                               ;
    String l_SHIPPING_STATE    = l_page.parameterExists( "SHIPPING_STATE")
                               ? l_page.getParameterString( "SHIPPING_STATE")
                               : ""
                               ;
    String l_SHIPPING_ZIP      = l_page.parameterExists( "SHIPPING_ZIP")
                               ? l_page.getParameterString( "SHIPPING_ZIP")
                               : ""
                               ;
    
    l_wg_send           = new wds_oracle_sp( l_cust_page.get_base_connection()
                                           , "frmMFInvDistributeSpc.wg_send"
                                           , 26);

    l_wg_send.setString ( "20");                                                               // p_CLIENT           
    l_wg_send.setString ( l_page.getParameterString( "CATEGORY_ID"));                          // p_Section          
    l_wg_send.setString ( l_page.getParameterString( "CONTACT_NAME"));                         // p_ContactName      
    l_wg_send.setString ( l_page.getParameterString( "PHONE_NUM"));                            // p_ContactPhone     
    l_wg_send.setString ( l_page.getParameterString( "PROGRAM_NAME"));                         // p_ProgramName      
    l_wg_send.setString ( l_page.getParameterString( "DIST_DATE"));                            // p_DistributeDate   
    l_wg_send.setString ( l_page.getParameterString( "SHIPPING_INSTRUCTIONS"));                // p_ShpInstruction   
    l_wg_send.setString ( l_page.getParameterString( "DISP_OF_MATERIALS"));                    // p_Disposition      

    // These are optional parameters depending on what DISP_OF_MATERIALS
    // is set to
    l_wg_send.setString ( l_DELETE_DATE);                                                      // p_DeleteDate       
    l_wg_send.setString ( l_SHIPPING_NAME);                                                    // p_Name             
    l_wg_send.setString ( l_SHIPPING_ADDRESS1);                                                // p_Address1         
    l_wg_send.setString ( l_SHIPPING_ADDRESS2);                                                // p_Address2
    l_wg_send.setString ( l_SHIPPING_CITY);                                                    // p_City             
    l_wg_send.setString ( l_SHIPPING_STATE);                                                   // p_State            
    l_wg_send.setString ( l_SHIPPING_ZIP);                                                     // p_Zip              

    l_wg_send.setString ( l_page.getParameterString( "ADDRESS_TYPE"));                         // p_AddressType      
    l_wg_send.setString ( l_page.getParameterString( "BP_LIST"));                              // p_ShipToBPCatIDs   

    l_wg_send.setArray  ( l_page.getCBKeyArray( "BP_TYPE_"));                                  // p_ShpToLocs        
    
    l_wg_send.setArray  ( l_page.getParameterArray( "MTR_SN"));                                // p_SKU              
    l_wg_send.setArray  ( l_page.getParameterArray( "MTR_SPQ"));                               // p_ShpProFileQtyFlag
    l_wg_send.setArray  ( l_page.getParameterArray( "MTR_PT",   wds_form.f_null_option, "0")); // p_Profile          
    l_wg_send.setArray  ( l_page.getParameterArray( "MTR_SKUD", wds_form.f_null_option, "0")); // p_ProfileSKU       
    l_wg_send.setArray  ( l_page.getParameterArray( "MTR_OPQ"));                               // p_SKUFixedQty      
    l_wg_send.setArray  ( l_page.getParameterArray( "MTR_ESQ",  "",                     "0")); // p_EstimateQty      

    l_wg_send.setInt    ( l_page.getParameterInt( "NUM_BP"));                                  // p_TotalBP          
    l_wg_send.setString ( l_email_address);                                                    // p_SendTo           
    
    if( l_page.isDebug()) l_out.println( "<h4>Executing Stored Procedure</h4>");
    if( l_page.isDebug()) l_wg_send.dump( l_out);
    l_wg_send.execute();
    
    if( l_page.isDebug()) l_out.println( "<h4>Closing Statement</h4>");
        
    //l_sp = new wds_oracle_sp ( l_cust_page.get_base_connection()
    //                         , "frmMFInvDistributeSpc.test_array"
    //                         , 2);
    //Vector l_args = new Vector ();
    //l_args.add( (Object)"a1");
    //l_args.add( (Object)"a2");
    //l_args.add( (Object)"a3");
    //
    //              //l_wg_send.setString( "a1`|a2|a3");
    //                l_wg_send.setArray( l_args);
    //int l_iOutIdx = l_wg_send.setOutString();
    //
    //if( l_page.isDebug()) l_wg_send.dump( l_out);
    //l_wg_send.execute();
    //String out_msg = l_wg_send.getOutString( l_iOutIdx);
    //
    //if( l_page.isDebug()) l_out.println( "array test out_msg: " + out_msg);
    //    
    ////l_sp = new wds_oracle_sp (l_cust_page.get_base_connection()
    ////                         , "Get_ORA_Output_Directory"
    ////                         , 1
    ////                         , true);
    ////int l_iOutIdx = l_wg_send.setOutString();
    ////int l_iErrIdx = l_wg_send.setOutString();
    ////if( l_page.isDebug()) l_wg_send.dump( l_out);
    ////l_wg_send.execute();
    ////String out_msg          = l_wg_send.getOutString( l_iErrIdx);
    ////String oracle_directory = l_wg_send.getOutString( l_iOutIdx);
    ////if( l_page.isDebug()) l_out.println( "<h4>out_msg: " + out_msg + "</h4>");
    ////if( l_page.isDebug()) l_out.println( "<h4>oracle_directory: " + oracle_directory + "</h4>");
    //
    //String sUser    = l_page.session().getValue(    "USER_ID");
    //if( l_page.isDebug()) l_out.println( "<h4>sUser: " + sUser + "</h4>");
    //int    nTotalBP = l_page.getParameterInt( "NUM_BP");
    //if( l_page.isDebug()) l_out.println( "<h4>nTotalBP: " + nTotalBP + "</h4>");
    //
    ////=============================================================================
    //// Validate data here...
    ////=============================================================================
    //
    //wds_query l_times = l_cust_page.db().select( "select to_char( sysdate, 'yymmddhhmiss') as t1"
    //                                    + ", to_char( sysdate, 'dd-mon-yyyy hh:mi:ss') as t2 "
    //                                    + "from dual");
    ////if( l_page.isDebug()) l_out.println( "<h4>l_times " + l_times + "</h4>");
    //
    //String sFileName = "DS_" + l_times.col( 0, 0).getString() + ".txt";
    //if( l_page.isDebug()) l_out.println( "<h4>sFileName: " + sFileName + "</h4>");
    //
    //String sSection_desc = l_page.getParameterString( "CATEGORY_ID").equals( wds_form.f_null_option)
    //                     ? null
    //                     : l_cust_page.db().selectValueString( "select description "
    //                                                  + "from category "
    //                                                  + "where category_id = " + l_page.getParameterString( "CATEGORY_ID"))
    //                     ;
    //if( l_page.isDebug()) l_out.println( "<h4>sSection_desc: " + sSection_desc + "</h4>");
    //
    //if( l_page.isDebug()) l_out.println( "<h4>Closed</h4>");
    //
    //
    //Vector Record_Tab = new Vector ();
    //
    //Record_Tab.add( (Object)("Distribute Specification with Order SUBMITTED BY " + sUser + "ON " + l_times.col( 0, 1).getString()));
    //Record_Tab.add( (Object)("SUBMITTED BY " + sUser + "ON " + l_times.col( 0, 1).getString()));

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
    if( l_wg_send != null)
        l_wg_send.closeStmt();
    if( l_cust_page != null)
        l_cust_page.close();
}
%>
