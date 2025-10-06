<%@ page import="com.wds.html.*
,com.wds.utils.*                                
,com.wds.xml.*
,com.wds.mde.*
,org.apache.regexp.RE
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp2          = null;

String          l_cache_prefix      = "rs_";
String          l_cache_name_stores = "stores";

try
{
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");

    //=============================================================================
    // Page Header
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Page Header" + "</h3>");

    l_cust_page = new mde_custom_page (l_page, l_out);

    //=============================================================================
    // wg_save
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "wg_save" + "</h3>");

    // We need to do this in a loop because there may be thousands (yes thousands) of stores 

    int    l_iSQLCode = 0;
    String l_SQLMsg   = "";

    String  l_stores_queue          = l_page.getParameterString( "STORES");
    int     l_stores_queue_index    = -1;
    String  l_stores_block          = "";
    String  l_stores_new            = "";
    int     l_store_start           = -1;
    int     l_store_block_count_max = 900;
    int     l_store_block_count     = 0;
    boolean l_done                  = false;

    if( l_page.isDebug()) l_out.println( "<h3>" + "l_stores_queue = " + l_stores_queue + "</h3>");
																					  
    while( !l_done )
    {
        l_stores_queue_index++;

        if( l_store_start == -1 ) // If we are looking for the start of a store
        {
            if( l_stores_queue_index != l_stores_queue.length() ) 
                if( Character.isLetterOrDigit(l_stores_queue.charAt(l_stores_queue_index)) )
                    l_store_start = l_stores_queue_index;
        }
        else // Otherwise we are currently constructing a store
        {
            if( ( l_stores_queue_index == l_stores_queue.length()                      ) ||
                ( !Character.isLetterOrDigit(l_stores_queue.charAt(l_stores_queue_index) )                                                ) )
            {
                // if we already have stores in the new block then add the comma
                if( !l_stores_block.equals("") ) l_stores_block += ",";
                l_stores_block += l_stores_queue.substring(l_store_start,l_stores_queue_index);

                // if we already have stores in the new list then add the comma
                if( !l_stores_new.equals("") ) l_stores_new += ",";
                l_stores_new += l_stores_queue.substring(l_store_start,l_stores_queue_index);

                l_store_start = -1;    // we are now looking for a new store
                l_store_block_count++; // increment the store count for this block
            }
        }

        if( l_stores_queue_index == l_stores_queue.length() ) l_done = true; // if we are out of characters in the incoming store list then we are done

        if( ( l_store_block_count == l_store_block_count_max ) || // if we have filled this block with stores
            ( l_done && l_store_block_count > 0              ) )  // if we are done and still have stores in the block
        {
  
            l_sp2 = new wds_oracle_sp( l_cust_page.get_base_connection()
                                     , "frmAOLInactiveShipment.suspend_shipments"
                                     , 11
                                     );
            
            l_sp2.setString(     l_page.getParameterString( "PARTNER_ID"));                                 // 01
            l_sp2.setString(     l_page.getParameterString( "EFFECTIVE_DATE_FROM"));                        // 02
            l_sp2.setString(     l_page.getParameterString( "EFFECTIVE_DATE_TO"));                          // 03
            l_sp2.setStringDrop( l_page.getParameterString( "CYCLE"),             wds_form.f_null_option);  // 04
            l_sp2.setStringDrop( l_stores_block                                 , wds_form.f_null_option);  // 05
            l_sp2.setStringDrop( l_page.getParameterString( "PROFILES_ALL_FLAG"), wds_form.f_null_option);  // 06
            l_sp2.setString(     l_page.getParameterString( "PROFILES_EXCEPT_FLAG"));                       // 07
            l_sp2.setString(     l_page.getParameterString( "PROFILES_SELECTED_FLAG"));                     // 08
            l_sp2.setString(     l_page.getParameterString( "PROFILES_SELECTED"));                          // 09
            int l_iIdxCode = l_sp2.setOutInt();                                                             // 10
            int l_iIdxMsg  = l_sp2.setOutString();                                                          // 11
            l_sp2.execute();
            
            l_iSQLCode = l_sp2.getOutInt( l_iIdxCode);                                                            
            l_SQLMsg   = l_sp2.getOutString( l_iIdxMsg); 
      
            if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
            if( l_page.isDebug()) l_out.println( "<h3>" + "Processed Stores: " + l_stores_block + "</h3>");
  
            if( l_iSQLCode != 0 ) l_done = true;    
  
            l_store_block_count = 0; 
            l_stores_block = "";	 
        }
    }

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);

    //=========================================================================
    // Cache the stores because there could by many of them 
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Cache the stores because there could by many of them" + "</h3>");

    if( l_page.session().cachedQueryExists( l_cache_prefix + l_cache_name_stores))
        l_page.session().removeCachedQuery( l_cache_prefix + l_cache_name_stores);
    
    RE l_re = new RE( "([ \n\r\t,]+)");
    String[] l_stores = l_re.split( l_stores_new );                               
    
    wds_query     l_query_stores     = new wds_query(l_stores);
    wds_xml_query l_query_stores_doc = new wds_xml_query(l_query_stores);

    if( l_page.isDebug())
    {
        l_out.println( "<h4>Display Stores XML</h4>");    l_query_stores_doc.htmlXmlOut( l_out);
        l_out.println( "<h4>Display Stores Matrix</h4>"); l_query_stores.dump( l_out);
    }

    l_page.session().cacheQuery( l_cache_prefix + l_cache_name_stores, l_query_stores);
    l_page.writeSession();

    //=========================================================================
    // Forward the page
    //=========================================================================
    if( l_iSQLCode == 0)
    {
        l_out.println( "<h4>Changes Written</h4>");
        if( !l_page.isDebug())
        {
            l_out.println( "<script language=\"JavaScript\">");
            l_out.println( "function onPageLoad()");
            l_out.println( "{");
            l_out.println( "    main_form.submit();");
            l_out.println( "}");
            l_out.println( "</script>");
        }
        l_out.println( "<form name=\"main_form\" action=\"action_custom_reinstate_shipments_results_page.jsp\" method=\"POST\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"PARTNER_ID\" value=\"" + l_page.getParameterString( "PARTNER_ID")                        + "\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"PKG_PROFILE\" value=\""+ (l_page.getParameterExists("PKG_PROFILE") ? l_page.getParameterString( "PKG_PROFILE") : "-null-") +"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"START_DATE\" value=\""+ l_page.getParameterString( "EFFECTIVE_DATE_FROM") +"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"END_DATE\" value=\""+ l_page.getParameterString( "EFFECTIVE_DATE_TO") +"\">");
        l_out.println( "<input type=\"HIDDEN\" name=\"MESSAGE\"    value=\"" + "Shipping has been suspended for the following Stores/Profiles" + "\">");
        if( !l_page.isDebug())
            l_out.println( "<p>Please wait a moment while forwarding to	the results page....</p>");
        else
            l_out.println( "<input class=\"form-button\" type=\"submit\"name=\"second_page\" value=\"Search Page\">");
        l_out.println( "</form>");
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
