<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_screen      l_scrn = null;
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;
wds_oracle_sp   l_sp2  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db   = new mde_custom_page (l_page, l_out);

    //=========================================================================
    // This is the main form.  It will have copies of all of the form elements
    // in all of the other forms.  Used for a final submission.
    //=========================================================================
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_dis_list_maint_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();
    
%>

<script >
<!--
//=============================================================================
// function copyHiddenElements( p_src, p_dest)
//
// This function is specific to the action_custom_dis_list_maint.jsp JSP file.
//=============================================================================
function copyHiddenElements( p_src, p_dst)
{
	dalert( "copyHiddenElements: ENTER");
	dalert( "copyHiddenElements: num_source_elements: " + p_src.length);
	dalert( "copyHiddenElements: num_dest_elements: " + p_dst.length);
    var i = 0;
	for( i = 0; i < p_src.length; ++i)
    {
	    var l_src_type = p_src.elements[ i].type;
	    dalert( "copyHiddenElements: elem[" + i + "].type: " + p_src.elements[ i].type);
        if( l_src_type == "hidden")
        {
	        dalert( "copyHiddenElements: elem[" + i + "].type is hidden");
            var l_name = p_src.elements[ i].name;
	        dalert( "copyHiddenElements: elem[" + i + "].name: " + l_name);
            var l_value = p_src.elements[ i].value;
	        dalert( "copyHiddenElements: elem[" + i + "].value: " + l_value);
	        //dalert( "copyHiddenElements: p_dst: " + p_dst);
	        //dalert( "copyHiddenElements: p_dst[ l_name]: " + p_dst[ l_name]);
	        //dalert( "copyHiddenElements: p_dst[ l_name].value: " + p_dst[ l_name].value);
            p_dst[ l_name].value = l_value;
        }
    }
	dalert( "copyHiddenElements: END");
}
function validateProfile( p_sku, p_qtyFlag, p_profile, p_profileSKU)
{
    if( p_sku.value.length > 0)
    {
        if(    (p_qtyFlag.value == 'Y')
            && (p_profile.value != '<%= wds_form.f_null_option %>')
            && (p_profileSKU.value != '<%= wds_form.f_null_option %>'))
        {
            document.pst<%= l_main_form.form_name() %>.action = 'action_custom_dis_list_maint.jsp?<%= l_recall_key %>=Y';
            processmain( document.pst<%= l_main_form.form_name() %>, false);
        }
    }
}

function validateData( p_sku, p_qtyFlag, p_profile, p_profileSKU, p_fixedQty)
{
    if (p_sku.value != '')
    {
        if(    (p_qtyFlag.value == 'N')
            && (p_profile.value != '<%= wds_form.f_null_option %>')
            && (p_profileSKU.value != '<%= wds_form.f_null_option %>')
            && (p_fixedQty.value == ''))           // <-----------------------+
        {                                                                  // |
            alert('Please enter quantity to override profile to fixed quantity or change ship profile quantity to Yes');
            p_qtyFlag.focus();                                             // |
        }                                                                  // |
                                                                           // +--- Difference
        if(    (p_qtyFlag.value == 'N')            // <---------------------------------+
            && (p_profile.value != '<%= wds_form.f_null_option %>')        // |      // |
            && (p_profileSKU.value != '<%= wds_form.f_null_option %>')     // |      // |
            && (p_fixedQty.value != ''))           // <-----------------------+---------+--- Difference
        {                                                                            // |
            document.pst<%= l_main_form.form_name() %>.action = 'action_custom_dis_list_maint.jsp?<%= l_recall_key %>=Y';
            processmain( document.pst<%= l_main_form.form_name() %>, false);         // |
        }                                                                            // |
                                                                                     // |
        if(    (p_qtyFlag.value == 'Y')            // <---------------------------------+
            && (p_profile.value != '<%= wds_form.f_null_option %>')                      
            && (p_profileSKU.value != '<%= wds_form.f_null_option %>')                   
            && (p_fixedQty.value == ''))           // <---------------------------------+
        {                                                                            // |
            document.pst<%= l_main_form.form_name() %>.action = 'action_custom_dis_list_maint.jsp?<%= l_recall_key %>=Y';
            processmain( document.pst<%= l_main_form.form_name() %>, false);         // |
        }                                                                            // |
                                                                                     // |
        if(    (p_qtyFlag.value == 'Y')                                              // |
            && (p_profile.value != '<%= wds_form.f_null_option %>')                  // |
            && (p_profileSKU.value != '<%= wds_form.f_null_option %>')               // |
            && (p_fixedQty.value != ''))           // <---------------------------------+
        {
            alert('You do not need to enter quantity');
            p_fixedQty.value = '';
            p_profileSKU.focus();
        }
    }
}
function validateData2( p_qtyFlag, p_fixedQty)
{
    if( p_qtyFlag.value != 'Y')
        p_fixedQty.value = '';
}
-->
</script>

<%
    //=========================================================================
    //=========================================================================
    // Create the initial form
    //=========================================================================
    //=========================================================================
    wds_form l_form = l_multi_form.push_form( "f1");
    boolean l_bRO = false;
    String l_idx_string = "";

    wds_element l_e = null;        

          l_multi_form.add( new wds_text(      l_form, l_bRO, "Contact Name", "contact_name", "", true, 50));
    l_e = l_multi_form.add( new wds_phone_num( l_form, l_bRO, "Phone Number", "phone_num",    "", false));
    l_e.setAppend();
    
    Vector l_cat_descr = l_db.db().selectVector( "select c.category_id "
                                               + ", c.description "
                                               + "from category_descriptions cd "
                                               + ", category c "
                                               + "where cd.client = '20' "
                                               + "and cd.description = 'ESTORE SECTION' "
                                               + "and cd.valid_flag = 'Y' "
                                               + "and c.valid_flag ='Y' "
                                               + "and cd.category_description_id = c.category_description_id "
                                               + "and c.parent_category_id is null "
                                               + "order by description ");
    if( l_page.isDebug()) l_out.println( "<h4>Category Decription SQL</h4><p>: " + l_db.db().sql() + "</p>");
          l_multi_form.add( new wds_sel_query( l_form, l_bRO, "Sction",            "category_id",  "",  false, l_cat_descr));
          l_multi_form.add( new wds_text(      l_form, l_bRO, "Program Name",      "program_name", "",  true, 50));
    l_e = l_multi_form.add( new wds_date(      l_form, l_bRO, "Distribution Date", "dist_date",    "",  true));
    l_e.setAppend();
    
    Vector l_addr_type = new Vector ();
    l_addr_type.add( new wds_ro_pair ("P",   "Primary"));
    l_addr_type.add( new wds_ro_pair ("SS",  "Sales Sample"));

          l_multi_form.add( new wds_radio(     l_form, l_bRO, "Address",           "address_type", "P", false, l_addr_type, false));

    if( request.getParameter( l_recall_key) != null)
        l_multi_form.load_request( request);
    l_multi_form.render_all();

    //=========================================================================
    // Singular Vectors
    //=========================================================================
    Vector l_disp_of_mat = new Vector();
    l_disp_of_mat.add( new wds_ro_pair( "Place Into Inventory",         "Place Into Inventory"));
    l_disp_of_mat.add( new wds_ro_pair( "Destroy Balance of Materials", "Destroy Balance of Materials"));
    l_disp_of_mat.add( new wds_ro_pair( "Return Balance of Materials",  "Return Balance of Materials"));

    Vector l_bp_types = l_db.db().selectVector( "select c.category_id "
                                              + ", c.description "
                                              + "from category_descriptions cd "
                                              + ", category c "
                                              + "where cd.client = '20' "
                                              + "and cd.description = 'BUSINESS PARTNER TYPES' "
                                              + "and cd.valid_flag = 'Y' "
                                              + "and c.category_description_id = cd.category_description_id "
                                              + "and c.valid_flag = 'Y' "
                                              + "order by description");
    if( l_page.isDebug()) l_out.println( "<h4>BP Types</h4><p>: " + l_db.db().sql() + "</p>");

    //=========================================================================
    //=========================================================================
    // Create the checklist of business partner types.
    //=========================================================================
    //=========================================================================
    wds_form l_bp_typ_frm = l_multi_form.push_form( "f2");

    //if( l_page.isDebug()) l_out.println( "*0:" + l_bp_types.size() + "<br/>");
    int l_iTotal = 0;
    for( int i = 0; i < l_bp_types.size(); ++i)
    {
        //if( l_page.isDebug()) l_out.println( "*1:" + i + "<br/>");
        wds_ro_pair l_pair = (wds_ro_pair)l_bp_types.get( i);
        //if( l_page.isDebug()) l_out.println( "*1:first:" + l_pair.first() + "<br/>");
        //if( l_page.isDebug()) l_out.println( "*1:secont:" + l_pair.second() + "<br/>");
        String l_cb_name = "BP_TYPE_" + l_pair.first();
        String l_cb_val = "";
        String l_help_text = "";
        if(    (request.getParameter( l_recall_key) != null)
            && (request.getParameter( l_cb_name) != null)
            && (request.getParameter( l_cb_name).equals( "Y"))
          )
        {
            l_cb_val = request.getParameter( l_cb_name);
            //if( l_page.isDebug()) l_out.println( "*2:" + l_cb_val + "<br/>");
            
            l_sp = new wds_oracle_sp( l_db.get_base_connection(), "MF_WEB_GEM.GetCatBPCount", 1, true);
            l_sp.setOutInt();
            l_sp.setString( l_pair.first());
            l_idx_string += (l_idx_string.length() == 0 ? "" : ",") + l_pair.first();
            l_sp.execute();
            int l_iValue = l_sp.getOutInt( 1);
            //if( l_page.isDebug()) l_out.println( "<b>l_iValue: " + l_iValue + "</b><br/>");
            l_help_text = "(" + l_iValue + ")";
            l_iTotal += l_iValue;
        }    
        l_e = l_multi_form.add( new wds_checkbox( l_bp_typ_frm, l_bRO, l_pair.second(), l_cb_name, l_cb_val, false));
        l_e.setMoreAttrib( " onclick=\"document.pst" + l_main_form.form_name() + ".action = 'action_custom_dis_list_maint.jsp?" + l_recall_key + "=Y'; processmain( document." + l_bp_typ_frm.form_name() + ", false);\" ");
        l_e.setHelpText( l_help_text);
    }
    //if( l_page.isDebug()) l_out.println( "*3<br/>");
    if( request.getParameter( l_recall_key) != null)
        l_multi_form.load_request( request);
    l_multi_form.render_all();
    
    l_out.println( "<h4>Total Number of Recipients: " + l_iTotal);
    
    
    //=========================================================================
    //=========================================================================
    // Create the matrix of stock item values
    //=========================================================================
    //=========================================================================
    wds_form l_matrix_form = l_multi_form.push_form( "f3");

    //=========================================================================
    // Two Drop Down Vectors
    //=========================================================================
    String l_cCat2_lh = "select c.category_id "
                      + ", c.description "
                      + "from category_descriptions cd "
                      + ", category c "
                      + "where cd.client = '20' "
                      + "and cd.description in ( "
                      ;
    String l_cCat2_rh = ") "
                      + "and cd.valid_flag = 'Y' "
                      + "and c.category_description_id = cd.category_description_id "
                      + "and c.valid_flag = 'Y' "
                      + "order by description "
                      ;
    Vector l_profile_types = l_db.db().selectVector( l_cCat2_lh
                                                   + "'PROFILE TYPE' , 'SLS SMPL PROFILE TYPE'"
                                                   + l_cCat2_rh);

    Vector l_profile_skus = l_db.db().selectVector( l_cCat2_lh
                                                   + "'PROFILE SKUS', 'SLS SMPL PROFILE SKU'"
                                                   + l_cCat2_rh);
                                                  
    //=========================================================================
    // Define the column names (minus an row index integer appended on the
    // right)
    //=========================================================================
    Vector l_columns = new Vector ();
    l_columns.add( "MTR_SN");      // 0
    l_columns.add( "MTR_SPQ");     // 1
    l_columns.add( "MTR_PT");      // 2
    l_columns.add( "MTR_SKUD");    // 3
    l_columns.add( "MTR_OPQ");     // 4
    l_columns.add( "MTR_ESQ");     // 5

    //=========================================================================
    // Create a wds_query object full of input values.
    //=========================================================================
    wds_query l_load_value = new wds_query( l_columns, 10);

    if( request.getParameter( l_recall_key) != null)
        l_db.load_wds_query( l_load_value, l_columns, request);

    if( l_page.isDebug()) l_out.println( "<h4>Loaded Matrix Values</h4>");
    if( l_page.isDebug()) l_load_value.dump( l_out);
    
    for( int i = 0; i < l_num_rows; ++i)
    {
        //==========================================
        // Stock Number
        //==========================================
        l_multi_form.add( new wds_srch_alphanum( l_matrix_form, l_bRO, "Stock Number", (String)l_columns.get( 0) + i, "",  false, 14, l_SrchSNPres, l_SrchSNAid, "", ""));

        //==========================================
        // Ship Profile Aty.
        //==========================================
        l_e = l_multi_form.add( new wds_checkbox( l_matrix_form, l_bRO, "Ship Profile Qty.", (String)l_columns.get( 1) + i, "N", false));        
        l_e.setMoreAttrib( " onchange=\"validateData2( document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 1) + i // MTR_SPQ
                                                  + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 4) + i // MTR_OPQ
                                                  + "); "
                         + "\" ");

        //==========================================
        // Stock Number
        //==========================================
        l_e = l_multi_form.add( new wds_sel_query( l_matrix_form, l_bRO, "Profile Type", (String)l_columns.get( 2) + i, "",  false, l_profile_types));
        //if( l_page.isDebug()) l_out.println( "<h2>Setting more Attrib for " + l_e.name() + ": " + l_e.text() + "</h2>");
        l_e.setMoreAttrib( " onblur=\"document.pst" + l_main_form.form_name() + ".action = 'action_custom_dis_list_maint.jsp?" + l_recall_key + "=Y'; "
                                   + "processmain( document." + l_main_form.form_name() + ", false);\" ");
        //if( l_page.isDebug()) l_out.println( "<h2>Get More Attrib: " + l_e.getMoreAttrib() + "</h2>");

        //==========================================
        // The 'Profile SKU Description' element is
        // conditionally queried.
        //==========================================
        if( l_load_value.col( i, 0).isNull()) // Stock Number
        {
            //if( l_page.isDebug()) l_out.println( "<h5>CP1</h5>");
            l_e = l_multi_form.add( new wds_sel_query(     l_matrix_form, l_bRO, "Profile SKU Description", (String)l_columns.get( 3) + i, "",  false, l_profile_skus));
        }
        else if( l_load_value.col( i, 2).isNotNull()) // Profile
        {
            //if( l_page.isDebug()) l_out.println( "<h5>CP2</h5>");
            String l_descr = l_db.db().selectValueString( "SELECT CD.description "
                                                        + "FROM category_descriptions CD"
                                                        + ", category C "
                                                        + "WHERE C.category_id = " + l_load_value.col( i, 2).getString() + " "
                                                        + "AND CD.category_description_id = C.category_description_id");
            //if( l_page.isDebug()) l_out.println( "<h2>Profile Cust Select: " + l_descr + "</h4>");
            String l_filter = "'PROFILE SKUS', NULL";
            if( l_descr.substring( 0, 8).equals( "SLS SMPL"))
                l_filter = "'PROFILE SKUS', NULL";
            
            Vector l_profile_skus2 = l_db.db().selectVector( l_cCat2_lh
                                                           + l_filter
                                                           + l_cCat2_rh);
            if( l_page.isDebug()) l_out.println( "<h2>New Vec Size: " + l_profile_skus2.size() + "</h4>");
        
            l_e = l_multi_form.add( new wds_sel_query(     l_matrix_form, l_bRO, "Profile SKU Description", (String)l_columns.get( 3) + i, "",  false, l_profile_skus2));
        }
        else
        {
            //if( l_page.isDebug()) l_out.println( "<h5>CP3</h5>");
            l_e = l_multi_form.add( new wds_sel_query( l_matrix_form, l_bRO, "Profile SKU Description", (String)l_columns.get( 3) + i, "",  false, l_profile_skus));
        }
        //if( l_page.isDebug()) l_out.println( "<h2>Setting more Attrib for " + l_e.name() + ": " + l_e.text() + "</h2>");
        l_e.setMoreAttrib( " onblur=\"validateProfile( document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 0) + i // MTR_SN
                                                  + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 1) + i // MTR_SPQ
                                                  + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 2) + i // MTR_PT
                                                  + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 3) + i // MTR_SKUD
                                                  + "); "
                         + "\" ");
        //if( l_page.isDebug()) l_out.println( "<h2>Get More Attrib: " + l_e.getMoreAttrib() + "</h2>");

        //==========================================
        // Fixed Quantity
        //==========================================
        l_e = l_multi_form.add( new wds_int( l_matrix_form, l_bRO, "Override Profile Quant.", (String)l_columns.get( 4) + i, "",  false, 12));
        l_e.setMoreAttrib( " onblur=\"validateData( document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 0) + i // MTR_SN
                                               + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 1) + i // MTR_SPQ
                                               + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 2) + i // MTR_PT
                                               + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 3) + i // MTR_SKUD
                                               + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 4) + i // MTR_OPQ
                                               + "); "
                         + "\" "
                         + " onfocus=\"validateProfile( document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 0) + i // MTR_SN
                                                   + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 1) + i // MTR_SPQ
                                                   + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 2) + i // MTR_PT
                                                   + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 3) + i // MTR_SKUD
                                                   + ", document." + l_matrix_form.form_name() + "." + (String)l_columns.get( 4) + i // MTR_OPQ
                                                   + "); "
                         + "\" ");

        //==========================================
        // Estimated Ship Quantity
        //==========================================
        String l_loaded_value = "";
        if( l_load_value.col( i, 0).isNull()) // Stock Number
        {
            if( l_page.isDebug()) l_out.println( "<h5>CP10</h5>");
            ; // Do nothing - I don't want anything displayed
        }
        else if (l_load_value.col( i, 4).isNotNull()) // Fixed Quantity
        {
            l_loaded_value = "" + (l_load_value.col( i, 4).getInt() * l_iTotal);
            if( l_page.isDebug()) l_out.println( "<h5>CP11: " + l_loaded_value + "</h5>");
        }
        else if (    (l_load_value.col( i, 2).isNotNull()) // Profile
                  && (l_load_value.col( i, 3).isNotNull())) // Profile SKU
        {
            if( l_page.isDebug()) l_out.println( "<h5>CP12</h5>");
            int l_iEstTotal = 0;
            if( l_idx_string.length() > 0)
            {
                l_sp2 = new wds_oracle_sp (l_db.get_base_connection(), "MF_WEB_GEM.MFGETPROFILEQTY", 4, true);
                l_sp2.setOutInt();
                l_sp2.setIntNull();
                l_sp2.setInt( l_load_value.col( i, 2).getInt());
                l_sp2.setInt( l_load_value.col( i, 3).getInt());
                l_sp2.setString( l_idx_string);
                l_sp2.execute();
                l_iEstTotal = l_sp2.getOutInt( 4);
            }
            l_loaded_value = "" + l_iEstTotal;
        }
        else
        {
            if( l_page.isDebug()) l_out.println( "<h5>CP13</h5>");
            l_loaded_value = "N/A";
        }
        if( l_page.isDebug()) l_out.println( "<h5>CP14: " + l_loaded_value + "</h5>");
        l_load_value.col( i, 5).changeValue( l_loaded_value);
        l_multi_form.add( new wds_int( l_matrix_form, true,  "Estimated Ship Quantity", (String)l_columns.get( 5) + i, l_loaded_value,  false, 12));
    }

    //=========================================================================
    // This is how you arbitrarily load a form matrix with a wds_query
    // object.
    //=========================================================================
    l_multi_form.load_grid_values( l_load_value);
    
    if( l_page.isDebug()) l_out.println( "<h4>Loaded Matrix Final Values</h4>");
    if( l_page.isDebug()) l_load_value.dump( l_out);
    l_multi_form.render_all( l_load_value, l_columns.size());
    
    //=========================================================================
    //=========================================================================
    // Render the main (completely hidden form)
    //=========================================================================
    //=========================================================================
    l_main_form.setAdjacent( false);

    l_main_form.add( new wds_textarea(  l_main_form, l_bRO, "Shipping Instructions: (if applicable)", "shipping_instructions", "", false, 5 * 160, 5, 160, "Soft"));
    l_main_form.add( new wds_sel_query( l_main_form, l_bRO, "Disposition of Materials",               "disp_of_materials",     "", false, l_disp_of_mat));

    // Consolidate all of the form element from this form...
    l_multi_form.render_main();
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin();
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
%>
