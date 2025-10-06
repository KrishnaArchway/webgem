<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moremainChecks( p_form)
{
    p_form = document.main;
    
    dalert( 'action_custom_asn_efulfillment_page:moreMainChecks');
    
    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';

    var i         = 0;
    var l_c1      = 'V_FILE_NAME_';
    var l_c2      = 'V_PRINT_ORDER_';
    var l_c3      = 'V_REMOVE_';
    var l_c4      = 'V_ID_';
    var l_err     = '';
    var l_iErrNum = 1;
    var l_iFound  = 0;
    dalert( 'action_custom_asn_efulfillment_page:moreMainChecks: cp2');
    dalert( 'action_custom_asn_efulfillment_page:moreMainChecks: cp3: ' + p_form.length);
    for( i = 0; i < p_form.length; ++i)
    {
        //dalert( 'moreMainChecks iter: ' + i);
        var l_elem = p_form.elements[ i];
        //dalert( 'moreMainChecks l_elem.name: ' + l_elem.name);
        if(    (l_elem.name.length > l_c2.length)
            && (l_elem.name.substring( 0, l_c2.length) == l_c2)
          )
        {
            var l_strNum = l_elem.name.substring( l_c2.length, l_elem.name.length);
            //dalert( 'moreMainChecks check 1: ' + l_strNum);
            var l_this_c1 = l_c1 + l_strNum;
            var l_this_c2 = l_c2 + l_strNum;
            var l_this_c3 = l_c3 + l_strNum;
            var l_this_c4 = l_c4 + l_strNum;
            
            dalert( 'values: |' + p_form[ l_this_c1].value
                          + '|' + p_form[ l_this_c2].value
                          + '|' + p_form[ l_this_c3].value
                          + '|' + p_form[ l_this_c4].value
                          + '|');
            
            if( p_form[ l_this_c4].value == '')
            {
                dalert( 'moreMainChecks: NEW VALUE');
                //=============================================================
                // This is a new value.  No ID
                //=============================================================
                if(    (    (p_form[ l_this_c1].value == '')
                         || (p_form[ l_this_c2].value == '')
                       )
                    && (    (p_form[ l_this_c1].value != '')
                         || (p_form[ l_this_c2].value != '')
                       )
                  )
                {
                    if( l_iErrNum != 1)
                        l_err += '\r\n';
                    l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', Either '
                           + 'both the "File Name" and "Print Order" will have values, or neither.'
                           ;
                    dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
                }
                else if(    (p_form[ l_this_c1].value != '')
                         && (p_form[ l_this_c2].value != '')
                       )
                {
                    dalert( 'SETTING FOUND');
                    l_iFound = 1;
                }
            }
            else
            {
                dalert( 'moreMainChecks: EXISITNG VALUE');
                l_iFound = 1;
                if(    (p_form[ l_this_c3].value != 'Y')
                    && (p_form[ l_this_c2].value == ''))
                {
                    if( l_iErrNum != 1)
                        l_err += '\r\n';
                    l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', the '
                           + 'Print Order must have a value if is not being removed.'
                           ;
                    dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
                }
            }
        }
            
    }
    
    dalert( 'moreMainChecks: l_iFound: ' + l_iFound);
    //if(    (l_iFound == 0)
    //    && (l_err.length == 0))
    //    l_err = 'At least one value in the grid needs to be checked.';

    return l_err;
}
</script>
<%
//=============================================================================
// For this next phase of development, this page will need two query parameters
// for testing it:
//
// 1) SKU - This is the STOCK_NUMBER value that we are loading into the page.
//
// 2) MODE - This is in opation parameter that is defaulted below if not set
//           in the query parameter.  It values are in the set ( 'new',
//           'edit'}.
//
// All query parmaters and values are case sensitive.
//=============================================================================
String l_client         = "1";
int    l_num_comp_skus  = 20;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp2  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page  l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku  = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - E-Fulfillment Page</div>");
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP2</h3>");
    wds_form l_form = new wds_form ( l_out, "main", "action_custom_asn_efulfillment_page_p.jsp");
    l_form.ShowChanges( l_show_changes.equals( "Y"));
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    l_form.add( new wds_text( l_form, true, "Item Number", "stock_number", l_sku, false, 20));
    
    //=========================================================================
    // Load the form with values.
    //=========================================================================
    
    l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
    
    l_form.form_header();
    l_form.render_table();
  //l_form.form_footer();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    
    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    
    //=====================================================================        
    // Create a matrix form.
    //
    // They key to this is that each column must append a number to it's
    // name for each element.  That number must start by 0, increment by 1
    // and be the same for all form elements.  When this is done, the
    // frame work will allow easy loading of matrix column vectors to be
    // passed into stored procedures in vector form.
    //
    // Please note that the VCHAR_ARRAY named type is the vector that will
    // be passed into the stored procedure.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h4>CP6</h4>");    
    
    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================
    
    Vector l_columns = new Vector ();
    l_columns.add( "V_FILE_NAME_");   // 0
    l_columns.add( "V_PRINT_ORDER_"); // 1
    l_columns.add( "V_REMOVE_");      // 2
    l_columns.add( "V_ID_");          // 3   
    l_columns.add( "V_PENDING_");     // 4 
    l_columns.add( "V_IMAGE_ID_");	  // 5
    
    //=====================================================================
    // Create the matrix
    //=====================================================================
    //wds_query l_combined_qry = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNEFulfillPage.load_matrix_rows", l_sku, l_mode);
    //if( l_page.isDebug()) l_combined_qry.dump( l_out, "l_combined_qry");
    //wds_query l_new_matrix = new wds_query( 2, 0, l_combined_qry);
    //if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    //wds_query l_old_matrix = new wds_query( 2, 1, l_combined_qry);
    //if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
                              , "frmASNEFulfillPage.load_matrix_rows"
                              , 6);
                     l_sp2.setString( l_sku);        
                     l_sp2.setString( l_mode);        
    int l_iNewCur  = l_sp2.setOutCursor();
    int l_iOldCur  = l_sp2.setOutCursor();
    int l_iIdxCode = l_sp2.setOutInt();
    int l_iIdxErrm = l_sp2.setOutString();

    if( l_page.isDebug()) l_sp2.dump( l_out);
    l_sp2.execute();
        
    if( l_sp2.getOutInt( l_iIdxCode) != 0)
        throw new wds_matrix_exception( "** SQL ERROR: (" + l_sp2.getOutInt( l_iIdxCode) + "): " + l_sp2.getOutString( l_iIdxErrm));

    wds_query l_new_matrix = l_sp2.getQuery( 0, 0, l_iNewCur);
    if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    wds_query l_old_matrix = l_sp2.getQuery( 0, 0, l_iOldCur);
    if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    if( l_columns.size() != l_new_matrix.num_cols())
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_efulfillment_page.jsp: Matrix returns more columns then columns defined");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
    
    //=====================================================================
    // Iterate matrix query results in 
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP6:" + l_new_matrix.num_rows() + "</h4>");
    Vector l_controls = new Vector ();
    Vector l_seq      = new Vector ();
    Vector l_remove   = new Vector ();
    Vector l_id       = new Vector ();
    Vector l_yes_no   = new Vector ();    
    l_yes_no.add( (Object)new wds_ro_pair( "Y", "Yes"));
    l_yes_no.add( (Object)new wds_ro_pair( "N", "No"));
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP7: " + l_idx + "</h4>");    
    
        wds_element l_e = new wds_file( l_form, false, "File Name", ((String)l_columns.get( 0)) + l_idx
                                      , l_new_matrix.col( l_idx, 0).getString(), false, 20);
        l_controls.add( (Object)l_e);
        l_form.add( l_e);            

                
        l_e = new wds_int( l_form, false, "Print Order", ((String)l_columns.get( 1)) + l_idx
                         , l_new_matrix.col( l_idx, 1).getString(), false, 4);
        l_seq.add( (Object)l_e);
        l_form.add( l_e);
        //if( !l_new_matrix.col( l_idx, 1).getString().equals( l_old_matrix.col( l_idx, 1).getNullableString()))
        //    l_e.setChangeMsg( l_e.decodeValue( l_old_matrix.col( l_idx, 1).getString()));
        
        l_e = new wds_sel_query( l_form, false, "Remove", ((String)l_columns.get( 2)) + l_idx
                               , l_new_matrix.col( l_idx, 2).getString(), false, l_yes_no);
        //l_e = new wds_checkbox( l_form, false, "Remove", ((String)l_columns.get( 2)) + l_idx
        //                      , l_new_matrix.col( l_idx, 2).getString(), false);
        l_remove.add( (Object)l_e);
        l_form.add( l_e);
    
        l_form.add( l_e = new wds_hidden( l_form, ((String)l_columns.get( 3)) + l_idx
                                        , l_new_matrix.col( l_idx, 3).getString()));
        l_id.add( (Object)l_e);
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    
    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        
    
    if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");    
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");
    
    l_out.println( "<span class=\"form-matrix\">");
    l_out.println( "<table cellspacing=\"0\">");
    l_out.println( "<tr>");
    l_out.println( "<th>File Name</th>");
    l_out.println( "<th>&nbsp;</th>");
    l_out.println( "<th>Print Order</th>");
    l_out.println( "<th>Remove</th>");
    l_out.println( "</tr>");
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        l_out.println( "<tr>");
        l_out.println( "<td>");
            if( l_new_matrix.col( l_idx, 0).isNull()){           	
                ((wds_element)l_controls.get( l_idx)).render();                
                l_out.println(
                			  "</td><td>&nbsp;"
                			 );               
            }    
            else
            {
            
                //String l_image_file_name = ( l_page.getParameterString( "MODE").equals( "edit")
                //                           ? l_db.properties().nomn_upload_url()
                //                           : l_db.properties().asn_upload_url()
                //                           )
                //                         + File.separator
                //                         + l_new_matrix.col( l_idx, 3).getString() 
                //                         + "." 
                //                         + wds_utils.rightMost(l_new_matrix.col( l_idx, 0).getString(), ".")
                //                         ;
                String l_image_file_name = ( l_new_matrix.col(l_idx,4).getString().equals("N")
                                           ? l_db.properties().nomn_upload_url()
                                           : l_db.properties().asn_upload_url()
                                           )
                                         + File.separator
                                         + ( l_new_matrix.col(l_idx,4).getString().equals("N")
                                           ? l_new_matrix.col( l_idx, 5).getString() 
                                           : l_new_matrix.col( l_idx, 3).getString() 
                                           )                                         
                                         + "." 
                                         + wds_utils.rightMost(l_new_matrix.col( l_idx, 0).getString(), ".")
                                         ;                
                String l_status 		= ( l_new_matrix.col(l_idx,4).getString().equals("Y")
                                           ? "Pending approval"
                                           : ""
                                           );
                                         
                l_out.println(//"<a href=\"" + l_image_file_name + "\">"
                             //+ l_new_matrix.col( l_idx, 0).getString()
                             //+ "</a>"
                               l_new_matrix.col( l_idx, 0).getString()
 							 + "<input type=\"hidden\" name=\"D_" + ((wds_element)l_controls.get( l_idx)).name() + "\" value=\""+ l_image_file_name +"\"/>"
 							 + "&nbsp;<span class=\"old-changed-values-text\">"+l_status+"</span>"
                             //+ "<input  class = \"form-button\" type=\"button\" name=\"review\" value=\""+l_new_matrix.col( l_idx, 0).getString()+"\" onclick=\"window.open(document.main.D_"+ ((wds_element)l_controls.get( l_idx)).name() +".value);\">"                             
                             + "</td><td><input  class = \"form-button\" type=\"button\" name=\"view\" value=\"View\" onclick=\"window.open(document.main.D_"+ ((wds_element)l_controls.get( l_idx)).name() +".value);\">"                             
                             + "<input type=\"hidden\" name=\"" + ((wds_element)l_controls.get( l_idx)).name() + "\" value=\"0\"/>"                             
                             );
            }
        l_out.println( "</td>");
    
        l_out.println( "<td>");
            ((wds_element)l_seq.get( l_idx)).render();
            //((wds_element)l_seq.get( l_idx)).renderChangeMsg();
        l_out.println( "</td>");
    
        //l_out.println( "<td>");
        //    if( l_new_matrix.col( l_idx, 0).isNull())
        //        l_out.println( "&nbsp;");
        //    else
        //        l_out.println( "<input type=\"button\" name=\"btn_" + l_idx + "\" value=\"Remove\" onClick=\"document.pstmain.REMOVE_ITEM.value=" + l_idx + "; processmain( document.main); \"/>");
        //l_out.println( "</td>");
    
        l_out.println( "<td>");
            if( l_new_matrix.col( l_idx, 0).isNotNull())
                ((wds_element)l_remove.get( l_idx)).render();
            else
                l_out.println( "&nbsp;"
                             + "<input type=\"hidden\" name=\"" + ((wds_element)l_remove.get( l_idx)).name() + "\" value=\"0\"/>"
                             );
        l_out.println( "</td>");
    
        l_out.println( "<input type=\"hidden\" "
                            + "name=\"" + ((wds_element)l_id.get( l_idx)).name() + "\" "
                            + "value=\"" + ((wds_element)l_id.get( l_idx)).val() + "\" "
                            + "/>");
    
        l_out.println( "</tr>");
    }
    l_out.println( "</table>");
    l_out.println( "</span>");
    
    l_out.println( "</div>");
    l_out.println( "</td></tr></table>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
    
    //=====================================================================
    // A little trick here to HIDE the main form which has no form elements
    //=====================================================================
    //l_out.println( "<style type=\"text/css\">.form-table{visibility: hidden}</style>");
    
    // Now, make the main submit button.
    if( l_page.isDebug()) l_out.println( "<h4>CP9</h4>");    
    l_form.addButton( "save_exit", "Save / Exit", ""
                                                , ""
                                                , "if( confirm( 'Do you want to save?\\r\\n\\r\\n- Clicking OK will save and exit\\r\\n- Clicking Cancel will exit without saving')) "
                                                + "{ if( setButtonPresses( '" + l_form.form_name() + "'"
                                                                      + ", '" + wds_form.f_button_field + "'"
                                                                      + ", 'save_exit')) "
                                                      + "process" + l_form.form_name() + "(this); "
                                                + "} "
                                                + "else "
                                                + "{ "
                                                + " location.href = 'action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + " return false; "
                                                + "} "
                                                );
    l_form.addButton( "save",       "Next Page >",       "", "");
    if( !l_mode.equals( "edit"))
    l_form.addButton( "send",       "Send",              "", "");
    l_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                , ""
                                                , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + "return false; "
                                                );
    
    l_out.println( "<input type=\"hidden\" name=\"" + wds_form.f_button_field + "\" value=\"submit\">");
    l_out.println( "<input type=\"hidden\" name=\"STOCK_NUMBER\" value=\"" + l_sku + "\">");
    l_out.println( "<input type=\"hidden\" name=\"MODE\" value=\"" + l_mode + "\">");
    
    l_form.m_table_class = "form-table-hide";
    
    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");    
    
    l_form.form_footer();
    l_form.client_js();
    l_form.post_form();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");
    
    if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");    
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());
        
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_matrix_exception e)
{
    //=========================================================================
    // This will trap any of the matrix and vector functions used in loading
    // the form.
    //=========================================================================
    String l_errMsg = e.getMessage();
    l_out.println( "<div class=\"known-exception-text\">");
    if( l_errMsg.indexOf( "|") != -1)
    {
        Vector l_messages = wds_utils.split( l_errMsg, "|");
        l_out.println( "<ul>");
        for( int i = 0; i < l_messages.size(); ++i)
            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
        l_out.println( "</ul>");
        
    }
    else
        l_out.println( l_errMsg);
    l_out.println( "</div>");

    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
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
