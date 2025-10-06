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

    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmASNNotification.wg_save"
                              , 11
                              );
    
    l_sp2.setString(     l_page.getParameterString( "PSEXISTINGSKU"));                        // 01
    l_sp2.setString(     l_page.getParameterString( "PNQTYREVD"));                            // 02
    l_sp2.setString(     l_page.getParameterString( "PDESTDATE"));                            // 03
    l_sp2.setString(     l_page.getParameterString( "PSASNSTATUS"));                          // 04
    l_sp2.setString(     l_page.getParameterString( "DESCRIPTION"));                          // 05
    l_sp2.setString(     l_page.getParameterString( "PSSUPPLIER"));                           // 06
    l_sp2.setString(     l_page.getParameterString( "PSASNNUMBER"));                          // 07
    l_sp2.setStringDrop( l_page.getParameterString( "ASN_NOMN_ID"), wds_form.f_null_option);  // 08

    l_sp2.setString(     l_page.getParameterButton( wds_form.f_button_field)); // 09

    int l_iIdxCode = l_sp2.setOutInt();    // 10
    int l_iIdxMsg  = l_sp2.setOutString(); // 11
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);

    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);

    //=============================================================================
    // Forward to the correct page in the wizard
    //=============================================================================
    if (l_iSQLCode == 0)  // the procedure failed, print error
    {
        l_out.println( "<div class=\"action-add-response-success-text\">" 
                     + l_SQLMsg
                     + "</div>");
        
        l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Continue\" onClick=\"location.href = 'action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "PSEXISTINGSKU")) + "';\"/>");
        
        //if( l_page.getParameterString( wds_form.f_button_field).equals( "save_exit"))
        //	l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "\"/>");
        //else
        //	l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>");
    }    

    // get the button that was pressed on the last screen
    //String v_button =  l_page.getParameterString( wds_form.f_button_field);
    //if( l_page.isDebug())
    //   l_out.println ("<h4>v_button = " + v_button + ".</h4>");
    //// depending what button is, do various things, will use a 5 branch if elseif
    //
    //int    l_iSQLCode = 0;
    //String l_SQLMsg = null; 
    //if (v_button.equals("Send"))
    //{
    //   // Now, take the form input from the previous page
    //   l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
    //                             , "frmASNNotification.REPLENISH_SKU"
    //                             , 6
    //                             );
    //   
    //   l_sp2.setString( l_page.getParameterString( "PSEXISTINGSKU"));  // 01
    //   l_sp2.setString( l_page.getParameterString( "PSSUPPLIER"));     //02
    //   l_sp2.setInt( l_page.getParameterInt( "PNQTYREVD"));     //03
    //   l_sp2.setString( l_page.getParameterString( "PDESTDATE")); //04
    //
    //   int l_iIdxCode = l_sp2.setOutInt();
    //   int l_iIdxMsg  = l_sp2.setOutString();
    //   
    //   if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    //   l_sp2.execute();
    //   
    //   l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 19
    //   l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 20
    //
    //   if( l_page.isDebug())
    //       l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    //}
    //else if (v_button.equals("Approve"))
    //{
    //   // Now, take the form input from the previous page
    //   l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
    //                             , "frmASNNotification.Approve_replenishment"
    //                             , 3
    //                             );
    //
    //   l_sp2.setInt( l_page.getParameterInt( "PSASNNUMBER")); //03
    //
    //   int l_iIdxCode = l_sp2.setOutInt();
    //   int l_iIdxMsg  = l_sp2.setOutString();
    //   
    //   if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    //   l_sp2.execute();
    //   
    //   l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 19
    //   l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 20
    //
    //   if( l_page.isDebug())
    //       l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    //}
    //else if (v_button.equals("Hold"))
    //{
    //   // Now, take the form input from the previous page
    //   l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
    //                             , "frmASNNotification.Hold_replenishment"
    //                             , 3
    //                             );
    //   
    //   l_sp2.setInt( l_page.getParameterInt( "PSASNNUMBER")); //03
    //
    //   int l_iIdxCode = l_sp2.setOutInt();
    //   int l_iIdxMsg  = l_sp2.setOutString();
    //   
    //   if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    //   l_sp2.execute();
    //   
    //   l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 19
    //   l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 20
    //
    //   if( l_page.isDebug())
    //       l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    //}
    //else if (v_button.equals("Cancel"))
    //{
    //   // Now, take the form input from the previous page
    //   l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
    //                             , "frmASNNotification.Cancel_replenishment"
    //                             , 3
    //                             );
    //   
    //   l_sp2.setInt( l_page.getParameterInt( "PSASNNUMBER")); //03
    //
    //   int l_iIdxCode = l_sp2.setOutInt();
    //   int l_iIdxMsg  = l_sp2.setOutString();
    //   
    //   if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    //   l_sp2.execute();
    //   
    //   l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);   // 19
    //   l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); // 20
    //
    //   if( l_page.isDebug())
    //       l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");
    //}
    //// check for error and display results
    //if (l_iSQLCode < 0)  // the procedure failed, print error
    //{
    //  l_out.println( "<div class=\"known-exception-text\">" 
    //               + l_SQLMsg
    //               + "</div>");
    //}
    //else // the procedure worked print output
    //{
    //  l_out.println( "<div class=\"action-add-response-success-text\">" 
    //               + l_SQLMsg
    //               + "</div>");
    //}    
    
    // in either case (success or failure, add back button
    //l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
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
