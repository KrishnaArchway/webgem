<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moremainChecks( p_form, p_force)
{
    if( p_force != null)
        return '';
        
    p_form = document.main;
    
    dalert( 'action_custom_asn_pod_page:moreMainChecks');
    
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
    dalert( 'action_custom_asn_pod_page:moreMainChecks: cp2');
    dalert( 'action_custom_asn_pod_page:moreMainChecks: cp3: ' + p_form.length);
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

    if( l_err.length == 0)
        document.main.STOCK_NUMBER.value = document.pstmain.STOCK_NUMBER.value;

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
wds_oracle_sp   l_sp   = null;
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

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku  = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");    
    String l_is_acs      = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') from dual");
    String l_inv_analyst = l_page.session().getValue( "IS_INV_ANALYST");
    
    if( l_page.isDebug()) l_out.println( "is acs? "+l_is_acs+" Is Inv Analyst? "+l_inv_analyst);
    boolean l_bACS        = l_is_acs.equalsIgnoreCase( "Y") || l_inv_analyst.equalsIgnoreCase( "Y");
    
    //wds_form l_form = new wds_form (l_out, "f1", "action_custom_asn_estore_page_p.jsp");
    
    wds_form l_form = new wds_form ( l_out, "main", "action_custom_asn_pod_page_p.jsp");
    l_form.ShowChanges( l_show_changes.equals( "Y"));

    Vector l_dd_pod_sku_lov            = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPODPage.pod_sku_lov",            l_mode);
    Vector l_dd_simplex_lov            = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPODPage.simplex_lov",            l_mode);
    Vector l_dd_black_white_lov        = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPODPage.black_white_lov",        l_mode);
    Vector l_dd_collate_lov            = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPODPage.collate_lov",            l_mode);
    Vector l_dd_drilled_lov            = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPODPage.drilled_lov",            l_mode);
    Vector l_dd_shrink_wrap_lov        = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPODPage.shrink_wrap_lov",        l_mode);
    Vector l_landscape_portrait   = new Vector ();
    l_landscape_portrait.add( (Object)new wds_ro_pair( "Y", "Landscape"));
    l_landscape_portrait.add( (Object)new wds_ro_pair( "N", "Portrait"));
    
    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">ASN / Item Maintenance Screen - Print On Demand Page</div>");
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");

    l_form.add( new wds_text(      l_form, true,   "Item Number",                                         "stock_number",         l_sku, true,  20));
    l_form.add( new wds_sel_query( l_form, false,  "(*) Print as ordered / Print now to store in Inventory",  "pod_sku",              "",    false,  l_dd_pod_sku_lov));
    l_form.add( new wds_frm_txt(   l_form, "For 'Print As Ordered' items, images will be stored at Archway and printed as orders are placed. For 'Print and Store in Inventory' items, the images will be used to print a set quantity and store in inventory. Archway will not reprint additional inventory unless directed by the owner."));
    l_form.add( new wds_int(       l_form, false,  "Quantity to Print in Inventory","print_quantity","",    false,  12));
    l_form.add( new wds_int(       l_form, false,  "Page Count","page_count","",    false,  12));
    l_form.add( new wds_int(       l_form, false,  "Sheet Count","sheet_count","",    false,  12));
    l_form.add( new wds_text(      l_form, false,  "Finished Paper Size","paper_size","",    false,  20));
    l_form.add( new wds_sel_query( l_form, false,  "Simplex / Duplex","simplex","",    false,  l_dd_simplex_lov));
    l_form.add( new wds_sel_query( l_form, false,  "Black And White / PMS Color","black_white","",    false,  l_dd_black_white_lov));
    l_form.add( new wds_sel_query( l_form, false,  "Landscape / Portrait","landscape_portrait","",    false,  l_landscape_portrait));   
    l_form.add( new wds_text(       l_form, false,  "Paper Type","paper_type","",    false,  30));
    l_form.add( new wds_sel_query( l_form, false,  "Collate","collate","",    false,  l_dd_collate_lov));
    l_form.add( new wds_sel_query( l_form, false,  "3-hole Drill","drilled","",    false,  l_dd_drilled_lov));
    l_form.add( new wds_sel_query( l_form, false,  "Shrink Wrap","shrink_wrap","",    false,  l_dd_shrink_wrap_lov));
    if(l_bACS)
    {
    	l_form.add( new wds_text(       l_form, false,  "Template Name", "template_name", "",    false,  40));
	}
//Added by Shrinivas Jagtap for Mandatory POD job# 79199            	
    	l_form.add( new wds_text(l_form, false,  "POD Email Notice","pod_email_notice","", false,  40));
//Ends
	if(l_bACS)
    {
	    l_form.add( new wds_int(       l_form, false,  "Days Held from Production",                                          "days_held",           "",    false,  5));
    }
    l_form.add( new wds_textarea(  l_form, false,  "Additional Instructions", "pod_instructions",     "",    false, 200, l_db.properties().textarea_rows(), l_db.properties().textarea_cols(), "Soft"));

    //l_form.render_all();
    
    //=========================================================================
    // Load the form with values.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
                             , "frmASNPODPage.load_form"
                             , 6);
                     l_sp.setString( l_sku);
                     l_sp.setString( l_mode);
    int l_iNewData = l_sp.setOutCursor();
    int l_iOldData = l_sp.setOutCursor();
    int l_iSQLCode = l_sp.setOutInt();
    int l_iSQLMsg  = l_sp.setOutString();
    
    if( l_page.isDebug()) l_sp.dump( l_out);
    l_sp.execute();
    
    int l_SQLCode    = l_sp.getOutInt( l_iSQLCode);
    String l_SQLMsg  = l_sp.getOutString( l_iSQLMsg);
    
    if( l_SQLCode != 0)
    {
        l_sp.closeStmt();
        throw new wds_form_exception( "** UNEXPECTED: frmASNEstorePage.load_form fails with " + l_SQLCode + ": " + l_SQLMsg);
    }
    
    wds_query l_new_vector = l_sp.getQuery( 0, 0, l_iNewData);
    wds_query l_old_vector = l_sp.getQuery( 0, 0, l_iOldData);
    //=========================================================================
    
    if( l_page.isDebug()) l_new_vector.dump( l_out, "l_new_vector");
    if( l_page.isDebug()) l_old_vector.dump( l_out, "l_old_vector");
    if( l_new_vector.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmASNPODPage.load_form returns more then one row.");
    if( !l_mode.equals( "new"))
        l_form.load_new_old_vector( l_out, l_new_vector, l_old_vector); // values( l_new_vector);

    l_form.ShowChanges( l_show_changes.equals( "Y"));
    l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
    l_form.form_header();
    l_form.render_table();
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

    //=====================================================================
    // Create the matrix
    //=====================================================================
    //wds_query l_combined_qry = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNPODPage.load_matrix_rows", l_sku, l_mode);
    //if( l_page.isDebug()) l_combined_qry.dump( l_out, "l_combined_qry");
    //wds_query l_new_matrix = new wds_query( 2, 0, l_combined_qry);
    //if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    //wds_query l_old_matrix = new wds_query( 2, 1, l_combined_qry);
    //if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
                              , "frmASNPODPage.load_matrix_rows"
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
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_pod_page.jsp: Matrix returns more columns then columns defined");
    
    //=========================================================================
    // Compare every column in the matrix except for column 5 (start numbering
    // cols from zero)
    //=========================================================================
    if(    (l_show_changes.equals( "Y"))
        && (!l_new_matrix.compare( l_old_matrix, wds_utils.YNVector( "3", l_new_matrix.num_cols()))))
            l_out.println( "<div class=\"old-changed-values-text\">Values Changed!</div>");
    //=========================================================================
    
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

        wds_element l_e = new wds_file( l_form, false, "Component Item", ((String)l_columns.get( 0)) + l_idx
                                      , l_new_matrix.col( l_idx, 0).getString(), false, 20);
        l_controls.add( (Object)l_e);
        l_form.add( l_e);
        
        l_e = new wds_int( l_form, false, "Print Order", ((String)l_columns.get( 1)) + l_idx
                         , l_new_matrix.col( l_idx, 1).getString(), false, 4);
        l_seq.add( (Object)l_e);
        l_form.add( l_e);
        //l_out.println( "<h4>Old: "
        //             + l_old_matrix.col( l_idx, 1).getString()
        //             + " New: "
        //             + l_new_matrix.col( l_idx, 1).getNullableString()
        //             + "</h4>"
        //             );
        //if( !l_new_matrix.col( l_idx, 1).getString().equals( l_old_matrix.col( l_idx, 1).getNullableString()))
        //{
        //    //l_out.println( "<h1>Value are Equal</h1>");
        //    l_e.setChangeMsg( l_e.decodeValue( l_old_matrix.col( l_idx, 1).getString()));
        //}
        l_e = new wds_sel_query( l_form, false, "Remove", ((String)l_columns.get( 2)) + l_idx
                               , l_new_matrix.col( l_idx, 2).getString(), true, l_yes_no);
        //l_e = new wds_checkbox( l_form, false, "Remove", ((String)l_columns.get( 2)) + l_idx
        //                      , l_new_matrix.col( l_idx, 2).getString(), false);
        l_remove.add( (Object)l_e);
        l_form.add( l_e);

        l_form.add( l_e = new wds_hidden( l_form, ((String)l_columns.get( 3)) + l_idx
                                        , l_new_matrix.col( l_idx, 3).getString()));
        l_id.add( (Object)l_e);
    }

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
    l_out.println( "<th>Print Order</th>");
    l_out.println( "<th>Remove</th>");
    l_out.println( "</tr>");
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        l_out.println( "<tr>");
        l_out.println( "<td>");
            if( l_new_matrix.col( l_idx, 0).isNull())
                ((wds_element)l_controls.get( l_idx)).render();
            else
            {
                String l_image_file_name = ( l_page.getParameterString( "MODE").equals( "edit")
                                           ? l_db.properties().nomn_upload_url()
                                           : l_db.properties().asn_upload_url()
                                           )
                                         + File.separator
                                         + l_new_matrix.col( l_idx, 3).getString() 
                                         + "." 
                                         + wds_utils.rightMost(l_new_matrix.col( l_idx, 0).getString(), ".")
                                         ;
                l_out.println( "<a href=\"" + l_image_file_name + "\">"
                             + l_new_matrix.col( l_idx, 0).getString()
                             + "</a>"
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

    //=====================================================================
    // From Buttons
    //=====================================================================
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
    l_form.addButton( "save",       "Next Page >",      "", "");
    if( !l_mode.equals( "edit"))
    l_form.addButton( "send",       "Send",             "", "");
    l_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                , ""
                                                , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + "return false; "
                                                );

    l_out.println( "<input type=\"hidden\" name=\"" + wds_form.f_button_field + "\" value=\"submit\">");
    l_out.println( "<input type=\"hidden\" name=\"MODE\" value=\"" + l_mode + "\">");
    l_out.println( "<input type=\"hidden\" name=\"STOCK_NUMBER\" value=\"\">");

    l_form.m_table_class = "form-table-hide";

    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");    
    l_form.form_footer();
    l_form.client_js();
    l_form.post_form();

    l_out.println( "<div class=\"extra-form-instructions\">(*) Marks Required Fields needed for Sending this ASN item.</div>");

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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
