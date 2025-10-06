<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out       = new mde_skinstream (out);
mde_custom_page l_cust_page = null;
wds_oracle_sp   l_sp        = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_cust_page = new mde_custom_page (l_page, l_out);

    wds_html_page.printParameters( session, request, l_out);
    
    //=========================================================================
    // Save All Uploaded Files
    //=========================================================================
    Hashtable l_table = l_page.saveFiles( request
                                        , l_page.properties().upload_dir()
                                        , "XLS|TXT");
    if( l_page.isDebug()) l_page.dump( l_out);

    //=========================================================================
    // Show the uploaded file name.
    //=========================================================================
    String l_file_name = l_page.getParameterString( "UPLOAD_FILE");
    l_out.println( "<h4>The file uploaded: " + l_file_name + "</h4>");

    String l_legal_extensions = "XLS|TXT";
    if( wds_mail.isInMimeTypeList( l_file_name, l_legal_extensions))
    {
        if( l_page.isDebug()) l_out.println( "<h4>Upload Passed</h4>");
        Vector l_attachments = new Vector ();
        String l_fileName = l_page.properties().upload_dir() + File.separator + l_file_name;
        l_attachments.add( l_fileName);
        if( l_page.isDebug()) l_out.println( "<pre><b>Attachment path</b>: " + l_fileName + "</pre>");
        
        l_sp = new wds_oracle_sp ( l_cust_page.get_base_connection()
                                 , "frmPushOrderPage.get_email_info"
                                 , 13);
    
        l_sp.setString( l_page.getParameterString( "IM_PUSH_REQUEST_ID"));
        int i_email_title          = l_sp.setOutString();  // p_email_title          
        int i_email_date           = l_sp.setOutString();  // p_email_date           
        int i_email_push_descr     = l_sp.setOutString();  // p_email_push_descr     
        int i_email_contact_name   = l_sp.setOutString();  // p_email_contact_name   
        int i_email_contact_phone  = l_sp.setOutString();  // p_email_contact_phone  
        int i_email_contact_email  = l_sp.setOutString();  // p_email_contact_email  
        int i_email_num_orders     = l_sp.setOutString();  // p_email_num_orders     
        int i_send_to_address      = l_sp.setOutString();  // p_send_to_address
        int i_subject_line         = l_sp.setOutString();  // p_subject_line
        int i_stock_list           = l_sp.setOutCursor();  // p_stock_list          
        int i_return_code          = l_sp.setOutInt();     // p_return_code         
        int i_return_value         = l_sp.setOutString();  // p_return_value        
    
        if( l_page.isDebug()) l_sp.dump( l_out);        
    
        l_sp.execute();
        
        if( l_sp.getOutInt( i_return_code) == 0)
        {
            wds_stream l_bdy = new wds_sstream ();
            l_bdy.println( l_sp.getOutString( i_email_title));
            l_bdy.println( "Date: "             + l_sp.getOutString( i_email_date));
            l_bdy.println( "Push Description: " + l_sp.getOutString( i_email_push_descr));
            l_bdy.println( "Contact Name: "     + l_sp.getOutString( i_email_contact_name));
            l_bdy.println( "Contact Phone: "    + l_sp.getOutString( i_email_contact_phone));
            l_bdy.println( "Contact Email: "    + l_sp.getOutString( i_email_contact_email));
            l_bdy.println( "");
            l_bdy.println( "Number of Orders: " + l_sp.getOutString( i_email_num_orders));
            l_bdy.println( "");
            l_bdy.println( "Item List                                Quantity Needed");
            
            wds_query l_qry = l_sp.getQuery();
            String l_blanks = "                                        ";        
            for( int i = 0; i < l_qry.num_rows(); ++i)
            {
                l_bdy.println( l_qry.col( i, 0).getString()
                             + l_blanks.substring( 0, l_blanks.length() - l_qry.col( i, 0).getString().length())
                             + l_qry.col( i, 1).getString());
            }
            
            if( l_page.isDebug())
            {
                l_out.println( "<h4>Email</h4>");
                l_out.println( "<span class=\"table-dump\">");
                l_out.println( "<table cellspacing=\"0\">");
                l_out.println( "<tr><th>SMTP Host:</th><td>"  + l_page.properties().smtp_host() + "</td></tr>");
                l_out.println( "<tr><th>SMTP Port:</th><td>"  + l_page.properties().smtp_port() + "</td></tr>");
                l_out.println( "<tr><th>From:</th><td>"       + l_page.properties().error_email_from() + "</td></tr>");
                l_out.println( "<tr><th>Sending To:</th><td>" + l_sp.getOutString( i_send_to_address)  + "</td></tr>");
                l_out.println( "<tr><th>Title:</th><td>"      + l_sp.getOutString( i_email_title)      + "</td></tr>");
                l_out.println( "<tr><th>Subject:</th><td>"    + l_sp.getOutString( i_subject_line)     + "</td></tr>");
                l_out.println( "<tr><th colspan=\"2\">Body</th></tr>");
                l_out.println( "<tr><td colspan=\"2\"><pre>" + l_bdy.str() + "</pre></td></tr>");
                l_out.println( "</table>");
                l_out.println( "</span>");
            }

            wds_mail l_wds_mail = new wds_mail ();
            l_wds_mail.sendAttachements
            ( l_page.properties().smtp_host()
            , l_page.properties().smtp_port()
            , l_page.properties().error_email_from()
            , l_sp.getOutString( i_email_title)
            , l_sp.getOutString( i_send_to_address)
            , l_sp.getOutString( i_subject_line)
            , l_bdy.str()
            , l_attachments);

		    wds_hash l_values = new wds_hash ();
		    l_values.add( "IM_PUSH_REQUEST_ID", l_page.getParameterString( "IM_PUSH_REQUEST_ID"));
			String l_next_page = "action_custom_push_order_ship_page.jsp?I=" + l_values.encrypt();
            wds_html_page.forwardURL( session, request, response, out, l_next_page);
        }
        else
            l_out.println( "<h4>ERRROR CALLING frmPushOrderPage.get_email_info: " 
                         + l_sp.getOutString( i_return_value) 
                         + "</h4>");
    }
    else
    {
        if( l_page.isDebug()) l_out.println( "<h4>Upload Extension Wrong</h4>");
        l_out.println( "<div class=\"known-exception-text\">");
        l_out.println( "<p>Only the following types of "
                     + ( l_legal_extensions.indexOf( "|") != -1
                       ? "extensions are a "
                       : "extension is an "
                       )
                     + "accepted:</p>");
        if( l_legal_extensions.indexOf( "|") != -1)
        {
            Vector l_messages = wds_utils.split( l_legal_extensions, "|");
            l_out.println( "<ul>");
            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
            l_out.println( "</ul>");
            
        }
        else
            l_out.println( l_legal_extensions);
        l_out.println( "</div>");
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
    if( l_cust_page != null)
        l_cust_page.close();
}
%>
