<!-- <!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd"> -->
<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >

function ProcessSuppliers( )           
{
    dalert( 'ProcessSuppliers' );
                                          
    p_form = document.main;
    if( p_form[ "SUPPLIERS" ].value == '<%= wds_form.f_null_option %>' ) p_form[ "SUPPLIER" ].value = "";
    else                                          p_form[ "SUPPLIER" ].value = p_form[ "SUPPLIERS" ].value;
}

function ProcessSupplier( )           
{
    dalert( 'ProcessSupplier' );
                                          
    p_form = document.main;
    if( p_form[ "SUPPLIER" ].value == "" ) p_form[ "SUPPLIERS" ].value = '<%= wds_form.f_null_option %>';
    else                                   p_form[ "SUPPLIERS" ].value = p_form[ "SUPPLIER" ].value;
}

function ProcessJobNumbers( )           
{
    dalert( 'ProcessNumbers' );
                                          
    p_form = document.main;
    if( p_form[ "JOB_NUMBERS" ].value == '<%= wds_form.f_null_option %>' ) p_form[ "JOB_NUMBER" ].value = "";
    else                                            p_form[ "JOB_NUMBER" ].value = p_form[ "JOB_NUMBERS" ].value;
}

function ProcessJobNumber( )           
{
    dalert( 'ProcessJobNumber' );
                                          
    p_form = document.main;
    if( p_form[ "JOB_NUMBER" ].value == "" ) p_form[ "JOB_NUMBERS" ].value = '<%= wds_form.f_null_option %>';
    else                                     p_form[ "JOB_NUMBERS" ].value = p_form[ "JOB_NUMBER" ].value;
}

</script>
<%
//=================================================================================   
// WebGEM Purchase Order Search Screen
//
// Oracle Support
//
//   ValidatePO
//   InsertPO
//   UpdatePO
//   ValidatePOItems
//   InsetPOItems
//   UpdatePOItems
//   ValidateClosePO
//   ClosePO
//   CancelPO
//   po_status_lov
//   po_terms_lov
//   supplier_lov
//   po_sku_lov
//   UpdatePreviousReceiving
//   MaintainPO
//   MaintainPOItem
//   ValidateClosePOItem
//   ClosePOItem
//   GetPurchaseOrder
//   GetPurchaseItems
//   POSearch
//
//                                                                    Bob Lindemann
//=================================================================================
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp = null;
boolean         l_bIncludeReqDate = false;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================

    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Set Input Parameters</h3>");

    String l_p_search        = (l_page.parameterExists( "SEARCH"        )) ? l_page.getParameterString( "SEARCH"        ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_search        = " + l_p_search        + "</h3>");
    String l_p_buyer         = (l_page.parameterExists( "BUYER"         )) ? l_page.getParameterString( "BUYER"         ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_buyer         = " + l_p_buyer         + "</h3>");
    String l_p_client        = (l_page.parameterExists( "CLIENT"        )) ? l_page.getParameterString( "CLIENT"        ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_client        = " + l_p_client        + "</h3>");
    String l_p_close_date    = (l_page.parameterExists( "CLOSE_DATE"    )) ? l_page.getParameterString( "CLOSE_DATE"    ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_close_date    = " + l_p_close_date    + "</h3>");
    String l_p_comments      = (l_page.parameterExists( "COMMENTS"      )) ? l_page.getParameterString( "COMMENTS"      ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_comments      = " + l_p_comments      + "</h3>");
    String l_p_dc            = (l_page.parameterExists( "DC"            )) ? l_page.getParameterString( "DC"            ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_dc            = " + l_p_dc            + "</h3>");
    String l_p_due_date      = (l_page.parameterExists( "DUE_DATE"      )) ? l_page.getParameterString( "DUE_DATE"      ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_due_date      = " + l_p_due_date      + "</h3>");
    String l_p_job_number    = (l_page.parameterExists( "JOB_NUMBER"    )) ? l_page.getParameterString( "JOB_NUMBER"    ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_job_number    = " + l_p_job_number    + "</h3>");
    String l_p_job_numbers   = (l_page.parameterExists( "JOB_NUMBERS"   )) ? l_page.getParameterString( "JOB_NUMBERS"   ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_job_numbers   = " + l_p_job_numbers   + "</h3>");
    String l_p_po_number     = (l_page.parameterExists( "PO_NUMBER"     )) ? l_page.getParameterString( "PO_NUMBER"     ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_po_number     = " + l_p_po_number     + "</h3>");
    String l_p_purchase_date = (l_page.parameterExists( "PURCHASE_DATE" )) ? l_page.getParameterString( "PURCHASE_DATE" ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_purchase_date = " + l_p_purchase_date + "</h3>");
    //String l_p_required_date = (l_page.parameterExists( "REQUIRED_DATE" )) ? l_page.getParameterString( "REQUIRED_DATE" ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_required_date = " + l_p_required_date + "</h3>");
    String l_p_status        = (l_page.parameterExists( "STATUS"        )) ? l_page.getParameterString( "STATUS"        ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_status        = " + l_p_status        + "</h3>");
    String l_p_supplier      = (l_page.parameterExists( "SUPPLIER"      )) ? l_page.getParameterString( "SUPPLIER"      ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_supplier      = " + l_p_supplier      + "</h3>");
    String l_p_suppliers     = (l_page.parameterExists( "SUPPLIERS"     )) ? l_page.getParameterString( "SUPPLIERS"     ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_suppliers     = " + l_p_suppliers     + "</h3>");
    String l_p_terms         = (l_page.parameterExists( "TERMS"         )) ? l_page.getParameterString( "TERMS"         ) : ""; if( l_page.isDebug()) l_out.println( "<h3>l_p_terms         = " + l_p_terms         + "</h3>");

	if( l_p_client.equals("") )	{ l_p_client = l_page.session().getValue( "CLIENT" ); if( l_page.isDebug()) l_out.println( "<h3>l_p_client        = " + l_p_client        + "</h3>"); }

	l_page.session().addOrReplace( "CLIENT_SEARCH",l_p_client ); if( l_page.isDebug()) l_out.println( "<h3>l_p_client        = " + l_p_client        + "</h3>");

    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");

    String l_screen_title = "Purchase Order / Purchase Items Search Screen";

    l_out.println( "<div class=\"screen-description\">" + l_screen_title + "</div>");
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");

    l_page.addCustomPageBreadCrumbs( l_out
                                   , "PO_Maint"
                                   , l_screen_title
                                   , "action_custom_purchase_order_search_page.jsp?x=x"
                                   );
                                                            
    //============================================================================= 
    // Initialize the vectors
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Initialize the vectors</h3>");
    
    Vector l_sort_type = new Vector ();
    l_sort_type.add( new wds_ro_pair ("S", "SKU"        ));
    l_sort_type.add( new wds_ro_pair ("L", "Line Number"));
    
    Vector l_client_lov     = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "wg_common_lov_pkg.client_lov"                ); // if( l_page.isDebug()) l_page.dump( l_out, "Clients"   , l_client_lov );
    Vector l_dc_lov         = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "wg_common_lov_pkg.dc_lov"       , l_p_client ); // if( l_page.isDebug()) l_page.dump( l_out, "DC"        , l_dc_lov     );
    Vector l_terms_lov      = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "PO_API_PKG.po_terms_lov"                          );    if( l_page.isDebug()) l_page.dump( l_out, "Terms"     , l_terms_lov  );
    Vector l_status_lov     = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "PO_API_PKG.po_status_lov"                         );    if( l_page.isDebug()) l_page.dump( l_out, "Status"    , l_status_lov );
    Vector l_supplier_lov   = new Vector();
    Vector l_job_number_lov = new Vector();
    
//  --- Supplier --------------------------------------------------------------------------------------
//  open p_return for            
//  select business_partner
//       , company                     1
//       , bill_to_address1            2
//       , bill_to_address2            3
//       , bill_to_city                4
//       , bill_to_city                5
//       , bill_to_state_province      6
//       , bill_to_zip                 7
//       , business_partner_id         8
//  from business_partner 
//  where business_partner_type = 'S' 
//  and client = p_client
//  order by upper(company);
//  ------------------------------------
    if( l_p_client != "" )
    {
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "WG_COMMON_LOV_PKG.supplier_lov"
                               , 4
                               );
        
                         l_sp.setString( l_p_client   ); // 1     
                         l_sp.setOutCursor();            // 2
        int l_iIdxCode = l_sp.setOutInt();               // 3
        int l_iIdxMsg  = l_sp.setOutString();            // 4
        l_sp.execute();
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
        if( l_page.isDebug()) l_out.println( "<h3>(supplier_lov) SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
        
        if( l_iSQLCode != 0)
        {
            l_sp.closeStmt();
            throw new wds_form_exception( "** UNEXPECTED: Proc WG_COMMON_LOV_PKG.supplier_lov did not return successfully:" + l_iSQLCode + ":" + l_SQLMsg + ")");
		}
        
        wds_query l_matrix_query_supplier_sel = l_sp.getQuery();
        
        if( l_page.isDebug())
        { 
//          l_out.println( "<h2>Matrix Returned as</h2>");    
//          l_matrix_query_supplier_sel.dump( l_out);
        }
        
        for(int l_row = 0; l_row < l_matrix_query_supplier_sel.num_rows(); l_row++ )
        {
            l_supplier_lov.add( new wds_ro_pair (         l_matrix_query_supplier_sel.col( l_row, 0).getString()
                                                ,         l_matrix_query_supplier_sel.col( l_row, 0).getString()
                                                + " - " + l_matrix_query_supplier_sel.col( l_row, 1).getString()
                                                + " "   + l_matrix_query_supplier_sel.col( l_row, 2).getString()
                                                + " "   + l_matrix_query_supplier_sel.col( l_row, 4).getString()
                                                + " "   + l_matrix_query_supplier_sel.col( l_row, 6).getString()
                                                )
                              );
        }   
        
//      if( l_page.isDebug()) l_page.dump( l_out, "Suppliers" , l_supplier_lov  );
        l_sp.closeStmt();
    }
    
// --- Job Number ---------------------------------------------------------------------------------------------
//
// SELECT job_number, description, job_number_id
//    FROM job_number 
//    WHERE client = p_client
//    AND status = 'O' 
//    ORDER BY job_number;
//------------------------------------------------
    if( l_p_client != "" )
    {
		//wg_common_lov_pkg.po_maint_jobs_lov 
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               /*, "wg_common_lov_pkg.open_jobs_lov"*/
							   , "wg_common_lov_pkg.po_maint_jobs_lov"
                               , 4
                               );
        
                         l_sp.setString( l_p_client   ); // 1     
                         l_sp.setOutCursor();            // 2
        int l_iIdxCode = l_sp.setOutInt();               // 3
        int l_iIdxMsg  = l_sp.setOutString();            // 4
        l_sp.execute();
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
        if( l_page.isDebug()) l_out.println( "<h3>(open_jobs) SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
        
        if( l_iSQLCode != 0)
        {    
            l_sp.closeStmt();
            throw new wds_form_exception( "** UNEXPECTED: Proc wg_common_lov_pkg.open_jobs_lov did not return successfully:" + l_iSQLCode + ":" + l_SQLMsg + ")");
        }    
		
        wds_query l_matrix_query_job_number_sel = l_sp.getQuery();
        l_sp.closeStmt();
        
        if( l_page.isDebug())
        { 
//          l_out.println( "<h2>Matrix Returned as</h2>");    
//          l_matrix_query_job_number_sel.dump( l_out);
        }
        
        for(int l_row = 0; l_row < l_matrix_query_job_number_sel.num_rows(); l_row++ )
        {
            l_job_number_lov.add( new wds_ro_pair ( l_matrix_query_job_number_sel.col( l_row, 0).getString()
                                                  , l_matrix_query_job_number_sel.col( l_row, 0).getString()
                                                  + " - "
                                                  + l_matrix_query_job_number_sel.col( l_row, 1).getString()
                                                  )
                                );
        }   
        
//      if( l_page.isDebug()) l_page.dump( l_out, "Job Numbers" , l_job_number_lov  );
    }

    //=====================================================================
    // Create the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");                            

    String l_onChange = "onChange=\"dalert('x1'); "
                      + "document.body.style.cursor = 'wait'; "
                      + "document.pstmain.action = "
                      + "'action_custom_purchase_order_search_page.jsp?self=Y'; dalert('x2');"
                      + "processmain(this.form, true); dalert('x3');\""
                      ;

    wds_form l_form_order = new wds_form ( l_out, "main", "action_custom_purchase_order_search_page_p.jsp");

    wds_element l_e_client        = null; l_form_order.add( l_e_client        = new wds_sel_query ( l_form_order, false, "Client"        , "client"        , l_p_client        , true , l_client_lov        )); 
    wds_element l_e_dc            = null; l_form_order.add( l_e_dc            = new wds_sel_query ( l_form_order, false, "DC"            , "dc"            , l_p_dc            , false, l_dc_lov            )); 
    wds_element l_e_po_number     = null; l_form_order.add( l_e_po_number     = new wds_text      ( l_form_order, false, "PO Number"     , "po_number"     , l_p_po_number     , false              , 30    )); 
    wds_element l_e_terms         = null; l_form_order.add( l_e_terms         = new wds_sel_query ( l_form_order, false, "Terms"         , "terms"         , l_p_terms         , false, l_terms_lov         )); 
    wds_element l_e_buyer         = null; l_form_order.add( l_e_buyer         = new wds_text      ( l_form_order, false, "Buyer"         , "buyer"         , l_p_buyer         , false              , 30    )); 
    wds_element l_e_status        = null; l_form_order.add( l_e_status        = new wds_sel_query ( l_form_order, false, "Status"        , "status"        , l_p_status        , false, l_status_lov        )); 
    wds_element l_e_supplier      = null; l_form_order.add( l_e_supplier      = new wds_text      ( l_form_order, false, "Supplier"      , "supplier"      , l_p_supplier      , false              , 20    )); 
    wds_element l_e_suppliers     = null; l_form_order.add( l_e_suppliers     = new wds_sel_query ( l_form_order, false, ""              , "suppliers"     , l_p_suppliers     , false, l_supplier_lov      )); 
    wds_element l_e_job_number    = null; l_form_order.add( l_e_job_number    = new wds_text      ( l_form_order, false, "Job Number"    , "job_number"    , l_p_job_number    , false              , 20    )); 
    wds_element l_e_job_numbers   = null; l_form_order.add( l_e_job_numbers   = new wds_sel_query ( l_form_order, false, ""              , "job_numbers"   , l_p_job_numbers   , false, l_job_number_lov    )); 
    wds_element l_e_purchase_date = null; l_form_order.add( l_e_purchase_date = new wds_date      ( l_form_order, false, "Purchase Date" , "purchase_date" , l_p_purchase_date , false                      )); 
    wds_element l_e_due_date      = null; l_form_order.add( l_e_due_date      = new wds_date      ( l_form_order, false, "Due Date"      , "due_date"      , l_p_due_date      , false                      )); 
  //wds_element l_e_required_date = null; l_form_order.add( l_e_required_date = new wds_date      ( l_form_order, false, "Required Date" , "required_date" , l_p_required_date , false                      )); 
    wds_element l_e_close_date    = null; l_form_order.add( l_e_close_date    = new wds_date      ( l_form_order, false, "Close Date"    , "close_date"    , l_p_close_date    , false                      )); 
    wds_element l_e_comments      = null; l_form_order.add( l_e_comments      = new wds_textarea  ( l_form_order, false, "Comments"      , "comments"      , l_p_comments      , false              , 1000 , 3, 90, "Soft" )); 
                                          l_form_order.add(                     new wds_frm_txt   ( l_form_order,        ""                                                            ,"wds-frm-txt-normal" ));                                                           

    l_e_terms        .setAppend();
    l_e_buyer        .setAppend();
    l_e_suppliers    .setAppend();
    l_e_job_numbers  .setAppend();
    l_e_due_date     .setAppend();
  //l_e_required_date.setAppend();
    l_e_close_date   .setAppend();
    
    l_e_suppliers  .setMoreAttrib( " onClick=\"ProcessSuppliers();\" "  );
    l_e_supplier   .setMoreAttrib( " onBlur=\"ProcessSupplier();\" "    );
    l_e_job_numbers.setMoreAttrib( " onClick=\"ProcessJobNumbers();\" " );
    l_e_job_number .setMoreAttrib( " onBlur=\"ProcessJobNumber();\" "   );
    
    l_e_client.setMoreAttrib( l_onChange);
    
    if( l_page.parameterExists( "self"))
    {
        l_form_order.load_request( request);

    	if( l_dc_lov.size() == 1 )
        	l_e_dc.setVal(((wds_ro_pair)l_dc_lov.get(0)).first());
    }    
    	
        
    l_form_order.addButton( "search"             , "Search"             ,"", "");
    l_form_order.addButton( "add_purchase_order" , "Add Purchase Order" ,"", "", "location.href = 'action_custom_purchase_order_maintenance_page.jsp?PURCHASE_ORDER_ID=&CLIENT="+l_p_client+"'");
    l_form_order.addExtraBackButton(); // addButton( "back"               , "Back"               ,"", "history.go( -1);");
    l_form_order.addExtraResetButton(); // addButton( "reset"              , "Reset"              ,"", "");

    l_form_order.render_all();

    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h4>Load the matrix of values...</h4>");    
    
    if( l_p_search.equals( "SEARCHING" ) )
    {
        if( l_page.isDebug()) l_out.println( "<h4>Searching ...</h4>");    
        
        int    l_iIdxCode;
        int    l_iIdxMsg;
        int    l_iSQLCode;
        String l_SQLMsg;
        String l_job_number_id = null;
        if( !l_p_job_number.equals( ""))
        {
        // --------------------------------------------------------- job_number_id
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "JOB_NUMBER_API_PKG.GetJobNumberId"
                               , 5
                               );
        
        if( l_page.isDebug()) l_out.println( "<h3>l_p_client, l_p_job_number: (" + l_p_client + ", " + l_p_job_number + ")</h3>");
                                  l_sp.setString( l_p_client     ); // 1 in_client           
                                  l_sp.setString( l_p_job_number ); // 2 in_job_nt           
        int l_iIdxJob_Number_Id = l_sp.setOutString();              // 3 out_job_number_id    
            l_iIdxCode          = l_sp.setOutInt();                 // 4 
            l_iIdxMsg           = l_sp.setOutString();              // 5 
        if( l_page.isDebug()) l_sp.dump( l_out);
        l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
        
               l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
               l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
        
        if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");

        if( l_iSQLCode != 0)
        {
            l_sp.closeStmt();
            throw new wds_form_exception( "** UNEXPECTED: Proc JOB_NUMBER_API_PKG.GetJobNumberId did not return successfully:" + l_iSQLCode + ":" + l_SQLMsg + ")");
        }
        
        l_job_number_id = l_sp.getOutString( l_iIdxJob_Number_Id );
        if( l_page.isDebug()) l_out.println( "<h3>l_job_number_id: " + l_job_number_id + "</h3>");
        l_sp.closeStmt();
        }
        
		
        // --------------------------------------------------------- supplier_id
        if( l_page.isDebug()) l_out.println( "<h3>l_p_client, l_p_supplier: (" + l_p_client + ", " + l_p_supplier + ")</h3>");
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "BP_API_PKG.GetBusinessPartnerId"
                               , 5
                               );
        
                                  l_sp.setString( l_p_client     ); // 1 in_client           
                                  l_sp.setString( l_p_supplier   ); // 2 in_supplier         
        int l_iIdxSupplier_Id   = l_sp.setOutString();              // 3 out_supplier_id         
            l_iIdxCode          = l_sp.setOutInt();                 // 4 
            l_iIdxMsg           = l_sp.setOutString();              // 5 
        if( l_page.isDebug()) l_sp.dump( l_out);
        l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
        
               l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
               l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
        
        if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
        
        //if( l_iSQLCode != 0)
        //{
        //    l_sp.closeStmt();    
        //    throw new wds_form_exception( "** UNEXPECTED: Proc BP_API_PKG.GetBusinessPartnerId did not return successfully:" + l_iSQLCode + ":" + l_SQLMsg + ")");
        //}
		
        String l_supplier_id = l_sp.getOutString( l_iIdxSupplier_Id );
        if( l_page.isDebug()) l_out.println( "<h3>l_supplier_id: " + l_supplier_id + "</h3>");
        l_sp.closeStmt();

        // ---------------------------------------------------------- Search
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "PO_API_PKG.POSearch"
                               , 16
                               );
        
                         l_sp.setString    ( l_p_client                                 ); // 1    in_client           
                         l_sp.setStringDrop( l_p_dc            , wds_form.f_null_option ); // 2    in_dc               
                         l_sp.setString    ( l_job_number_id                            ); // 3    in_job_number_id    
                         l_sp.setString    ( l_p_po_number                              ); // 4    in_po_number        
                         l_sp.setStringDrop( l_p_terms         , wds_form.f_null_option ); // 5    in_po_terms         
                         l_sp.setString    ( l_p_buyer                                  ); // 6    in_po_buyer         
                         l_sp.setString    ( l_p_status                                 ); // 7    in_po_status        
                         l_sp.setString    ( l_p_purchase_date                          ); // 8    in_po_date          
                         l_sp.setString    ( l_p_due_date                               ); // 9    in_po_due_date      
                         l_sp.setString    ( l_p_close_date                             ); // 10   in_po_close_date    
                         l_sp.setStringNull();
                       //l_sp.setString    ( l_p_required_date                          ); // 11   in_po_required_date 
                         l_sp.setString    ( l_supplier_id                              ); // 12   in_po_supplier_id   
                         l_sp.setString    ( l_p_comments                               ); // 13   in_comments         
                         l_sp.setOutCursor();                 // 14
            l_iIdxCode = l_sp.setOutInt();                    // 15
            l_iIdxMsg  = l_sp.setOutString();                 // 16
        if( l_page.isDebug()) l_sp.dump( l_out);
        l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
        
               l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
               l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
        
        if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
        
        if( l_iSQLCode != 0)
        {
            l_sp.closeStmt();    
            throw new wds_form_exception( "** UNEXPECTED: Proc PO_API_PKG.POSearch did not return successfully:" + l_iSQLCode + ":" + l_SQLMsg + ")");
        }
		
        wds_query l_matrix_query = l_sp.getQuery();
        if( l_page.isDebug() ) l_matrix_query.dump( l_out );
        l_sp.closeStmt();
        
        if( l_page.isDebug()) l_out.println( "<h3>num rows = " + l_matrix_query.num_rows() + "</h3>");

    	if( l_page.isDebug()) l_out.println( "<h3>CLIENT_SEARCH = " + l_page.session().getValue( "CLIENT_SEARCH" ) + "</h3>"); 

        if( l_matrix_query.num_rows() == 0 )
        {
            l_out.println( "<div class=\"no-results-found\">No Records Found</div>");
        }
        else
        {
            int l_num_rows = l_matrix_query.num_rows();
            int l_num_rows_total = l_num_rows + 0; 
            int l_height_max          = 225;
            int l_height_pics_per_row = 25;
            
            int l_height = (l_num_rows_total + 3) * l_height_pics_per_row; //
            if( l_height > l_height_max ) l_height = l_height_max;  //               
            int l_height_bottom = l_height - 2 * l_height_pics_per_row; //

            wds_form l_form_items = new wds_form ( l_out, "main_items", "action_custom_purchase_order_maintenance_page_p.jsp");
            l_form_items.setNet47Compatible( false );

            l_form_items.form_header();

			l_out.println( "<div class=\"fixedHeaderTableOuter\" >" );
			
			l_out.println( "<table cellspacing=\"0\" cellpadding=\"5\" border=\"0\" width=\"100%\">");
			l_out.println( "  <tr>");
			l_out.println( "	<td>");
			l_out.println( "		<table cellspacing=\"0\" cellpadding=\"1\" border=\"0\" width=\"100%\">");
            l_out.println( "			<tr>");
			l_out.println( "				<td width=\"105px\" nowrap class=\"fixedHeaderTitle\">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>");
			l_out.println( "				<td width=\"101px\" nowrap class=\"fixedHeaderTitle\">PO Number</td>");
			l_out.println( "				<td width=\"90px\" nowrap class=\"fixedHeaderTitle\">Status</td>");
			l_out.println( "				<td width=\"190px\" nowrap class=\"fixedHeaderTitle\">Terms</td>");
			l_out.println( "				<td width=\"140px\" nowrap class=\"fixedHeaderTitle\">Buyer</td>");
			l_out.println( "				<td width=\"90px\" nowrap class=\"fixedHeaderTitle\">Job Number</td>");
			l_out.println( "				<td width=\"90px\" nowrap class=\"fixedHeaderTitle\">PO Date</td>");
			l_out.println( "				<td width=\"90px\" nowrap class=\"fixedHeaderTitle\">Due Date</td>");
			l_out.println( "				<td width=\"\" nowrap class=\"fixedHeaderTitle\">Close Date</td>");
            l_out.println( "			</tr>");
			l_out.println( "	   </table>");
			l_out.println( "	</td>");
			l_out.println( "  </tr>");
			l_out.println( "  <tr><td></td></tr>");

			l_out.println( "<tr>");
			l_out.println( "	<td>");
			l_out.println( "	   <div class=\"fixedHeaderInnerframe\">");
			l_out.println( "		 <table cellspacing=\"0\" cellpadding=\"1\" border=\"0\" >");
			//l_out.println( "		   <tr>");
					for( int l_row = 0; l_row < l_num_rows_total; ++l_row)
                    {
                        String l_number        = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 2).getString() : "";
                        String l_status        = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 3).getString() : "";
                        String l_terms         = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 4).getString() : "";
                        String l_buyer         = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 5).getString() : "";
                        String l_jobnumber_id  = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 6).getString() : "";   
                        String l_date          = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 7).getString() : "";
                        String l_duedate       = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 8).getString() : "";
                      //String l_requireddate  = (l_row < l_num_rows) ? l_matrix_query.col( l_row,10).getString() : "";
                        String l_closedate     = (l_row < l_num_rows) ? l_matrix_query.col( l_row, 9).getString() : "";
                        String l_jobnumber     = "";
                        
                        //String l_specific_link = "<a width=\"5\" href=\"action_custom_purchase_order_maintenance_page.jsp?PURCHASE_ORDER_ID=" + ((l_row < l_num_rows) ? l_matrix_query.col( l_row, 0).getString() : "")
                        //                                                                                  + "&ORDER_BY=line_number"      
                        //                                                                                  + "\">Details</a>";
                    
                        wds_hash l_hash = new wds_hash ();
                        l_hash.add( "PURCHASE_ORDER_ID"
                                  , ((l_row < l_num_rows) ? l_matrix_query.col( l_row, 0).getString() : ""));
						l_hash.add( "DC", l_p_dc);
						l_hash.add( "ORDER_BY", "line_number");
                        String l_specific_link = "<a width=\"5\" href=\"action_custom_purchase_order_maintenance_page.jsp"
                                                      + "?I=" + l_hash.encrypt()
                                                      + "\">Details</a>";

                        // --------------------------------------------------------- job_number
                        if( l_row < l_num_rows )
                        {
                            l_sp = new wds_oracle_sp( l_db.get_base_connection()
                                                   , "JOB_NUMBER_API_PKG.GetJobNumber"
                                                   , 4
                                                   );
                            
                                                   l_sp.setString( l_jobnumber_id ); // 1 in_jobnumber_id           
                            int l_iIdxJob_Number = l_sp.setOutString();              // 2 out_jobnumber    
                                l_iIdxCode       = l_sp.setOutInt();                 // 3 
                                l_iIdxMsg        = l_sp.setOutString();              // 4 
                         // if( l_page.isDebug()) l_sp.dump( l_out);
                            l_sp.execute();
                         // if( l_page.isDebug()) l_sp.dump( l_out);
                            
                            l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
                            l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
                            
                         // if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
                            
                            if( l_iSQLCode != 0)
                            {
                                l_sp.closeStmt();    
                                throw new wds_form_exception( "** UNEXPECTED: Proc JOB_NUMBER_API_PKG.GetJobNumber did not return successfully:" + l_iSQLCode + ":" + l_SQLMsg + ")");
                            }
		
                            l_jobnumber = l_sp.getOutString( l_iIdxJob_Number );
                         // if( l_page.isDebug()) l_out.println( "<h3>l_p_job_number: " + l_p_job_number + "</h3>");
                            l_sp.closeStmt();
                        }
                        
                        l_out.println( "<tr>");
                         //                                    wds_element         form           read only       internal name                        required
                         //                                    -----------------   ------         ---------  ---  -----------------------------        ----------------------------------------                                  --------  ----
                            wds_text      l_ge_number        = new wds_text      ( l_form_items , true     , "" , "VNumber"       + "_" + l_row , "" , false , 12           );
                            wds_text      l_ge_status        = new wds_text      ( l_form_items , true     , "" , "VStatus"       + "_" + l_row , "" , false , 10           );
                            wds_text      l_ge_terms         = new wds_text      ( l_form_items , true     , "" , "VTerms"        + "_" + l_row , "" , false , 30           );
                            wds_text      l_ge_buyer         = new wds_text      ( l_form_items , true     , "" , "VBuyer"        + "_" + l_row , "" , false , 20           );
                            wds_text      l_ge_job_number    = new wds_text      ( l_form_items , true     , "" , "VJobNumber"    + "_" + l_row , "" , false , 10           );
                            wds_date      l_ge_date          = new wds_date      ( l_form_items , true     , "" , "VDate"         + "_" + l_row , "" , false                );
                            wds_date      l_ge_due_date      = new wds_date      ( l_form_items , true     , "" , "VDueDate"      + "_" + l_row , "" , false                );
                          //wds_date      l_ge_required_date = new wds_date      ( l_form_items , true     , "" , "VRequiredDate" + "_" + l_row , "" , false                );
                            wds_date      l_ge_close_date    = new wds_date      ( l_form_items , true     , "" , "VCloseDate"    + "_" + l_row , "" , false                );

							l_ge_number       .setVal(l_number       );
							l_ge_status       .setVal(l_status       );
							l_ge_terms        .setVal(l_terms        );
							l_ge_buyer        .setVal(l_buyer        );
							l_ge_job_number   .setVal(l_jobnumber    );
							l_ge_date         .setVal(l_date         );
							l_ge_due_date     .setVal(l_duedate      );
						  //l_ge_required_date.setVal(l_requireddate );
							l_ge_close_date   .setVal(l_closedate    );
                            
						    if( l_status == "" ) l_ge_status.setVal("");
                            else
							{
								for(int i = 0; i < l_status_lov.size(); i++ )
								{
									if( ((wds_ro_pair)l_status_lov.get(i)).first().equals(l_status) )	
						        	{
						        		l_ge_status.setVal(((wds_ro_pair)l_status_lov.get(i)).second());
										break;
									}
								}
							}
                            
						    if( l_terms == "" ) l_ge_terms.setVal("");
                            else
							{
								for(int i = 0; i < l_terms_lov.size(); i++ )
								{
									if( ((wds_ro_pair)l_terms_lov.get(i)).first().equals(l_terms) )	
						        	{
						        		l_ge_terms.setVal(((wds_ro_pair)l_terms_lov.get(i)).second());
										break;
									}
								}
							}
                            
							l_out.println( "<td nowrap width=\"103px\" style=\"font-size:8pt;\">" + l_specific_link +                          "</td>");
							l_out.println( "<td nowrap width=\"99px\" >"); l_ge_number       .render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"88px\" >"); l_ge_status       .render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"180px\" >"); l_ge_terms        .render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"138px\" >"); l_ge_buyer        .render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"88px\" >"); l_ge_job_number   .render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"88px\" >"); l_ge_date         .render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"88px\" >"); l_ge_due_date     .render(); l_out.println( "</td>");
					      //l_out.println( "<td nowrap >"); l_ge_required_date.render(); l_out.println( "</td>");
							l_out.println( "<td nowrap width=\"\" >"); l_ge_close_date   .render(); l_out.println( "</td>");

                        l_out.println( "</tr>");
                    }
//			l_out.println("		   </tr>");
			l_out.println("		 </table>  ");
			l_out.println("	   </div>");
			l_out.println("	  </td>");
			l_out.println("  </tr>");
			l_out.println("</table>");


			
            l_form_items.setSubmitButtonText( "");
  
            l_form_items.form_footer();
            l_form_items.client_js();
            l_form_items.post_form();
        }        
    }    

    //=========================================================================
    // Close the page up
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Close the page up</h3>" );

    l_page.bottom();
    l_out.add_skin( l_page.session());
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
    if( l_db != null)
        l_db.close();
}
%>
