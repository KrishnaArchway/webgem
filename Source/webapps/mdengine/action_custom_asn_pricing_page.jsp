<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function onKeyUp_f1_COST_CENTER( p_elem)
{
    alert( 'onKeyUp_f1_COST_CENTER');
}
function moremainChecks( p_form)
{
    p_form = document.pstmain;

    //dalert( 'action_custom_asn_kit_page:moreMainChecks');

    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';
    return '';   
}

</script>
<%
//================================================================================================================
// Special editing:
//
// - If Default Price = 0 then BARS program code, BARS Type of sale Trade one acct#, Trade One Bridge ...are not required. 
// - If Billing_System = 'B', these are required: BARS program code, BARS Type of sale 
// - If Billing_System = 'A' or 'T', these are required: Trade one acct#, Trade One Bridge 
// - BARS Program Code field: 
//       Can only be entered if (and mandatory if) price > 0 and Billing_System = 'B' (BARS) 
//       Dropdown Select PROGRAM_CODE from PROGRAM where PROGRAM_GL_ACCOUNT = 'Cost Center' field. 
//       If more than one row returned, make user select one. 
// - BARS Type of Sale field: 
//       Can only be entered if (and mandatory if) price > 0 and Billing_System = 'B' (BARS) 
//       Dropdown from LOOKUP_CODES 
// - Trade One Account # field: Can only be entered if (and mandatory if) price > 0 and Billing_System = 'A' or 'T' Text entry. 
// - Trade One SKU Bridge field: Can only be entered if (and mandatory if) price > 0 and Billing_System = 'A' or 'T' Text entry. 
//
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
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");
    if( l_page.isDebug()) l_out.println( "<h3>STOCK_NUMNBER: " + l_page.getParameterString( "STOCK_NUMBER") + "</h3>");
    if( l_page.isDebug()) l_out.println( "<h3>MODE: "          + l_page.getParameterString( "MODE")         + "</h3>");

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">ASN / Item Maintenance Screen - Pricing Page</div>");
    
    //=============================================================================
    // Form
    //=============================================================================
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_asn_pricing_page_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    wds_form l_form = l_multi_form.push_form( "f1");
    l_form.ShowChanges( l_show_changes.equals( "Y"));

    //=====================================================================        
    // Load the form
    //=====================================================================        
    //wds_query l_new_vector = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNPricingPage.load_page_row", l_sku, l_mode);
    
    //=====================================================================        
    // Get the new and old vectors to load the form with
    //=====================================================================        
    l_sp = new wds_oracle_sp ( l_db.get_base_connection()
   , "frmASNPricingPage.load_page_row"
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
        throw new wds_form_exception( "** UNEXPECTED: frmASNMainPage.load_form fails with " + l_SQLCode + ": " + l_SQLMsg);
    }
    
    wds_query l_new_vector = l_sp.getQuery( 0, 0, l_iNewData);
    if( l_page.isDebug()) l_new_vector.dump( l_out, "l_new_vector");
    wds_query l_old_vector = l_sp.getQuery( 0, 0, l_iOldData);
    if( l_page.isDebug()) l_old_vector.dump( l_out, "l_old_vector");

    l_sp.closeStmt();

    if(    (l_new_vector.num_rows() != 1)
        || (l_new_vector.num_rows() != 1))
        throw new wds_form_exception ("**UNEXPECTED: frmASNMainPage.load_form needs 1 row for both old and new values.");

    if( l_page.isDebug()) l_new_vector.dump( l_out, "l_new_vector");
    if( l_page.isDebug()) l_old_vector.dump( l_out, "l_old_vector");
    
    //if( l_new_vector.num_rows() > l_old_vector.num_rows())
    //    l_new_vector.expand_to( l_old_vector);
    //else if( l_new_vector.num_rows() < l_old_vector.num_rows())
    //    l_old_vector.expand_to( l_new_vector);
    //
    //if( l_page.isDebug()) l_new_vector.dump( l_out, "l_new_vector");
    //if( l_page.isDebug()) l_old_vector.dump( l_out, "l_old_vector");

    Vector l_dd_taxable_lov				= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.taxable_lov",            l_mode);
    Vector l_dd_service_coop_credit_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.coop_credit_lov",        l_mode);
    Vector l_dd_sales_coop_credit_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.coop_credit_lov",        l_mode);
    Vector l_dd_billing_system_lov		= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.billing_system_lov",     l_mode);
    Vector l_dd_business_partner_group	= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.business_partner_group", l_mode);
    Vector l_dd_country_lov				= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.country_lov",            l_mode);
	//Added by Shrinivas for WMAF changes
	 Vector l_dd_WMAF_lov	= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.coop_credit_lov",
			( l_page.parameterExists("self") ? "" : l_new_vector.col(0,8).getString()));
	//Ends


    Vector l_dd_bars_program_code_lov	= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.bars_program_code_lov"
         , ( l_page.parameterExists( "self") 
           ? "" //l_page.getParameterString( "COST_CENTER") 
           // modified by Vikrant: l_new_vector.col( 0, 7).getString())); // l_Cost_Center); (was 1)
           : l_new_vector.col( 0, 9).getString()));
    
	Vector l_dd_bars_type_of_sale_lov	= wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.bars_type_of_sale_lov"
         , ( l_page.parameterExists( "self") 
           ? l_page.getParameterString( "BARS_PROGRAM_CODE") 
           //modified by Vikrant: l_new_vector.col( 0, 9).getString())); //
           : l_new_vector.col( 0, 11).getString()));
           
    Vector l_dd_owner_rebate_site_code_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPricingPage.owner_rebate_site_code_lov", l_mode);
	
	


    if( l_page.isDebug())
    {
        l_page.dump( l_out, "l_dd_taxable_lov",             l_dd_taxable_lov);
        l_page.dump( l_out, "l_dd_service_coop_credit_lov",         l_dd_service_coop_credit_lov);
        l_page.dump( l_out, "l_dd_sales_coop_credit_lov",         l_dd_sales_coop_credit_lov);
        l_page.dump( l_out, "l_dd_billing_system_lov",      l_dd_billing_system_lov);
        l_page.dump( l_out, "l_dd_business_partner_group",  l_dd_business_partner_group);
        l_page.dump( l_out, "l_dd_country_lov",             l_dd_country_lov);
        l_page.dump( l_out, "l_dd_bars_program_code_lov",   l_dd_bars_program_code_lov);
        l_page.dump( l_out, "l_dd_bars_type_of_sale_lov",   l_dd_bars_type_of_sale_lov);
    }

    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");

	wds_element eCost_Center     = null;
  //wds_element eDefault_Price   = null;
	wds_element eBilling_System  = null;
    wds_element eBarsProgramCode = null;
    wds_element eAccount_Number     = null;

    //=========================================================================
    // These types of checks have been moved to the back end.
    //=========================================================================

    l_multi_form.add(new wds_text( l_form, true , "Item Number",   "stock_number",l_sku, false , 20));
    l_multi_form.add(new wds_money( l_form, false, "GM Cost to Produce per Piece (in US Funds)","unit_cost", "",false , 15));
    l_multi_form.add(new wds_money( l_form, false, "Shipping Insurance Value (in US Funds)", "insurance_value","",false , 15));
    l_multi_form.add(new wds_money( l_form, false, "(*) Charge Item Price (in US Funds)","default_unit_price","",false , 15));
	//-- Added by Vikrant for Cadillac Calenders: Refund amoount and Refund Site Code
    l_multi_form.add(new wds_money    ( l_form, false, "GM Owner Refund Amount (in US Funds)","owner_rebate_amount","",false , 15));
    l_multi_form.add(new wds_sel_query( l_form, false, "Taxable","taxable","",false , l_dd_taxable_lov));
//Added by Shrinivas for SOW_46014_Update_Co_Op_Verbiage_In_I_Manage_estore
    //l_multi_form.add(new wds_sel_query( l_form, false, "Is this Eligible for Service Coop Credit?",       "coop_service_eligible",        "",    false , l_dd_service_coop_credit_lov));
    //l_multi_form.add(new wds_sel_query( l_form, false, "Is this Eligible for Parts Sales Coop Credit?",       "coop_sales_eligible",        "",    false , l_dd_sales_coop_credit_lov));

    l_multi_form.add(new wds_sel_query( l_form, false, "Is this eligible for either Sales iMR credit or ACDelco APF?","coop_service_eligible","",false, l_dd_service_coop_credit_lov));
    l_multi_form.add(new wds_sel_query( l_form, false, "Is this eligible for GM Parts iMR credit?","coop_sales_eligible","",false,l_dd_sales_coop_credit_lov));
	l_multi_form.add(new wds_sel_query( l_form, false, "Is this eligible for WMAF credit?","coop_wmaf_eligible","",false,l_dd_WMAF_lov));

//Ended by Shrinivas
    l_multi_form.add( eCost_Center    = new wds_cost_cntr(l_form, false,"(*) 26-Digit Account Number","cost_center","", false));
    //eCost_Center.setHelpText( "Upper Case, No Spaces or Dashes");
    //if( l_page.isDebug()) l_out.println(l_new_vector.col( 0, 6).getString());
    //eCost_Center.setHelpText(l_new_vector.col( 0, 6).getString());
    l_multi_form.add( eBilling_System = new wds_sel_query( l_form, false, "(*) Billing System - Choose all that apply","billing_system","",true , l_dd_billing_system_lov, 6, false));
    l_multi_form.add( eBarsProgramCode= new wds_sel_query( l_form, false, "BARS Program Code","bars_program_code","", false , l_dd_bars_program_code_lov));
	boolean lblBars = false;    
    if( l_page.parameterExists( "self"))
    {    		
     	l_form.load_request( request, l_old_vector);
        wds_element l_e = null;
        if(l_page.getParameterString( "BILLING_SYSTEM").equals( "B"))
        {
            if( l_page.isDebug()) l_out.println( "<h4>BILLING_SYSTEM is B</h4>");
			lblBars = true;
        }
    }
    if(l_page.parameterExists( "BILLING_SYSTEM") && l_page.getParameterString( "BILLING_SYSTEM").equals( "B"))
    	lblBars = true;
    if(lblBars)
	    l_multi_form.add(                   new wds_sel_query( l_form, false, "(*) BARS Type of Sale",                      "bars_type_of_sale",    "",    true , l_dd_bars_type_of_sale_lov ));
	else
		l_multi_form.add(                   new wds_sel_query( l_form, false, "BARS Type of Sale",                      "bars_type_of_sale",    "",    false , l_dd_bars_type_of_sale_lov ));
    //=========================================================================
    // DAE: 10/25/05: ARCHGM:750
    //=========================================================================
    l_multi_form.add( eAccount_Number   = new wds_cost_cntr(  l_form, false                         , "Recovery 26-Digit Account Number",                        "trade_one_account",          "",    false));
    //eAccount_Number.setHelpText(l_new_vector.col( 0, 10).getString());
    //l_multi_form.add(                   new wds_text     ( l_form, false, "Recovery 26-Digit Account Number", "trade_one_account",    "", false , 26));
    String lstrAcctBridge = "";
    if(l_page.getParameterString( "TRADE_ONE_SKU_BRIDGE") != null)
    {
    	lstrAcctBridge = l_page.getParameterString( "TRADE_ONE_SKU_BRIDGE");
    }
    
/*	l_multi_form.add(                   new wds_text     ( l_form, true, "GMSPO Account Number Bridge",                "trade_one_sku_bridge", lstrAcctBridge, false , 20));*/
	l_multi_form.add(                   new wds_text     ( l_form, true, "GMCCA Account Number Bridge",                "trade_one_sku_bridge", lstrAcctBridge, false , 20));
	
	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  					 // + "'action_custom_asn_pricing_page.jsp?self=Y&TRADE_ONE_SKU_BRIDGE="+l_new_vector.col( 0, 12).getString()+"'; dalert('x2');"
  					 //Modified by Vikrant for adding an element between the exisiting functionality
  					  + "'action_custom_asn_pricing_page.jsp?self=Y&TRADE_ONE_SKU_BRIDGE="+l_new_vector.col( 0, 14).getString()+"'; dalert('x2');"
  					  + "processmain(this.form, false); dalert('x3');\""
					  ;
//	String l_onBlur   = wds_utils.regex_replace( l_onChange, "OnChange", "onBlur")
  //                    ;

	// Vikrant
    wds_element ownerRefundSite     = null;
	// This is a temp fix until we get the required procedure, make sure you change the lovs going in here
    l_multi_form.add( ownerRefundSite = new wds_sel_query( l_form, false, "GM Owner Refund Site Code",                      "owner_rebate_site",    "",    false , l_dd_owner_rebate_site_code_lov));	

	eCost_Center.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" onKeyUp=\"tabToNext(this);\" onFocus=\"this.select();\" " );
	eAccount_Number.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" onKeyUp=\"tabToNext(this);\" onFocus=\"this.select();\" " );
    //Default_Price.setMoreAttrib( l_onBlur);
    
    //-- Commented code on July 24, 2008 on client request to prevent the page refresh at this step
	// eBilling_System.setMoreAttrib( l_onChange );
    //-- End of Commented code
    
	eBarsProgramCode.setMoreAttrib( l_onChange );
    if( l_page.parameterExists( "self"))
    {
     	l_form.load_request( request, l_old_vector);
        wds_element l_e = null;
        /*if( (!l_page.getParameterString( "BILLING_SYSTEM").equals( "G"))
            && (!l_page.getParameterString( "BILLING_SYSTEM").equals( "A"))
            && (!l_page.getParameterString( "BILLING_SYSTEM").equals( "T")))
        {
                l_e = l_form.get_element( "TRADE_ONE_SKU_BRIDGE");
            	l_e.setVal( "");
        }
        if(    (!l_page.getParameterString( "BILLING_SYSTEM").equals( "A"))
            && (!l_page.getParameterString( "BILLING_SYSTEM").equals( "T")))
        {
            if( l_page.isDebug()) l_out.println( "<h4>BILLING_SYSTEM is B</h4>");
            l_e = l_form.get_element( "TRADE_ONE_ACCOUNT");
            l_e.setVal( "");
        }
        else if(    (l_page.getParameterString( "BILLING_SYSTEM").equals( "A"))
                 || (l_page.getParameterString( "BILLING_SYSTEM").equals( "T")))
        {
            if( l_page.isDebug()) l_out.println( "<h4>BILLING_SYSTEM is A or T</h4>");
            l_e = l_form.get_element( "BARS_PROGRAM_CODE");
            l_e.setVal( "");
            l_e = l_form.get_element( "BARS_TYPE_OF_SALE");
            l_e.setVal( "");
        }*/
    }
    else
    {
     	l_form.load_new_old_vector( l_out, l_new_vector, l_old_vector);
     }

	
    l_multi_form.render_all();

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
    wds_form l_form2 = l_multi_form.push_form( "f2");
    l_form2.ShowChanges( l_show_changes.equals( "Y"));

    if( l_page.isDebug()) l_out.println( "<h4>CP6</h4>");    
    
    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================
    
    Vector l_columns = new Vector ();
    l_columns.add( "V_BPG_");   // 0
    l_columns.add( "V_STC_");   // 1
    l_columns.add( "V_MINOQ_"); // 2
    l_columns.add( "V_MAXOQ_"); // 3
    l_columns.add( "V_SP_");    // 4
	l_columns.add( "V_DEL_");   // 5
	l_columns.add( "V_ID_");    // 6
    //=====================================================================
    // Create the matrix
    //=====================================================================
    // For Blanks Use:
    //wds_query l_new_matrix = new wds_query( l_columns, l_num_comp_skus);
    // Otherwise
    //=====================================================================
    //wds_query l_combined_qry = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNPricingPage.load_matrix_rows", l_sku, l_mode);
    //if( l_page.isDebug()) l_combined_qry.dump( l_out, "l_combined_qry");
    //wds_query l_new_matrix = new wds_query( 2, 0, l_combined_qry);
    //if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    //wds_query l_old_matrix = new wds_query( 2, 1, l_combined_qry);
    //if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
    , "frmASNPricingPage.load_matrix_rows"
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
    
    if( l_columns.size() != l_new_matrix.num_cols() )
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_pricing_page.jsp: Matrix returns more columns then columns defined");

    //=====================================================================
    // Iterate matrix query results in 
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP6:" + l_new_matrix.num_rows() + "</h4>");
    if(l_new_matrix.num_rows() > 0)
	    l_out.println( "<div class=\"screen-description\">Pricing Exceptions Management:</div>");
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP7: " + l_idx + "</h4>");    
        l_multi_form.add( new wds_sel_query( l_form2, false, "Business Partner Group", ((String)l_columns.get( 0)) + l_idx, "", false, l_dd_business_partner_group));
        if( l_page.isDebug()) l_out.println( "<h4>CP7a: " + l_idx + "</h4>");    
        l_multi_form.add( new wds_sel_query( l_form2, false, "Ship to Country",        ((String)l_columns.get( 1)) + l_idx, "", false, l_dd_country_lov));
        if( l_page.isDebug()) l_out.println( "<h4>CP7b: " + l_idx + "</h4>");    
      //l_multi_form.add( new wds_int      ( l_form2, false, "Min Order Qty",          ((String)l_columns.get( 2)) + l_idx, "", false, 12));
        if( l_page.isDebug()) l_out.println( "<h4>CP7c: " + l_idx + "</h4>");    
        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 2)) + l_idx, ""));
      //l_multi_form.add( new wds_int      ( l_form2, false, "Max Order Qty",          ((String)l_columns.get( 3)) + l_idx, "", false, 12));
        if( l_page.isDebug()) l_out.println( "<h4>CP7d: " + l_idx + "</h4>");    
        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 3)) + l_idx, ""));
        if( l_page.isDebug()) l_out.println( "<h4>CP7e: " + l_idx + "</h4>");    
        l_multi_form.add( new wds_money    ( l_form2, false, "Sell Price per Unit",    ((String)l_columns.get( 4)) + l_idx, "", false, 15));
        l_multi_form.add( new wds_checkbox (l_form2, false, "Remove", ((String)l_columns.get(5)) + l_idx, "", false));
        if( l_page.isDebug()) l_out.println( "<h4>CP7f: " + l_idx + "</h4>");    
        // This will be loaded in load_grid_values below.  It will contain
        // the ID
        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 6)) + l_idx,  ""));
    }

    //=========================================================================
    // Compare every column in the matrix except for column 5 (start numbering
    // cols from zero)
    //=========================================================================
    if(    (l_show_changes.equals( "Y"))
        && (!l_new_matrix.compare( l_old_matrix, wds_utils.YNVector( "5", l_new_matrix.num_cols()))))
            l_out.println( "<div class=\"old-changed-values-text\">Values Changed!</div>");
    //=========================================================================
    
    if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");    
    if( l_page.parameterExists( "self"))
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP8a</h4>");    
        l_form2.load_request( request); // , l_old_matrix);
    }
    else // if( !l_mode.equals( "new")) // Do no matter what.  The defaults are now comming through this.
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP8b</h4>");    
        l_form2.load_new_old_matrix( l_out, l_new_matrix, l_new_matrix); // , l_old_matrix);
    }
    //if( l_page.parameterExists( "self"))
    // 	l_form2.load_request( request);
    //else
    //    l_form2.load_grid_values( l_new_matrix);

    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        

    if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");    
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");
    l_multi_form.render_all( l_new_matrix, l_columns.size());
    l_out.println( "</div>");
    l_out.println( "</td></tr></table>");

    //=====================================================================
    // A little trick here to HIDE the main form which has no form elements
    //=====================================================================
    //l_out.println( "<style type=\"text/css\">.form-table{visibility: hidden}</style>");
    
    // Now, make the main submit button.
    if( l_page.isDebug()) l_out.println( "<h4>CP9</h4>");    
    l_main_form.addButton( "save_exit", "Save / Exit", ""
 , ""
 , "if( confirm( 'Do you want to save?\\r\\n\\r\\n- Clicking OK will save and exit\\r\\n- Clicking Cancel will exit without saving')) "
 + "{ if( setButtonPresses( '" + l_main_form.form_name() + "'"
                       + ", '" + l_main_form.f_button_field + "'"
                       + ", 'save_exit')) "
       + "process" + l_main_form.form_name() + "(this); "
 + "} "
 + "else "
 + "{ "
 + " location.href = 'action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
 + " return false; "
 + "} "
 );

    l_main_form.addButton( "save", "Next Page >", "", "");

    if( !l_mode.equals( "edit"))
    	l_main_form.addButton( "send",      "Send",              "", "");

    l_main_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
 , ""
 , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
 + "return false; "
 );

    l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit"));
    l_main_form.add( new wds_hidden( l_main_form, "mode", l_mode));
    l_main_form.setSubmitButtonText( "Click Here to Submit Distribution");

    l_main_form.m_table_class = "form-table-hide";

    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");   
    l_multi_form.render_main();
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
//catch( wds_matrix_exception e)
//{
//    //=========================================================================
//    // This will trap any of the matrix and vector functions used in loading
//    // the form.
//    //=========================================================================
//    String l_errMsg = e.getMessage();
//    l_out.println( "<div class=\"known-exception-text\">");
//    if( l_errMsg.indexOf( "|") != -1)
//    {
//        Vector l_messages = wds_utils.split( l_errMsg, "|");
//        l_out.println( "<ul>");
//        for( int i = 0; i < l_messages.size(); ++i)
//            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
//        l_out.println( "</ul>");
//        
//    }
//    else
//        l_out.println( l_errMsg);
//    l_out.println( "</div>");
//
//    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
//    l_out.add_skin();
//}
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
