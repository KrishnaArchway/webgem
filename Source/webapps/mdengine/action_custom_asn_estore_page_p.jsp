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

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    // Now, take the form input from the previous page
    l_sp2 = new wds_oracle_sp (l_cust_page.get_base_connection()
                              , "frmASNEStorePage.wg_save"
                              , 24
                              );
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    
    //=========================================================================
    // Since this is a multiform, we will get our form objects so that they are
    // available for the objects.
    //=========================================================================
    /*Hashtable l_table = l_page.saveFiles( request
                                        , l_page.properties().upload_dir()
                                        , "JPG|GIF"
                                        );*/
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_page.dump( l_out);
    String l_mode = l_page.getParameterString( "MODE");                              

    l_sp2.setString(     l_page.getParameterString( "STOCK_NUMBER"));          // 01
    l_sp2.setString(     l_page.getParameterString( "E_STORE_DESCRIPTION"));   // 02
    //l_sp2.setStringDrop( l_page.getParameterString( "IMAGE_REQUIRED"),   wds_form.f_null_option);
    //l_sp2.setString(     l_page.getParameterString( "IMAGE_FILE_NAME"));      
  //  l_sp2.setStringDrop( l_page.getParameterString( "RESERVE_FOR_PUSH"), wds_form.f_null_option); // 03
  //l_sp2.setString(     l_page.getParameterString( "MS_DIVISION"));                
    l_sp2.setArray(      l_page.getSplitArray( "MS_DIVISION"));                   // 06
  //l_sp2.setString(     l_page.getParameterString( "DEPARTMENT"));            
  //l_sp2.setArray(      l_page.getSplitArray( "MS_DEPARTMENT"));                 // 
    l_sp2.setString(     l_page.getParameterString( "ORDER_MIN_QTY"));         // 07
    l_sp2.setString(     l_page.getParameterString( "ORDER_MAX_QTY"));         // 08
    l_sp2.setString(     l_page.getParameterString( "MS_WHO_CAN_ORDER"));         // 09
  //l_sp2.setArray(      l_page.getSplitArray( "WHO_CAN_ORDER"));              
  //l_sp2.setString(     l_page.getParameterString( "VEHICLE"));               
    l_sp2.setArray(      l_page.getSplitArray( "MS_VEHICLE"));                    // 10
  //l_sp2.setString(     l_page.getParameterString( "MODEL_YEAR"));            
    l_sp2.setArray(      l_page.getSplitArray( "MS_MODEL_YEAR"));                 // 11
  //l_sp2.setString(     l_page.getParameterString( "DWD_CATALOG"));           
  //l_sp2.setArray(      l_page.getSplitArray( "MS_DWD_CATALOG"));                // 
  //l_sp2.setString(     l_page.getParameterString( "CONSUMER_LOV"));          
  //l_sp2.setArray(      l_page.getSplitArray( "MS_CONSUMER_LOV"));               // 
    l_sp2.setArray(      l_page.getParameterArray(  "V_BPG_"));                // 12
    l_sp2.setArray(      l_page.getParameterArray(  "V_MINOQ_"));              // 13
    l_sp2.setArray(      l_page.getParameterArray(  "V_MAXOQ_"));              // 14
    l_sp2.setArray(      l_page.getParameterArray(  "V_STATUS_"));             // 15
    l_sp2.setArray(      l_page.getParameterArray(  "V_DEL_"));                // 16
    l_sp2.setArray(      l_page.getSplitArray( "MS_ASN_LINE"));                // 17
    l_sp2.setArray(      l_page.getSplitArray( "MS_ASN_BUS_SUPPORT"));         // 28
    l_sp2.setString(     l_page.getParameterButton( wds_form.f_button_field)); // 19
    l_sp2.setString(     l_page.getParameterString( "MODE"));                  // 20
    l_sp2.setString(     l_page.getParameterString( "HARD_OVER_LIMIT"));       // 21
	l_sp2.setString(     l_page.getParameterString( "WEB_ACTIVE_DATE"));       // 22 
    l_sp2.setString(     l_page.getParameterString( "OWNER_LIMIT_EXEMPT"));       // 23
    //l_sp2.setString(     (l_page.getParameterExists( "OWNER_LIMIT_EXEMPT") ? "Y" : "N"));  //

/*Added by 5/4/2012 for PDS 101413 on 04/25/2012*/
	l_sp2.setString(     l_page.getParameterString( "MS_SEARCH_TYPE"));       // 23
	l_sp2.setString(     l_page.getParameterString( "MS_BUSINESS_UNIT"));       // 23
/*Ends*/  
	int l_iIdxCode = l_sp2.setOutInt();    // 24
    int l_iIdxMsg  = l_sp2.setOutString(); // 25
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp2.exec_str() + "</pre>");
    l_sp2.execute();
    
    int    l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);
    String l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg);

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Forward to the correct page in the wizard
    //=============================================================================
    if( l_iSQLCode == 0)
    {
        //=========================================================================
        // Move the files
        //=========================================================================
        //l_page.moveFilesAndRename( l_cust_page.db(), l_SQLMsg, l_mode, l_out);
    
        wds_hash l_values = new wds_hash ();
        l_values.add( "MODE", l_page.getParameterString( "MODE"));
        l_values.add( "STOCK_NUMBER", l_page.getParameterString( "STOCK_NUMBER"));
        
        String l_next_page = l_page.nextPage( "asn_wiz", "action_custom_asn_estore_page.jsp")
                           + "&I=" + l_values.encrypt()
                           ;

        if(    (l_page.getParameterString( wds_form.f_button_field).equals( "send"))
            || (l_page.getParameterString( wds_form.f_button_field).equals( "save_exit")))
            l_next_page = "action_custom_asn_sku_search.jsp?I=" + l_values.encrypt();

        wds_html_page.forwardURL( session, request, response, out, l_next_page);
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");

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
