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
String l_recall_key = "self";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_screen      l_scrn = null;
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;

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
    wds_form l_main_form = new wds_form ( l_out, "main", "action_custom_dis_list_maint_p.jsp");
    
    //=========================================================================
    //=========================================================================
    // Create the initial form
    //=========================================================================
    //=========================================================================
    wds_form l_form = new wds_form ( l_out, "f1", "");
    boolean l_bRO = false;

    wds_element l_e = null;        
    l_form.add( l_e = new wds_text(      l_form, l_bRO, "Contact Name", "contact_name", "", true, 50));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_form.add( l_e = new wds_phone_num( l_form, l_bRO, "Phone Number", "phone_num",    "", false));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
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
    l_form.add( l_e = new wds_sel_query( l_form, l_bRO, "Sction",            "category_id",  "",  false, l_cat_descr));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_form.add( l_e = new wds_text(      l_form, l_bRO, "Program Name",      "program_name", "",  true, 50));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_form.add( l_e = new wds_date(      l_form, l_bRO, "Distribution Date", "dist_date",    "",  true));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_e.setAppend();
    
    Vector l_addr_type = new Vector ();
    l_addr_type.add( new wds_ro_pair ("P",   "Primary"));
    l_addr_type.add( new wds_ro_pair ("SS",  "Sales Sample"));
    l_form.add( l_e = new wds_radio(     l_form, l_bRO, "Address",           "address_type", "P", false, l_addr_type, false));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_form.setSubmitButtonText( "");

    if( request.getParameter( l_recall_key) != null)
        l_form.load_request( request);
    l_form.render_all();

    //=========================================================================
    //=========================================================================
    // Create the checklist of business partner types.
    //=========================================================================
    //=========================================================================
    wds_form l_bp_typ_frm = new wds_form ( l_out, "f2", "");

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
    //l_out.println( "*0:" + l_bp_types.size() + "<br/>");
    int l_iTotal = 0;
    for( int i = 0; i < l_bp_types.size(); ++i)
    {
        //l_out.println( "*1:" + i + "<br/>");
        wds_ro_pair l_pair = (wds_ro_pair)l_bp_types.get( i);
        //l_out.println( "*1:first:" + l_pair.first() + "<br/>");
        //l_out.println( "*1:secont:" + l_pair.second() + "<br/>");
        String l_cb_name = "BP_TYPE_" + l_pair.first();
        String l_cb_val = "";
        String l_help_text = "";
        if(    (request.getParameter( l_recall_key) != null)
            && (request.getParameter( l_cb_name) != null)
            && (request.getParameter( l_cb_name).equals( "Y"))
          )
        {
            l_cb_val = request.getParameter( l_cb_name);
            //l_out.println( "*2:" + l_cb_val + "<br/>");
            
            l_sp = new wds_oracle_sp( l_db.get_base_connection(), "MF_WEB_GEM.GetCatBPCount", 1, true);
            l_sp.setOutInt();
            l_sp.setString( l_pair.first());
            l_sp.execute();
            int l_iValue = l_sp.getOutInt( 1);
            //l_out.println( "<b>l_iValue: " + l_iValue + "</b><br/>");
            l_help_text = "(" + l_iValue + ")";
            l_iTotal += l_iValue;
        }    
        l_bp_typ_frm.add( l_e = new wds_checkbox( l_bp_typ_frm, l_bRO, l_pair.second(), l_cb_name, l_cb_val, false));
        l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
        l_e.setMoreAttrib( " onclick=\"document.pst" + l_main_form.form_name() + ".action = 'action_custom_dis_list_maint.jsp?" + l_recall_key + "=Y'; processmain( document." + l_main_form.form_name() + ", false);\" ");
        l_e.setHelpText( l_help_text);
    }
    //l_out.println( "*3<br/>");
    l_bp_typ_frm.setSubmitButtonText( "");
    if( request.getParameter( l_recall_key) != null)
        l_bp_typ_frm.load_request( request);
    l_bp_typ_frm.render_all();
    
    l_out.println( "<h4>Total Number of Recipients: " + l_iTotal);
    
    
    //=========================================================================
    //=========================================================================
    // Create the checklist of business partner types.
    //=========================================================================
    //=========================================================================
    wds_form l_matrix_form = new wds_form (l_out, "f3", "");

    //=========================================================================
    // Two Drop Down Vectors
    //=========================================================================
    Vector l_profile_types = l_db.db().selectVector( "select c.category_id "
                                                   + ", c.description "
                                                   + "from category_descriptions cd "
                                                   + ", category c "
                                                   + "where cd.client = '20' "
                                                   + "and cd.description in ( 'PROFILE TYPE' , 'SLS SMPL PROFILE TYPE') "
                                                   + "and cd.valid_flag = 'Y' "
                                                   + "and c.category_description_id = cd.category_description_id "
                                                   + "and c.valid_flag = 'Y' "
                                                   + "order by description ");

    Vector l_profile_skus = l_db.db().selectVector( "select c.category_id "
                                                  + ", c.description "
                                                  + "from category_descriptions cd "
                                                  + ", category c "
                                                  + "where cd.client = '20' "
                                                  + "and cd.description in ( 'PROFILE SKUS', 'SLS SMPL PROFILE SKU') "
                                                  + "and cd.valid_flag = 'Y' "
                                                  + "and c.category_description_id = cd.category_description_id "
                                                  + "and c.valid_flag = 'Y' "
                                                  + "order by description ");
                                                  
    Vector l_columns = new Vector ();
    l_columns.add( "mtr_sn");
    l_columns.add( "mtr_spq");
    l_columns.add( "mtr_pt");
    l_columns.add( "mtr_skud");
    l_columns.add( "mtr_opq");
    l_columns.add( "mtr_esq");

    for( int i = 0; i < l_num_rows; ++i)
    {
    l_matrix_form.add( l_e = new wds_srch_alphanum( l_matrix_form, l_bRO, "Stock Number",            (String)l_columns.get( 0) + "_" + i, "",  false, 14, l_SrchSNPres, l_SrchSNAid));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_matrix_form.add( l_e = new wds_checkbox(      l_matrix_form, l_bRO, "Ship Profile Qty.",       (String)l_columns.get( 1) + "_" + i, "N", false));        
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_matrix_form.add( l_e = new wds_sel_query(     l_matrix_form, l_bRO, "Profile Type",            (String)l_columns.get( 2) + "_" + i, "",  false, l_profile_types));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_matrix_form.add( l_e = new wds_sel_query(     l_matrix_form, l_bRO, "Profile SKU Description", (String)l_columns.get( 3) + "_" + i, "",  false, l_profile_skus));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_matrix_form.add( l_e = new wds_int(           l_matrix_form, l_bRO, "Override Profile Quant.", (String)l_columns.get( 4) + "_" + i, "",  false, 12));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    l_matrix_form.add( l_e = new wds_text(          l_matrix_form, true,  "Estimated Ship Quantity", (String)l_columns.get( 5) + "_" + i, "",  false, 12));
    l_main_form.add( new wds_hidden( l_main_form, l_e.name(), ""));
    }
    
    wds_query l_load_value = new wds_query( l_columns, 10);
    if( l_page.isDebug()) l_out.println( "<h4>Loaded Matrix Values</h4>");
    if( l_page.isDebug()) l_load_value.dump( l_out);

    l_matrix_form.setSubmitButtonText( "");
    if( request.getParameter( l_recall_key) != null)
        l_matrix_form.load_request( request);
    l_matrix_form.render_all( l_load_value, l_columns.size());
    
    //=========================================================================
    //=========================================================================
    // Render the main (completely hidden form)
    //=========================================================================
    //=========================================================================
    l_main_form.setAdjacent( false);

    l_main_form.add( l_e = new wds_textarea(  l_main_form, l_bRO, "Shipping Instructions: (if applicable)", "shipping_instructions", "", false, 5 * 160, 5, 160, "Soft"));
    Vector l_disp_of_mat = new Vector();
    l_disp_of_mat.add( new wds_ro_pair( "Place Into Inventory",         "Place Into Inventory"));
    l_disp_of_mat.add( new wds_ro_pair( "Destroy Balance of Materials", "Destroy Balance of Materials"));
    l_disp_of_mat.add( new wds_ro_pair( "Return Balance of Materials",  "Return Balance of Materials"));
    l_main_form.add( l_e = new wds_sel_query( l_main_form, l_bRO, "Disposition of Materials",               "disp_of_materials",     "", false, l_disp_of_mat));

    // Consolidate all of the form element from this form...
    wds_stream l_extra_js = new wds_sstream ();

    l_extra_js.println( "    if( process" + l_form.form_name()        + "( document." + l_form.form_name()        + ", false, false) == false) return false;");
    l_extra_js.println( "    if( process" + l_bp_typ_frm.form_name()  + "( document." + l_bp_typ_frm.form_name()  + ", false, false) == false) return false;");
    l_extra_js.println( "    if( process" + l_matrix_form.form_name() + "( document." + l_matrix_form.form_name() + ", false, false) == false) return false;");

    l_extra_js.println( "    copyHiddenElements( document.pst" + l_form.form_name() 
                                            + ", document.pst" + l_main_form.form_name() + ");");
    l_extra_js.println( "    copyHiddenElements( document.pst" + l_bp_typ_frm.form_name() 
                                            + ", document.pst" + l_main_form.form_name() + ");");
    l_extra_js.println( "    copyHiddenElements( document.pst" + l_matrix_form.form_name() 
                                            + ", document.pst" + l_main_form.form_name() + ");");
    l_main_form.m_extra_js = l_extra_js.str();
    l_main_form.render_all();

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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
