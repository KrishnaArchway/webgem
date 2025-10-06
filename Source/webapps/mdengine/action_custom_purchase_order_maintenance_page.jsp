<!--<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd"> -->
<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >

function ProcessDueDate()
{
    dalert( 'ProcessDueDate' );
	
    //p_form = document.f1;
	//if( !p_form[ "DUE_DATE" ].value	== "" )
	//{
    //	dalert( 'ProcessDueDate 1:' + p_form[ "REQUIRED_DATE" ].value);
    //
    //	if( p_form[ "REQUIRED_DATE" ].value == "" )
    //    {
    //		dalert( 'ProcessDueDate 2' );
    //    	p_form[ "REQUIRED_DATE" ].value	 = p_form[ "DUE_DATE" ].value;
    //		dalert( 'ProcessDueDate 3' );
    //    }    
    //}        
}

function ProcessSortBySKU()
{
    dalert( 'ProcessSortBySKU' );

    if( document.pstf1[ "ORDER_BY" ].value == "line_number" )
        document.pstf1[ "ORDER_BY" ].value = "stock_number"
    else      
        document.pstf1[ "ORDER_BY" ].value = "line_number"
}

function ProcessCommand( thecommand )
{																			
    dalert( 'ProcessCommand' );

    document.pstf1[ "COMMAND" ].value = thecommand;
}

function ProcessIndex( theindex )
{
    dalert( 'ProcessIndex' );

    document.pstf1[ "INDEX" ].value = theindex;
}

function ProcessClear( line_number)
{
    dalert( 'ProcessClear' );

    try { if( !document.f2[ "VLINE_NUMBER_" + line_number ].readonly == true ) document.f2[ "VLINE_NUMBER_" + line_number ].value = ""; } catch (e) {}
    try { document.f2[ "VSKU_"            + line_number ].value = ""; } catch (e) {}
    try { document.f2[ "VDESCRIPTION_"    + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VUOFM_"           + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VUOFM_QTY_"       + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VUNIT_COST_"      + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VSUPPLIER_PART_"  + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VPURCHASE_QTY_"   + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VTOTAL_RECEIVED_" + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VSTATUS_"         + line_number ].value = ""; } catch (e) {}                 
    try { document.f2[ "VITEMCOST_"       + line_number ].value = ""; } catch (e) {}                 
}

function ProcessSuppliers( )           
{
    dalert( 'ProcessSuppliers' );
                                          
    p_form = document.f1;
    if( p_form[ "SUPPLIERS" ].value == '<%= wds_form.f_null_option %>' ) p_form[ "SUPPLIER" ].value = "";
    else                                          p_form[ "SUPPLIER" ].value = p_form[ "SUPPLIERS" ].value;
}

function ProcessSupplier( )           
{
    dalert( 'ProcessSupplier' );
                                          
    p_form = document.f1;
    if( p_form[ "SUPPLIER" ].value == "" ) p_form[ "SUPPLIERS" ].value = '<%= wds_form.f_null_option %>';
    else                                   p_form[ "SUPPLIERS" ].value = p_form[ "SUPPLIER" ].value;
}

function ProcessJobNumbers( )           
{
    dalert( 'ProcessNumbers ' );
                                          
    p_form = document.f1;
    if( p_form[ "JOB_NUMBERS" ].value == '<%= wds_form.f_null_option %>' ) p_form[ "JOB_NUMBER" ].value = "";
    else                                            p_form[ "JOB_NUMBER" ].value = p_form[ "JOB_NUMBERS" ].value;
}

function ProcessJobNumber( )           
{
    dalert( 'ProcessJobNumber ' );
                                          
    p_form = document.f1;
    if( p_form[ "JOB_NUMBER" ].value == "" ) p_form[ "JOB_NUMBERS" ].value = '<%= wds_form.f_null_option %>';
    else                                     p_form[ "JOB_NUMBERS" ].value = p_form[ "JOB_NUMBER" ].value;
}

function formatAsMoney( money )
{
    money -= 0;
    
    money  = (Math.round(money * 100000))/100000;
    return   (money == Math.floor(money)) ? money + '.0000' : ( ( money * 10 == Math.floor(money * 10 )) ? money + '0' : money );
}

function ProcessItemCost( line_number )
{
	dalert( 'ProcessTotalCost ' + line_number );	
    
    var n1 = 0;
    var n2 = 0;
    var n3 = 0;
    
    try { n1 = parseFloat(document.f2[ "VUNIT_COST_"    + line_number ].value);	} catch (e)	{ n1 = 0; }
    try { n2 = parseFloat(document.f2[ "VPURCHASE_QTY_" + line_number ].value);	} catch (e)	{ n1 = 0; }
    
    try 
    { 
        n3 = n1 * n2;              				      		                  
		if( isNaN(n3) ) document.f2[ "VITEMCOST_" + line_number ].value = "0.00";
        else			document.f2[ "VITEMCOST_" + line_number ].value = formatAsMoney(n3);
    } 
    catch (e) 
    {}
    
    var t = parseFloat("0.00");
    
    try
    {
    	var i = 0;
    	while (true)
        {
            var n = parseFloat(document.f2[ "VITEMCOST_" + i ].value);
            if( isNaN(n) ) break;
    		t += n;
            i++;
    	}
    }
    catch (e)
    {}
    
    try
    {
    	document.f2[ "VITOTAL" ].value = formatAsMoney(t);
    }
    catch (e)
    {}    
}

function ProcessUnitCost( line_number )
{
	dalert( 'ProcessUnitCost ' + line_number );	
    
    var n1 = 0;
    try { n1 = parseFloat(document.f2[ "VUNIT_COST_"  + line_number ].value);	} catch (e) { n1 = 0; }
    try { document.f2[ "VUNIT_COST_" + line_number ].value = formatAsMoney(n1); } catch (e) {}
    ProcessItemCost( line_number );
    
    if( (document.pstf2[ "VTOTAL_RECEIVED_" + line_number ].value != "0") && 
        (document.pstf2[ "VPURCHASE_ITEMS_ID_" + line_number ].value != "" ) )
    {
    	if( confirm("There are some previous receivings for this SKU and PO.  Do you want to update unit cost for them?") ) 
        	document.pstf2[ "VUPDATE_PREV_RECV_" + line_number ].value	= "Y";
        else    							  
        	document.pstf2[ "VUPDATE_PREV_RECV_" + line_number ].value	= "N";
    }        
}

function ProcessSKU( line_number, l_p_client )
{
	// This is added on 02 April 2014 - removed hard coded value client=34 
    var l_url = 'action_custom_purchase_order_maintenance_page_item_load.jsp?'
    		  +'&CLIENT=' + l_p_client
              + '&SEARCH=P'
              + '&SKU=' + escape( document.f2[ "VSKU_" + line_number ].value)
              + '&ROW=' + line_number
              ;
	dalert( 'Openning up ' + l_url);
    var msgWindow = window.open( l_url
                               , "_blank"
                               , "toolbar=no,width=550,height=350,directories=no,status=no,scrollbars=yes,resizable=yes,menubar=no"
                               );
	dalert( 'Window Opened');

    msgWindow.focus();
}

function ProcessPurchaseQty( line_number )
{
	dalert( 'ProcessPurchaseQty ' + line_number );	
    ProcessItemCost( line_number );
}

var submitPressed = false;
function disableSubmit() 
{
    if(submitPressed == true) 
	{
        return false;
    } 
	else 
	{
        submitPressed = true;
        return true;
    }
}
</script>
<%
//=================================================================================   
// WebGEM Purchase Order Maintenance Screen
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
mde_skinstream  l_out = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db  = null;
wds_oracle_sp   l_sp  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================

    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    l_out.println( "<style type=\"text/css\">");
    l_out.println( ".read-only-value");
    l_out.println( ", .ro-value");
    l_out.println( ", input");
    l_out.println( "{");
    l_out.println( "	font-weight:                normal;");
    l_out.println( "	font-size:                  8pt;");
    l_out.println( "	padding:                    0px 3px 0px 3px;");
    l_out.println( "}");
  //l_out.println( ".ro-value");
  //l_out.println( "{");
  //l_out.println( "	font-weight:                normal;");
  //l_out.println( "}");
    l_out.println( "</style>");

    //=============================================================================
    // Set input parameters
    //=============================================================================
    l_page.Debug( "Set Input Parameters" );

    String l_p_client            = (l_page.parameterExists( "CLIENT"            )) ? l_page.getParameterString( "CLIENT"           ) : "";
    String l_p_purchase_order_id = (l_page.parameterExists( "PURCHASE_ORDER_ID" )) ? l_page.getParameterString( "PURCHASE_ORDER_ID") : "";
    String l_p_order_by          = (l_page.parameterExists( "ORDER_BY"          )) ? l_page.getParameterString( "ORDER_BY"         ) : "line_number";
    String l_p_command           = (l_page.parameterExists( "COMMAND"           )) ? l_page.getParameterString( "COMMAND"          ) : "";
    String l_p_sku               = (l_page.parameterExists( "SKU"               )) ? l_page.getParameterString( "SKU"              ) : "";
    
    String l_p_buyer             = (l_page.parameterExists( "BUYER"             )) ? l_page.getParameterString( "BUYER"            ) : "";
    String l_p_close_date        = (l_page.parameterExists( "CLOSE_DATE"        )) ? l_page.getParameterString( "CLOSE_DATE"       ) : "";
    String l_p_comments          = (l_page.parameterExists( "COMMENTS"          )) ? l_page.getParameterString( "COMMENTS"         ) : "";
    String l_p_dc                = (l_page.parameterExists( "DC"                )) ? l_page.getParameterString( "DC"               ) : "";
    String l_p_due_date          = (l_page.parameterExists( "DUE_DATE"          )) ? l_page.getParameterString( "DUE_DATE"         ) : "";
    String l_p_job_number        = (l_page.parameterExists( "JOB_NUMBER"        )) ? l_page.getParameterString( "JOB_NUMBER"       ) : "";
    String l_p_job_number_id     = (l_page.parameterExists( "JOB_NUMBER_ID"     )) ? l_page.getParameterString( "JOB_NUMBER_ID"    ) : "";
    String l_p_job_numbers       = (l_page.parameterExists( "JOB_NUMBERS"       )) ? l_page.getParameterString( "JOB_NUMBERS"      ) : "";
    String l_p_po_number         = (l_page.parameterExists( "PO_NUMBER"         )) ? l_page.getParameterString( "PO_NUMBER"        ) : "";
    String l_p_purchase_date     = (l_page.parameterExists( "PURCHASE_DATE"     )) ? l_page.getParameterString( "PURCHASE_DATE"    ) : "";
    String l_p_required_date     = (l_page.parameterExists( "REQUIRED_DATE"     )) ? l_page.getParameterString( "REQUIRED_DATE"    ) : "";
    String l_p_status            = (l_page.parameterExists( "STATUS"            )) ? l_page.getParameterString( "STATUS"           ) : "";
    String l_p_supplier_id       = (l_page.parameterExists( "SUPPLIER_ID"       )) ? l_page.getParameterString( "SUPPLIER_ID"      ) : "";
    String l_p_supplier          = (l_page.parameterExists( "SUPPLIER"          )) ? l_page.getParameterString( "SUPPLIER"         ) : "";
    String l_p_suppliers         = (l_page.parameterExists( "SUPPLIERS"         )) ? l_page.getParameterString( "SUPPLIERS"        ) : "";
    String l_p_terms             = (l_page.parameterExists( "TERMS"             )) ? l_page.getParameterString( "TERMS"            ) : "";
	String l_p_report_name       = "";
    
    // Client ---------------------------------------------------
    l_page.Debug( "(1) l_p_client = " + l_p_client ); 
	if( l_p_client.equals("") )
    { 
        l_p_client = l_page.session().getValue( "CLIENT" ); 
    }
    l_page.Debug( "(2) l_p_client = " + l_p_client ); 
    
    // Terms ----------------------------------------------------
    if( l_p_purchase_order_id.equals("") && (l_p_terms.equals("") || l_p_terms.equals( wds_form.f_null_option)) ) 
    {
    	l_sp = new wds_oracle_sp( l_db.get_base_connection()
         	                    , "PO_API_PKG.GetClientPOTerms"
             		            , 4
                                );
    
		                  l_sp.setString( l_p_client ); // 1 in_job_nt           
		int l_iIdxTerms = l_sp.setOutString();          // 2 out_job_number_id    
		int l_iIdxCode  = l_sp.setOutInt();             // 3 
		int l_iIdxMsg   = l_sp.setOutString();		    // 4 
        if( l_page.isDebug()) l_sp.dump( l_out);
		l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
		
		int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
		String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );	 
		
		l_p_terms = (l_sp.getOutString( l_iIdxTerms ) == null) ? "" : l_sp.getOutString( l_iIdxTerms ); 
            l_page.Debug( "l_p_terms: " + l_p_terms );
        l_sp.closeStmt();
    }
    
    if( !l_p_purchase_order_id.equals("") ) 
    {
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "PO_API_PKG.GetPurchaseOrder"
                               , 17
                               );
                                         l_sp.setString( l_p_purchase_order_id ); //  1     
        int l_iIdx_client              = l_sp.setOutString();                     //  2
        int l_iIdx_po_number           = l_sp.setOutString();                     //  3
        int l_iIdx_po_terms            = l_sp.setOutString();                     //  4
        int l_iIdx_po_buyer            = l_sp.setOutString();                     //  5
        int l_iIdx_status              = l_sp.setOutString();                     //  6
        int l_iIdx_business_partner_id = l_sp.setOutString();                     //  7
        int l_iIdx_job_number_id       = l_sp.setOutString();                     //  8
        int l_iIdx_po_date             = l_sp.setOutString();                     //  9
        int l_iIdx_po_due_date         = l_sp.setOutString();                     // 10
        int l_iIdx_po_required_date    = l_sp.setOutString();                     // 11
        int l_iIdx_po_close_date       = l_sp.setOutString();                     // 12
        int l_iIdx_comments            = l_sp.setOutString();                     // 13
		int l_iIdx_PoType			   = l_sp.setOutString();                     // 14	
        int l_iIdx_found               = l_sp.setOutString();                     // 15
        int l_iIdxCode                 = l_sp.setOutInt   ();                     // 16
        int l_iIdxMsg                  = l_sp.setOutString();                     // 17
        l_sp.execute();
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 

        l_page.Debug( "SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );

        String l_found = l_sp.getOutString( l_iIdx_found ); l_page.Debug( "l_found: " + l_found );
        
        if( l_found.equals( "Y" ) )
        {
            l_p_buyer         = l_sp.getOutString( l_iIdx_po_buyer            ); l_page.Debug( "l_p_buyer         = " + l_p_buyer         );
            l_p_client        = l_sp.getOutString( l_iIdx_client              ); l_page.Debug( "l_p_client        = " + l_p_client        );
            l_p_close_date    = l_sp.getOutString( l_iIdx_po_close_date       ); l_page.Debug( "l_p_close_date    = " + l_p_close_date    );
            l_p_comments      = l_sp.getOutString( l_iIdx_comments            ); l_page.Debug( "l_p_comments      = " + l_p_comments      );
            l_p_due_date      = l_sp.getOutString( l_iIdx_po_due_date         ); l_page.Debug( "l_p_due_date      = " + l_p_due_date      );
            l_p_job_number_id = l_sp.getOutString( l_iIdx_job_number_id       ); l_page.Debug( "l_p_job_number    = " + l_p_job_number    );
            l_p_po_number     = l_sp.getOutString( l_iIdx_po_number           ); l_page.Debug( "l_p_po_number     = " + l_p_po_number     );
            l_p_purchase_date = l_sp.getOutString( l_iIdx_po_date             ); l_page.Debug( "l_p_purchase_date = " + l_p_purchase_date );
            l_p_required_date = l_sp.getOutString( l_iIdx_po_required_date    ); l_page.Debug( "l_p_required_date = " + l_p_required_date );
            l_p_status        = l_sp.getOutString( l_iIdx_status              ); l_page.Debug( "l_p_status        = " + l_p_status        );
            l_p_supplier_id   = l_sp.getOutString( l_iIdx_business_partner_id ); l_page.Debug( "l_p_supplier      = " + l_p_supplier      );
            l_p_terms         = l_sp.getOutString( l_iIdx_po_terms            ); l_page.Debug( "l_p_terms         = " + l_p_terms         );
            
            l_p_buyer         = (l_p_buyer         != null) ? l_p_buyer         : "";
            l_p_client        = (l_p_client        != null) ? l_p_client        : "";
            l_p_close_date    = (l_p_close_date    != null) ? l_p_close_date    : "";
            l_p_comments      = (l_p_comments      != null) ? l_p_comments      : "";
            l_p_dc            = (l_p_dc            != null) ? l_p_dc            : "";
            l_p_due_date      = (l_p_due_date      != null) ? l_p_due_date      : "";
            l_p_job_number    = (l_p_job_number    != null) ? l_p_job_number    : "";
            l_p_po_number     = (l_p_po_number     != null) ? l_p_po_number     : "";
            l_p_purchase_date = (l_p_purchase_date != null) ? l_p_purchase_date : "";
            l_p_required_date = (l_p_required_date != null) ? l_p_required_date : "";
            l_p_status        = (l_p_status        != null) ? l_p_status        : "";
            l_p_supplier      = (l_p_supplier      != null) ? l_p_supplier      : "";
            l_p_terms         = (l_p_terms         != null) ? l_p_terms         : "";
    	
            // --------------------------------------------------------- job_number
			  l_page.Debug( "11111 " + l_p_client );
    	    l_sp = new wds_oracle_sp( l_db.get_base_connection()
            	                   , "JOB_NUMBER_API_PKG.GetJobNumber"
                		           , 4
                                   );
    	    
		                           l_sp.setString( l_p_job_number_id ); // 1 in_job_nt           
		    int l_iIdxJob_Number = l_sp.setOutString();                 // 2 out_job_number_id    
		        l_iIdxCode       = l_sp.setOutInt();                    // 3 
		        l_iIdxMsg        = l_sp.setOutString();		            // 4 
            if( l_page.isDebug()) l_sp.dump( l_out);
		    l_sp.execute();
			 l_page.Debug( "11111222 " + l_p_client );
            if( l_page.isDebug()) l_sp.dump( l_out);
		    
		    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
		    l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
		    
		    l_p_job_number = l_sp.getOutString( l_iIdxJob_Number );	l_page.Debug( "l_p_job_number: " + l_p_job_number );
            l_sp.closeStmt();
    	    
            // --------------------------------------------------------- supplier
    	    l_sp = new wds_oracle_sp( l_db.get_base_connection()
            	                   , "BP_API_PKG.GetBusinessPartner"
                		           , 4
                                   );
    	    
		                              l_sp.setString( l_p_supplier_id ); // 1 in_supplier         
		    int l_iIdxSupplier      = l_sp.setOutString();               // 2 out_supplier_id         
		        l_iIdxCode          = l_sp.setOutInt();                  // 3 
		        l_iIdxMsg           = l_sp.setOutString();		         // 4 
            if( l_page.isDebug()) l_sp.dump( l_out);
		    l_sp.execute();
            if( l_page.isDebug()) l_sp.dump( l_out);
		    
		    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
		    l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
		    
		    l_p_supplier = l_sp.getOutString( l_iIdxSupplier );	l_page.Debug( "l_p_supplier: " + l_p_supplier );
            l_sp.closeStmt();
    	    
            // --------------------------------------------------------- Report Name
    	    l_sp = new wds_oracle_sp( l_db.get_base_connection()
            	                   , "PO_API_PKG.GetPOReportName"
                		           , 4
                                   );
    	    
		                           l_sp.setString( l_p_client ); // 1 in_supplier         
		    int l_iIdxReportName = l_sp.setOutString();          // 2 out_report_name
		        l_iIdxCode       = l_sp.setOutInt();             // 3 
		        l_iIdxMsg        = l_sp.setOutString();		     // 4 
            if( l_page.isDebug()) l_sp.dump( l_out);
		    l_sp.execute();
            if( l_page.isDebug()) l_sp.dump( l_out);
		    
		    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
		    l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
		    
		    l_p_report_name = l_sp.getOutString( l_iIdxReportName ); l_page.Debug( "l_p_report_name: " + l_p_report_name );
			// This is added on 02 April 2014 - We are unable to retrive the l_p_report_name from data base
			if(l_p_report_name==null){
			
			l_p_report_name="";

			} // End
            l_sp.closeStmt();
        }
    }
    
    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");

    String l_screen_title = "Purchase Order / Purchase Items Maintenance Screen";

    l_out.println( "<div class=\"screen-description\">" + l_screen_title + "</div>");
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");

    l_page.addCustomPageBreadCrumbs( l_out
                                   , "PO_Maint"
                                   , l_screen_title
                                   , "action_custom_purchase_order_maintenance_page.jsp?x=x"
//                                 + "?PARTNER_ID=" + l_partner_id
                                   );
                                                            
    //============================================================================= 
    // Initialize the vectors
    //=============================================================================
    l_page.Debug( "Initialize the vectors" );
    
    Vector l_sort_type = new Vector ();
    l_sort_type.add( new wds_ro_pair ("S", "SKU"        ));
    l_sort_type.add( new wds_ro_pair ("L", "Line Number"));
    
    Vector l_client_lov          = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "wg_common_lov_pkg.client_lov"                ); // if( l_page.isDebug()) l_page.dump( l_out, "Clients"   , l_client_lov );
    Vector l_dc_lov              = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "wg_common_lov_pkg.dc_lov"       , l_p_client );    if( l_page.isDebug()) l_page.dump( l_out, "DC"        , l_dc_lov     );
    Vector l_terms_lov           = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "PO_API_PKG.po_terms_lov"                          ); // if( l_page.isDebug()) l_page.dump( l_out, "Terms"     , l_terms_lov  );
    Vector l_status_lov          = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "PO_API_PKG.po_status_lov"                         ); // if( l_page.isDebug()) l_page.dump( l_out, "Status"    , l_status_lov );
    Vector l_supplier_lov        = new Vector();
    Vector l_job_number_lov      = new Vector();
    Vector l_supplier_id_lov     = new Vector();
    Vector l_job_number_id_lov   = new Vector();
    Vector l_sku_description_lov = new Vector();
    Vector l_sku_uofm_lov        = new Vector();
    Vector l_sku_uofm_qty_lov    = new Vector();

	String l_create_po_number_yn   = "N";
    String l_create_po_line_num_yn = "N";
    int    l_out_err_code          = 0;
    String l_out_err_mesg          = "";
    
    if( l_p_client != "" )
    {
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                                , "PO_API_PKG.GetClientPOFlags"
                                , 5 
                                );
                                           l_sp.setString( l_p_client ); //  1     
        int l_iIdx_create_po_number_yn   = l_sp.setOutString();          //  2
        int l_iIdx_create_po_line_num_yn = l_sp.setOutString();          //  3
        int l_iIdx_out_err_code          = l_sp.setOutString();          //  4
        int l_iIdx_out_err_mesg          = l_sp.setOutString();          //  5
        l_sp.execute();
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdx_out_err_code );                                                            
        String l_SQLMsg   = l_sp.getOutString( l_iIdx_out_err_mesg ); 
        l_page.Debug( "SQL returned: " + l_iSQLCode + " " + l_SQLMsg );
        
        l_create_po_number_yn   = l_sp.getOutString( l_iIdx_create_po_number_yn   ); if( l_page.isDebug()) l_out.println( "<h3>l_create_po_number_yn: "   + l_create_po_number_yn   + "</h3>");
        l_create_po_line_num_yn = l_sp.getOutString( l_iIdx_create_po_line_num_yn ); if( l_page.isDebug()) l_out.println( "<h3>l_create_po_line_num_yn: " + l_create_po_line_num_yn + "</h3>");

		  
		  
    }
    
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
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "(supplier_lov) SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
        
        wds_query l_matrix_query_supplier_sel = l_sp.getQuery();
//      if( l_page.isDebug()) l_matrix_query_supplier_sel.dump( l_out);
        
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
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "wg_common_lov_pkg.open_jobs_lov"
                               , 4
                               );
        
                         l_sp.setString( l_p_client   ); // 1     
                         l_sp.setOutCursor();            // 2
        int l_iIdxCode = l_sp.setOutInt();               // 3
        int l_iIdxMsg  = l_sp.setOutString();            // 4
        l_sp.execute();
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "(open_jobs) SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
        
        wds_query l_matrix_query_job_number_sel = l_sp.getQuery();
        
//      if( l_page.isDebug()) l_matrix_query_job_number_sel.dump( l_out);
        
        for(int l_row = 0; l_row < l_matrix_query_job_number_sel.num_rows(); l_row++ )
        {
            l_job_number_lov.add( new wds_ro_pair ( l_matrix_query_job_number_sel.col( l_row, 0).getString()
                                                  , l_matrix_query_job_number_sel.col( l_row, 0).getString()
                                                  + " - "
                                                  + l_matrix_query_job_number_sel.col( l_row, 1).getString()
                                                  )
                                );
        }   
        
        if( l_p_job_number.equals("") )
        	if(	l_matrix_query_job_number_sel.num_rows() == 1 )
        		l_p_job_number = l_matrix_query_job_number_sel.col( 0, 0).getString();
        
//      if( l_page.isDebug()) l_page.dump( l_out, "Job Numbers" , l_job_number_lov  );
        l_sp.closeStmt();
    }
    
//  --- SKU -------------------------------------------------------------------------------------------
//  open p_return for            
//  select stock_number, 
//         description,
//         unit_of_measure,          
//         uofm_quantity, 
//         unit_cost untcst,
//         unit_cost nuntcst,
//         nomenclature_id, 
//         status
//  from nomenclature 
//  where client = p_client
//  and  type in ('A','C') -- Preassembled Kit, Component
//  order by 1;    
//  ------------------------------------
    wds_query l_matrix_query_sku_sel = null;
    if( l_p_client != "" )
    {
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "PO_API_PKG.po_SKU_lov"
                               , 4
                               );
        
                         l_sp.setString( l_p_client   ); // 1     
                         l_sp.setOutCursor();            // 2
        int l_iIdxCode = l_sp.setOutInt();               // 3
        int l_iIdxMsg  = l_sp.setOutString();            // 4
        l_sp.execute();
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); l_page.Debug( "(sku_lov) SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
        
        l_matrix_query_sku_sel = l_sp.getQuery();
//      if( l_page.isDebug()) l_matrix_query_sku_sel.dump( l_out);
        
        l_sp.closeStmt();
    }

    //=====================================================================
    // Create the form
    //=====================================================================
   
                     
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_purchase_order_maintenance_page_p.jsp");
    wds_form       l_main_form  = l_multi_form.main_form();
    wds_form       l_form       = l_multi_form.push_form( "f1" );
     if( l_page.isDebug()) l_out.println( "<h3>Create the form1</h3>");         
    l_main_form .setNet47Compatible( false );
    l_form      .setNet47Compatible( false );
    
    String l_onChange = "onChange=\"dalert('x1'); "
                      + "document.body.style.cursor = 'wait'; "
                      + "document.f1.submit(); dalert('x3');\""
                      ;
      
    boolean l_read_only           = ( l_p_status.equals("O") || l_p_status.equals("") ) ? false : true;
    boolean l_read_only_po_number = ( l_create_po_number_yn.equals("Y")               ) ? true  : l_read_only;
    
    wds_element l_e_client        = null; l_multi_form.add( l_e_client        = new wds_sel_query ( l_form, l_read_only           , "Client"        , "CLIENT"        , l_p_client         , true , l_client_lov        )); 
    wds_element l_e_dc            = null; l_multi_form.add( l_e_dc            = new wds_sel_query ( l_form, l_read_only           , "DC"            , "DC"            , l_p_dc             , true , l_dc_lov            )); 
            
	wds_element l_e_po_number     = null; l_multi_form.add( l_e_po_number     = new wds_text      ( l_form, l_read_only_po_number , "PO Number"     , "PO_NUMBER"     , l_p_po_number      , true               , 30    )); 
    wds_element l_e_terms         = null; l_multi_form.add( l_e_terms         = new wds_sel_query ( l_form, l_read_only           , "Terms"         , "TERMS"         , l_p_terms          , true,  l_terms_lov         )); 
    wds_element l_e_buyer         = null; l_multi_form.add( l_e_buyer         = new wds_text      ( l_form, l_read_only           , "Buyer"         , "BUYER"         , l_p_buyer          , false              , 30    )); 
    wds_element l_e_status        = null; l_multi_form.add( l_e_status        = new wds_sel_query ( l_form, true                  , "Status"        , "STATUS"        , l_p_status         , false, l_status_lov        )); 
    wds_element l_e_supplier      = null; l_multi_form.add( l_e_supplier      = new wds_text      ( l_form, l_read_only           , "Supplier"      , "SUPPLIER"      , l_p_supplier       , true               , 20    )); 
    wds_element l_e_suppliers     = null; l_multi_form.add( l_e_suppliers     = new wds_sel_query ( l_form, l_read_only           , ""              , "SUPPLIERS"     , l_p_supplier       , false, l_supplier_lov      )); 
    wds_element l_e_job_number    = null; l_multi_form.add( l_e_job_number    = new wds_text      ( l_form, l_read_only           , "Job Number"    , "JOB_NUMBER"    , l_p_job_number     , true               , 20    )); 
    wds_element l_e_job_numbers   = null; l_multi_form.add( l_e_job_numbers   = new wds_sel_query ( l_form, l_read_only           , ""              , "JOB_NUMBERS"   , l_p_job_number     , false, l_job_number_lov    )); 
    wds_element l_e_purchase_date = null; l_multi_form.add( l_e_purchase_date = new wds_date      ( l_form, l_read_only           , "Purchase Date" , "PURCHASE_DATE" , l_p_purchase_date  , true                       )); 
    wds_element l_e_due_date      = null; l_multi_form.add( l_e_due_date      = new wds_date      ( l_form, l_read_only           , "Due Date"      , "DUE_DATE"      , l_p_due_date       , true                       )); 
  //wds_element l_e_required_date = null; l_multi_form.add( l_e_required_date = new wds_date      ( l_form, l_read_only           , "Required Date" , "REQUIRED_DATE" , l_p_required_date  , true                       )); 
    wds_element l_e_close_date    = null; l_multi_form.add( l_e_close_date    = new wds_date      ( l_form, true                  , "Close Date"    , "CLOSE_DATE"    , l_p_close_date     , false                      )); 
    wds_element l_e_comments      = null; l_multi_form.add( l_e_comments      = new wds_textarea  ( l_form, l_read_only           , "Comments"      , "COMMENTS"      , l_p_comments       , false, 1000 , 3, 180, "Soft" )); 
                                          l_multi_form.add(                     new wds_frm_txt   ( l_form, "" ,"wds-frm-txt-normal" ));                
										  

 
    l_multi_form.add( new wds_hidden ( l_form , "PURCHASE_ORDER_ID" , l_p_purchase_order_id ));
    l_multi_form.add( new wds_hidden ( l_form , "COMMAND"           , l_p_command           ));
    l_multi_form.add( new wds_hidden ( l_form , "ORDER_BY"          , l_p_order_by          ));
    l_multi_form.add( new wds_hidden ( l_form , "INDEX"             , "0"                   ));
    l_multi_form.add( new wds_hidden ( l_form , "SKU"               , l_p_sku               ));
    l_multi_form.add( new wds_hidden ( l_form , "REPORT_NAME"       , l_p_report_name       ));

    l_e_client       .setMoreAttrib( l_onChange);
    l_e_terms        .setAppend();
    l_e_buyer        .setAppend();
    l_e_suppliers    .setAppend();
    l_e_job_numbers  .setAppend();
    l_e_due_date     .setAppend();
    l_e_due_date     .setMoreAttrib( " onBlur=\"ProcessDueDate();\" " );
  //l_e_required_date.setAppend();
    l_e_close_date   .setAppend();
    l_e_suppliers    .setMoreAttrib( " onClick=\"ProcessSuppliers();\" " );
    l_e_supplier     .setMoreAttrib( " onBlur=\"ProcessSupplier();\" " );
    l_e_job_numbers  .setMoreAttrib( " onClick=\"ProcessJobNumbers();\" " );              
    l_e_job_number   .setMoreAttrib( " onBlur=\"ProcessJobNumber();\" " );
        
    if( l_page.parameterExists( "self"))
        l_form.load_request( request);
        
    l_multi_form.render_all();

    //=====================================================================         
    // Load the matrix of values...
    //=====================================================================        
    l_page.Debug( "Load the matrix of values..." );    

   	l_page.Debug( "CLIENT_SEARCH = " + l_page.session().getValue( "CLIENT_SEARCH" ) ); 

   	l_out.println( "<div id=\"container\" >" );
    wds_form l_form2 = l_multi_form.push_form( "f2");
    l_form2.setNet47Compatible( false );
    l_multi_form.add( new wds_hidden ( l_form , "V_SKU"             , l_p_sku               ));

    {    
        wds_query l_matrix_query = null;
        int l_num_rows = 0;

        if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");    
        if( !l_p_purchase_order_id.equals("") )
        {
            if( l_page.isDebug()) l_out.println( "<h4>CP2</h4>");    
           	l_page.Debug( "l_p_purchase_order_id is not null"); 
            l_sp = new wds_oracle_sp( l_db.get_base_connection()
                                   , "PO_API_PKG.GetPurchaseItems"
                                   , 5 
                                   );
            
                             l_sp.setString    ( l_p_purchase_order_id ); // 1           
                             l_sp.setString    ( l_p_order_by          ); // 2           
                             l_sp.setOutCursor();                         // 3
            int l_iIdxCode = l_sp.setOutInt();                            // 4
            int l_iIdxMsg  = l_sp.setOutString();                         // 5
                                                                                 if( l_page.isDebug()) l_sp.dump( l_out);
            l_sp.execute();                                                      if( l_page.isDebug()) l_sp.dump( l_out);
            int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                          
            String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg );                  l_page.Debug( "SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
            l_matrix_query = l_sp.getQuery();                                    l_page.Debug( "num rows = " + l_matrix_query.num_rows() );
            l_num_rows = l_matrix_query.num_rows();                              if( l_page.isDebug()) l_matrix_query.dump( l_out );
            l_sp.closeStmt();
        }
        
        if( l_page.isDebug()) l_out.println( "<h4>CP3</h4>");    
        int l_line_number_max = 0;
        if( l_num_rows > 0 )
        {
            if( l_page.isDebug()) l_out.println( "<h4>CP4 l_num_rows </h4>" + l_num_rows );    
        	for( int i=0; i<l_num_rows; i++ )
            {
            	int n = Integer.parseInt(l_matrix_query.col( i, 1).getString());
				 //if( l_page.isDebug()) l_out.println( "<h4>CP4.1</h4>" + Integer.parseInt(l_matrix_query.col( i, 1).getString()));    
            	if( n > l_line_number_max )
                	l_line_number_max = n;
        	}
        }
        
        int l_num_rows_total = l_num_rows;
        if( !l_read_only )
            l_num_rows_total += 50;

    	int l_height_max          = 525;
		int l_height_pics_per_row = 25;
		
        if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");    
		int l_height = (l_num_rows_total + 3) * l_height_pics_per_row;	    //
		if( l_height > l_height_max ) l_height = l_height_max;	    //
		int l_height_bottom = l_height - 2 * l_height_pics_per_row;	//
            
        if( l_page.isDebug()) l_out.println( "<h4>CP6</h4>");    
        l_out.println("<form action=\"none\" name=\"f2\" method=\"POST\" horizontal-align=\"left\">");

    	/*l_out.println( "<div class=\"fixedHeaderTableOuter\" >" );
    	l_out.println( "<div class=\"fixedHeaderTableContainer\" >" );
    	l_out.println( "<div class=\"fixedHeaderInnerframe\">" );
        
        l_out.println( "<table cellspacing=\"0\">");
            l_out.println( "<thead>");
                l_out.println( "<tr>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Line #\" type=\"text\" size=\"8\"  ></td>");
					l_out.println( "<td class=\"fixedHeaderTitleTDSKU\" ><input  class=\"fixedHeaderTitle\" value=\"SKU\" type=\"text\" size=\"18\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Description\" type=\"text\" size=\"41\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"U of M\" type=\"text\" size=\"11\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"U of M Qty\" type=\"text\" size=\"10\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Unit Cost\" type=\"text\" size=\"9\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Supplier Part #\" type=\"text\" size=\"19\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Purchase Qty\" type=\"text\" size=\"9\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Total Received\" type=\"text\" size=\"11\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\"Status\" type=\"text\" size=\"2\" ></td>");
					if( l_create_po_number_yn.equals("Y") ) 
					{ 
						l_out.println( "<td align=\"left\"><input class=\"fixedHeaderTitle\" value=\"Extended Amount\" type=\"text\" size=\"18\" ></td>");	
					}
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\" \" type=\"text\" size=\"3\" ></td>");
					l_out.println( "<td><input class=\"fixedHeaderTitle\" value=\" \" type=\"text\" size=\"3\" ></td>");

                l_out.println( "</tr>");                 
            l_out.println( "</thead>");
            */

		//l_create_po_number_yn = "Y";
		if( l_create_po_number_yn.equals("N"))
		{
			l_out.println("<div class=\"fixedHeaderTableOuterMainPage\" style=\"width:1230px\">");
			l_out.println("<table cellspacing=\"0\" cellpadding=\"0\" border=\"0\" width=\"100%\">");
			  l_out.println("<tr>");
				l_out.println("<td>");
					l_out.println("<table cellspacing=\"0\" cellpadding=\"1\" border=\"0\" width=\"100%\">");
						l_out.println("<tr>");
							l_out.println("<td width=\"60px\" class=\"fixedHeaderTitle\">Line #</td>");
							l_out.println("<td width=\"160px\" class=\"fixedHeaderTitle\">SKU</td>");
							l_out.println("<td width=\"240px\" class=\"fixedHeaderTitle\">Description</td>");
							l_out.println("<td width=\"73px\" class=\"fixedHeaderTitle\">U of M</td>");
							l_out.println("<td width=\"70px\" class=\"fixedHeaderTitle\">U of M Qty</td>");
							l_out.println("<td width=\"90px\" class=\"fixedHeaderTitle\">Unit Cost</td>");
							l_out.println("<td width=\"135px\" class=\"fixedHeaderTitle\">Supplier Part #</td>");
							l_out.println("<td width=\"80px\" class=\"fixedHeaderTitle\">Purchase Qty</td>");
							l_out.println("<td width=\"100px\" class=\"fixedHeaderTitle\">Total Received</td>");
							l_out.println("<td width=\"70px\" class=\"fixedHeaderTitle\">Status</td>");
							l_out.println("<td width=\"0px\" class=\"fixedHeaderTitle\"></td>");
							l_out.println("<td width=\"10\" class=\"fixedHeaderTitle\"></td>");
						l_out.println("</tr>");
				   l_out.println("</table>");
				l_out.println("</td>");
			  l_out.println("</tr>");
			  l_out.println("<tr>");
			l_out.println("		<td><br></td>");
			l_out.println("</tr>	");
		}
		else
		{
			l_out.println("<div class=\"fixedHeaderTableOuterMainPage\" style=\"width:1330px\">");
			l_out.println("<table cellspacing=\"0\" cellpadding=\"0\" border=\"0\" width=\"100%\">");
			  l_out.println("<tr>");
				l_out.println("<td>");
					l_out.println("<table cellspacing=\"0\" cellpadding=\"1\" border=\"0\" width=\"100%\">");
						l_out.println("<tr>");
							l_out.println("<td width=\"60px\" class=\"fixedHeaderTitle\">Line #</td>");
							l_out.println("<td width=\"160px\" class=\"fixedHeaderTitle\">SKU</td>");
							l_out.println("<td width=\"240px\" class=\"fixedHeaderTitle\">Description</td>");
							l_out.println("<td width=\"70px\" class=\"fixedHeaderTitle\">U of M</td>");
							l_out.println("<td width=\"73px\" class=\"fixedHeaderTitle\">U of M Qty</td>");
							l_out.println("<td width=\"75px\" class=\"fixedHeaderTitle\">Unit Cost</td>");
							l_out.println("<td width=\"135px\" class=\"fixedHeaderTitle\">Supplier Part #</td>");
							l_out.println("<td width=\"80px\" class=\"fixedHeaderTitle\">Purchase Qty</td>");
							l_out.println("<td width=\"100px\" class=\"fixedHeaderTitle\">Total Received</td>");
							l_out.println("<td width=\"65px\" class=\"fixedHeaderTitle\">Status</td>");
							l_out.println("<td width=\"110px\" class=\"fixedHeaderTitle\">Extended Amount</td>");							
							l_out.println("<td width=\"0px\" class=\"fixedHeaderTitle\"></td>");
							l_out.println("<td width=\"10\" class=\"fixedHeaderTitle\"></td>");
						l_out.println("</tr>");
				   l_out.println("</table>");
				l_out.println("</td>");
			  l_out.println("</tr>");
			  l_out.println("<tr>");
			l_out.println("		<td><br></td>");
			l_out.println("</tr>	");
		}



			l_out.println( "<tr>");
			l_out.println( "	<td>");
			l_out.println( "	   <div class=\"fixedHeaderInnerframe\">");
			l_out.println( "		 <table cellspacing=\"0\" cellpadding=\"1\" border=\"0\" >");
            
            String l_total = "" ;//+ l_total_cost;
            wds_element l_12 = new wds_money( l_form2 , true, "" , "VITOTAL" , "" + l_total , false , 10 );
            
			//l_out.println( "<tbody>");

			float l_total_cost = 0f;

            for( int l_row = 0; l_row < l_num_rows_total; ++l_row)
            {
                String l_link     = "";
                boolean read_only = false;
                
                // pi.purchase_items_id         -- 0
                // pi.line_number               -- 1
                // pi.nomenclature_id           -- 2 SKU 
                // no.description               -- 3
                // no.unit_of_measure           -- 4
                // no.uofm_quantity             -- 5     
                // pi.unit_cost                 -- 6    
                // pi.supplier_stock_number     -- 7
                // pi.purchased_qty             -- 8    
                // pi.total_received_qty        -- 9 
                // pi.status                    -- 10
                
                String l_pi_status           = "";
                String l_pi_sku              = "";
                String l_pi_description      = "";
                String l_pi_u_of_m           = "";
                String l_pi_u_of_m_qty       = "";
                String l_pi_unit_cost        = "";
                String l_pi_supplier_part    = "";
                String l_pi_purchase_qty     = "";
                String l_pi_total_received   = "";
                String l_pi_update_prev_recv = "N";
                
				//l_page.Debug( " CP6.1  l_row " + l_row + " l_num_rows " + l_num_rows );

                if( l_row >= l_num_rows ) 
                {
					//l_page.Debug( " CP6.2 Inside If  ");
                    l_link = "<input class=\"form-button\" width=\"280\" type=\"button\" name=\"clear\" value=\"Clear Item\" onClick=\"ProcessClear(" + l_row + ");\" >";

                	l_pi_sku              = l_page.getParameter( "VSKU_"               + l_row );  //l_page.Debug( "l_pi_sku              = " + l_pi_sku              );
                	l_pi_description      = l_page.getParameter( "VDESCRIPTION_"       + l_row );  //l_page.Debug( "l_pi_description      = " + l_pi_description      );
                    l_pi_u_of_m           = l_page.getParameter( "VUOFM_"              + l_row ); // l_page.Debug( "l_pi_u_of_m           = " + l_pi_u_of_m           );
                    l_pi_u_of_m_qty       = l_page.getParameter( "VUOFMQTY_"           + l_row ); // l_page.Debug( "l_pi_u_of_m_qty       = " + l_pi_u_of_m_qty       );
                    l_pi_unit_cost        = l_page.getParameter( "VUNIT_COST_"         + l_row ); // l_page.Debug( "l_pi_unit_cost        = " + l_pi_unit_cost        );
                    l_pi_supplier_part    = l_page.getParameter( "VSUPPLIER_PART_"     + l_row );  //l_page.Debug( "l_pi_supplier_part    = " + l_pi_supplier_part    );
                    l_pi_purchase_qty     = l_page.getParameter( "VPURCHASE_QTY_"      + l_row ); //l_page.Debug( "l_pi_purchase_qty     = " + l_pi_purchase_qty     );
                    l_pi_update_prev_recv = l_page.getParameter( "VUPDATE_PREV_RECV_"  + l_row );  //l_page.Debug( "l_pi_update_prev_recv = " + l_pi_update_prev_recv );
                    
        			l_line_number_max++;
                }
                else
                {	
						 //l_page.Debug( " CP6.3 Inside else  ");
                           l_pi_status         = l_matrix_query.col( l_row,10).getString(); 
                           l_pi_unit_cost      = l_matrix_query.col( l_row, 6).getString(); 
                           l_pi_purchase_qty   = l_matrix_query.col( l_row, 8).getString(); 
                           l_pi_total_received = l_matrix_query.col( l_row, 9).getString(); 
                    String l_pi_sku_id         = l_matrix_query.col( l_row, 2).getString(); 
        
                    // --------------------------------------------------------- SKU          
                    l_sp = new wds_oracle_sp( l_db.get_base_connection()
                                           , "SKU_API_PKG.GetNomenclature"
                                           , 4
                                           );
                    
                                     l_sp.setString( l_pi_sku_id ); // 1 in_job_nt           
                    int l_iIdxSKU  = l_sp.setOutString();           // 2 out_sku              
                    int l_iIdxCode = l_sp.setOutInt();              // 3 
                    int l_iIdxMsg  = l_sp.setOutString();           // 4 
                 // if( l_page.isDebug()) l_sp.dump( l_out);
                    l_sp.execute();
                 // if( l_page.isDebug()) l_sp.dump( l_out);
                    
                    int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
                    String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg );  //l_page.Debug( " - SKU_API_PKG.GetNomenclature -SQL Returns: - (" + l_iSQLCode + ":" + l_SQLMsg + ")" );
                    
                    l_pi_sku = l_sp.getOutString( l_iIdxSKU );
                 // l_page.Debug( "l_pi_sku: " + l_pi_sku );
                    l_sp.closeStmt();
                
                    if( l_pi_status.equals("O") )
                    {
                        String msg = "";
                        
                        int i_pi_purchase_qty   = Integer.parseInt( l_pi_purchase_qty   );
                        int i_pi_total_received = Integer.parseInt( l_pi_total_received );
                        
                        if( ( i_pi_purchase_qty > i_pi_total_received ) &&
                            ( i_pi_total_received != 0                ) )
                        {    
                            msg = "Quantity purchased for stock # " + l_pi_sku + " was " + l_pi_purchase_qty + ". Quantity received was " + l_pi_total_received + ". Do you still want to close this item?";
                        }    
                        else
                        {
                            msg = "Are you sure you want to close item " + l_pi_sku + "?";
                        }    
                            
                        String script_close_item = "if(confirm('" + msg + "')) {ProcessCommand( 'CLOSEITEM' ); ProcessIndex( " + l_row + " ); processmain(this);}";
                        l_link = "<input class=\"form-button\" width=\"280\" type=\"button\" name=\"close\" value=\"Close Item\" onClick=\"" + script_close_item + "\" >";
                    }    
                }
                
                boolean l_read_only_row             = ( l_pi_status.equals("") || l_pi_status.equals("O") ) ? l_read_only : true; 
                boolean l_read_only_row_po_line_num = ( l_create_po_line_num_yn.equals("Y")               ) ? true        : l_read_only_row;

                String  l_item_cost = "";

                if( l_create_po_number_yn.equals("Y") && ( !l_pi_unit_cost.equals("") ) )
                {
                	try
                	{
               			float l_unit_cost     = 0.0f;
                		float l_purchased_qty = 0.0f;
                	 									
                		try	{ l_unit_cost     = Float.valueOf(l_pi_unit_cost   .trim()).floatValue(); } catch (NumberFormatException nfe) { l_unit_cost     = 0f; }
               			try { l_purchased_qty = Float.valueOf(l_pi_purchase_qty.trim()).floatValue(); } catch (NumberFormatException nfe) { l_purchased_qty = 0f; }
                		
                		float l_item_cost_f = l_unit_cost * l_purchased_qty;
                		l_total_cost += l_item_cost_f;
                		
           	    	    l_item_cost = "" + l_item_cost_f; 
                	}
                	finally {}
                }
                    
                wds_element l_ge_item_cost = null;
                
                if( l_row < l_num_rows )			   
                {
                	int v_query_index = -1;
                	for( int r=0; r < l_matrix_query_sku_sel.num_rows(); r++ )
                	{
                		if( l_matrix_query_sku_sel.col(r,0).getString().equals(l_pi_sku) )
						{	
                    		v_query_index = r;
                        	break;
                    	}    
                	}
                    	
//              	l_page.Debug( "v_query_index: " + v_query_index );
                
                	l_pi_description = l_matrix_query_sku_sel.col(v_query_index,1).getString();
                	l_pi_u_of_m      = l_matrix_query_sku_sel.col(v_query_index,2).getString();
                	l_pi_u_of_m_qty  = l_matrix_query_sku_sel.col(v_query_index,3).getString();
                    
                }
                
                String l_sku_search_url	= "action_custom_purchase_order_maintenance_page_item_search.jsp"
                                        + "?CLIENT=" + l_p_client 
                                        + "&";
                
                String l_cur_line_number = (l_row <  l_num_rows ) ? l_matrix_query.col( l_row, 1).getString() : "";
                       l_cur_line_number = (l_row >= l_num_rows && l_create_po_number_yn.equals("Y")) ? "" + l_line_number_max                    : "" + l_cur_line_number;
                
                // wds_element             form      read only      internal name                           value                                                                   required  size
                // -----------------       -------   --------- ---  ----------------------------------      ---------------------------------------------------------------------   --------  ----
				
				 //l_page.Debug( " CP6.33  " + l_read_only_row_po_line_num + ", " + l_read_only_row);
				  

				  wds_element l_ge_purchase_items_id = new wds_hidden         ( l_form2 ,                                    "VPURCHASE_ITEMS_ID" + "_" + l_row , ""                                   );                              
				  wds_element l_ge_line_number       = new wds_text           ( l_form2 , l_read_only_row_po_line_num , "" , "VLINE_NUMBER"       + "_" + l_row , "" , false   , 3                     );
				  
				  //======================================================================================
				  // DAE: 3/6/2996: Please Dont change this back.  This is the way it is supposed to be...
				  //======================================================================================
				  boolean l_bReadOnlySKU = ( l_page.parameterExists( "CAME_BACK")
										   ? false
										   : ( l_pi_sku.equals( "") 
											 ? false 
											 : true
											 )
										   )
										 ;
				  wds_element l_ge_sku               = new wds_srch_text_spec ( l_form2 , l_bReadOnlySKU              , "" , "VSKU"               + "_" + l_row , "" , false   , 14 , "", "" , "V" , "SKU", l_sku_search_url, true, 0); // 716 1211
				  //======================================================================================
				  
				  wds_element l_ge_description       = new wds_text           ( l_form2 , true                        , "" , "VDESCRIPTION"       + "_" + l_row , "" , false   , 40                    );
				  wds_element l_ge_u_of_m            = new wds_text           ( l_form2 , true                        , "" , "VUOFM"              + "_" + l_row , "" , false   , 6                     );
				  wds_element l_ge_u_of_m_qty        = new wds_text           ( l_form2 , true                        , "" , "VUOFM_QTY"          + "_" + l_row , "" , false   , 6                     );
				  wds_element l_ge_unit_cost         = new wds_text           ( l_form2 , l_read_only_row             , "" , "VUNIT_COST"         + "_" + l_row , "" , false   , 9                     );
				  wds_element l_ge_supplier_part     = new wds_text           ( l_form2 , l_read_only_row             , "" , "VSUPPLIER_PART"     + "_" + l_row , "" , false   , 20                    );
				  wds_element l_ge_purchase_qty      = new wds_text           ( l_form2 , l_read_only_row             , "" , "VPURCHASE_QTY"      + "_" + l_row , "" , false   , 6                     );
				  wds_element l_ge_total_received    = new wds_text           ( l_form2 , true                        , "" , "VTOTAL_RECEIVED"    + "_" + l_row , "" , false   , 6                     );
				  wds_element l_ge_status            = new wds_sel_query      ( l_form2 , true                        , "" , "VSTATUS"            + "_" + l_row , "" , false   , l_status_lov          );
				  if( l_create_po_number_yn.equals("Y") ) 
				  {             
					  l_ge_item_cost =  new wds_money( l_form2 , true , "" , "VITEMCOST"+ "_" + l_row , "" , false, 10); 
				  }

				  wds_element l_ge_client            = new wds_hidden         ( l_form2 ,                                    "CLIENT"             + "_" + l_row , ""                                   );                              
				  wds_element l_ge_update_prev_recv  = new wds_hidden         ( l_form2 ,                                    "VUPDATE_PREV_RECV"  + "_" + l_row , ""                                   );                              

				  l_ge_sku         .setMoreAttrib( "onChange=\"ProcessSKU("           + l_row + "," + l_p_client + ");\" " );
				  l_ge_unit_cost   .setMoreAttrib( "onChange=\"ProcessUnitCost("    + l_row + ");\" " );
				  l_ge_purchase_qty.setMoreAttrib( "onChange=\"ProcessPurchaseQty(" + l_row + ");\" " );
				  
				  l_ge_purchase_items_id.setVal( (l_row < l_num_rows) ? l_matrix_query.col( l_row, 0).getString() : "" );
				  l_ge_line_number      .setVal(  l_cur_line_number                                                    );
				  l_ge_sku              .setVal( (l_row < l_num_rows) ? l_pi_sku                                  : l_pi_sku            );
				  l_ge_description      .setVal( (l_row < l_num_rows) ? l_pi_description                          : l_pi_description    );
				  l_ge_u_of_m           .setVal( (l_row < l_num_rows) ? l_pi_u_of_m                               : l_pi_u_of_m         );
				  l_ge_u_of_m_qty       .setVal( (l_row < l_num_rows) ? l_pi_u_of_m_qty                           : l_pi_u_of_m_qty     );
				  l_ge_unit_cost        .setVal( (l_row < l_num_rows) ? l_matrix_query.col( l_row, 6).getString() : l_pi_unit_cost      );
				  l_ge_supplier_part    .setVal( (l_row < l_num_rows) ? l_matrix_query.col( l_row, 7).getString() : l_pi_supplier_part  );
				  l_ge_purchase_qty     .setVal( (l_row < l_num_rows) ? l_matrix_query.col( l_row, 8).getString() : l_pi_purchase_qty   );
				  l_ge_total_received   .setVal( (l_row < l_num_rows) ? l_matrix_query.col( l_row, 9).getString() : l_pi_total_received );
				  l_ge_status           .setVal( (l_row < l_num_rows) ? l_matrix_query.col( l_row,10).getString() : l_pi_status         );
					

					// l_page.Debug( " l_pi_sku "  + l_pi_sku + " l_pi_description " + l_pi_description + " l_matrix_query.col( l_row, 6).getString() " + l_matrix_query.col( l_row, 6).getString() + "  l_matrix_query.col( l_row, 7).getString() " +  l_matrix_query.col( l_row, 7).getString()   );


				  if( l_create_po_number_yn.equals("Y") ) 
				  { 
					l_ge_item_cost.setVal( (l_row < l_num_rows) ? l_item_cost:l_item_cost); 
				  }

				  l_ge_client.setVal( (l_row < l_num_rows) ? l_p_client: "" );
				  l_ge_update_prev_recv .setVal( (l_row < l_num_rows) ? l_pi_update_prev_recv: "" );
			  
				  l_multi_form.add( l_ge_purchase_items_id );
				  l_multi_form.add( l_ge_line_number       );
				  l_multi_form.add( l_ge_sku               );
				  l_multi_form.add( l_ge_description       );
				  l_multi_form.add( l_ge_u_of_m            );
				  l_multi_form.add( l_ge_u_of_m_qty        );
				  l_multi_form.add( l_ge_unit_cost         );
				  l_multi_form.add( l_ge_supplier_part     );
				  l_multi_form.add( l_ge_purchase_qty      );
				  l_multi_form.add( l_ge_total_received    );
				  l_multi_form.add( l_ge_status            );
				  if( l_create_po_number_yn.equals("Y")) 
				  {  
					  l_multi_form.add( l_ge_item_cost); 
				  }
				  l_multi_form.add( l_ge_client            );
				  l_multi_form.add( l_ge_update_prev_recv  );
				
				if(l_create_po_number_yn.equals("N") ) 
				{
					l_out.println( "<tr>");
					  l_out.println( "<td  width=\"60px\">"); l_ge_line_number.render(); l_out.println( "</td>");	  // 1
					  l_out.println( "<td width=\"160px\" nowrap=\"nowrap\">");l_ge_sku.render();l_out.println( "</td>"); // 2
					  l_out.println( "<td width=\"230px\">"); l_ge_description.render(); l_out.println( "</td>");	  // 3
					  l_out.println( "<td width=\"70px\">"); l_ge_u_of_m.render(); l_out.println( "</td>");	  // 4
					  l_out.println( "<td width=\"60px\">"); l_ge_u_of_m_qty.render(); l_out.println( "</td>");	  // 5
					  l_out.println( "<td width=\"70px\">"); l_ge_unit_cost.render(); l_out.println( "</td>");	  // 6
					  l_out.println( "<td width=\"120px\">"); l_ge_supplier_part.render(); l_out.println( "</td>");	  // 7
					  l_out.println( "<td width=\"99px\">"); l_ge_purchase_qty.render(); l_out.println( "</td>");	  // 8
					  l_out.println( "<td width=\"140px\">"); l_ge_total_received.render(); l_out.println( "</td>");	  // 9
					  l_out.println( "<td width=\"90px\">"); l_ge_status.render(); l_out.println("</td>");    // 10					  
					  l_out.println( "<td width=\"0px\">"); l_ge_client.render(); l_out.println( l_link ); l_out.println( "</td>"); // 11
					  l_out.println( "<td width=\"\">"); l_ge_update_prev_recv.render(); l_out.println( "</td>");	  // 12
					  
					l_out.println( "</tr>");	
				}
				else
				{
					l_out.println( "<tr>");
					  l_out.println( "<td  width=\"60px\">"); l_ge_line_number.render(); l_out.println( "</td>");	  // 1
					  l_out.println( "<td width=\"160px\" nowrap=\"nowrap\">");l_ge_sku.render();l_out.println( "</td>"); // 2
					  l_out.println( "<td width=\"230px\">"); l_ge_description.render(); l_out.println( "</td>");	  // 3
					  l_out.println( "<td width=\"70px\">"); l_ge_u_of_m.render(); l_out.println( "</td>");	  // 4
					  l_out.println( "<td width=\"60px\">"); l_ge_u_of_m_qty.render(); l_out.println( "</td>");	  // 5
					  l_out.println( "<td width=\"70px\">"); l_ge_unit_cost.render(); l_out.println( "</td>");	  // 6
					  l_out.println( "<td width=\"120px\">"); l_ge_supplier_part.render(); l_out.println( "</td>");	  // 7
					  l_out.println( "<td width=\"99px\">"); l_ge_purchase_qty.render(); l_out.println( "</td>");	  // 8
					  l_out.println( "<td width=\"140px\">"); l_ge_total_received.render(); l_out.println( "</td>");	  // 9
					  l_out.println( "<td width=\"90px\">"); l_ge_status.render(); l_out.println( "</td>");    // 10
					  l_out.println( "<td width=\"90px\">"); l_ge_item_cost.render(); l_out.println( "</td>");	//11					
					  l_out.println( "<td width=\"0px\">" ); l_ge_client.render(); l_out.println( l_link ); l_out.println( "</td>");	  // 12
					  l_out.println( "<td width=\"\">"); l_ge_update_prev_recv.render(); l_out.println( "</td>");	  // 13					  
					l_out.println( "</tr>");	
				}
	}					
	
			l_12.setVal( "" + l_total_cost );
						
			//l_out.println( "</tbody>");
	
			l_out.println( "<tfoot>");
					l_out.println( "<tr>");
						l_out.println( "<td >");                l_out.println( "</td>");	// 2
						l_out.println( "<td >");                l_out.println( "</td>");	// 3
						l_out.println( "<td >");                l_out.println( "</td>");	// 4
						l_out.println( "<td >");                l_out.println( "</td>");	// 5
						l_out.println( "<td >");                l_out.println( "</td>");	// 6
						l_out.println( "<td >");                l_out.println( "</td>");	// 7
						l_out.println( "<td >");                l_out.println( "</td>");	// 8
						l_out.println( "<td >");                l_out.println( "</td>");	// 9
						l_out.println( "<td >");                l_out.println( "</td>");	// 10
						if( l_create_po_number_yn.equals("Y") )	
						{ 
							l_out.println( "<td >" + "Grand Total" +               "</td>"); // 11
						}
						else 
						{ 
							l_out.println( "<td >");                l_out.println( "</td>"); // 11
						}
						if( l_create_po_number_yn.equals("Y") ) 
						{ 
							l_out.println( "<td >"); l_12.render(); l_out.println( "</td>"); // 12 total cost
						}
						
						l_out.println( "<td >");                l_out.println( "</td>");	// 13
						l_out.println( "<td >");                l_out.println( "</td>");	// 13
					l_out.println( "</tr>");
            l_out.println( "</tfoot>");
                
        l_out.println( "</table>");
        l_out.println( "</div>");
        l_out.println( "</td>");
        l_out.println( "</tr>");
        l_out.println( "</table>");
        l_out.println( "</div>");
        l_out.println( "</form>");
        l_out.println( "</div>");
    }

    l_form2.client_js();
    l_form2.post_form();
    
    //=====================================================================
    // Add the Buttons
    //=====================================================================
    l_page.Debug( "Add the Buttons" );
                     
    l_main_form.addButton( "back", "Back", "", "", "history.go( -1);");
    
    if( !l_p_purchase_order_id.equals("") )
    {
        String script_sort_by_sku = "{ProcessSortBySKU(); ProcessCommand( 'ORDER_BY' ); processmain(this);}";
      //String script_print_po    = "if(confirm('Are you sure you want to print this PO?')) {ProcessCommand( 'PRINTPO' );  processmain(this);}";

      //String script_print_po    = "ProcessCommand( 'PRINTPO' );  processmain(this);";
        
        wds_hash l_hash = new wds_hash ();
        l_hash.add( "PURCHASE_ORDER_ID", l_p_purchase_order_id);
        l_hash.add( "REPORT_NAME",       l_p_report_name);
      //String script_print_po = "openWindow( 'action_custom_purchase_order_maintenance_popup.jsp?I=" + l_hash.encrypt() + "');";
        String script_print_po = "location.href = 'action_custom_purchase_order_maintenance_popup.jsp?I=" + l_hash.encrypt() + "';";
    
        if( l_p_order_by.equals("line_number") ) l_main_form.addButton( "sort", "Sort By SKU"         ,"", "", script_sort_by_sku);
        else                                     l_main_form.addButton( "sort", "Sort By Line Number" ,"", "", script_sort_by_sku);

        if( !l_p_report_name.equals("") )
    		l_main_form.addButton( "print_po", "Print PO", "", "", script_print_po );
    }

    if( l_p_status.equals("O") )
    {
        String script_cancel_po = "if(confirm('Are you sure you want to cancel this PO?')) {ProcessCommand( 'CANCELPO' ); processmain(this);}";
        String script_close_po  = "if(confirm('Are you sure you want to close this PO?'))  {ProcessCommand( 'CLOSEPO' );  processmain(this);}";
    
        l_main_form.addButton( "close_po"  , "Close PO"    ,"", "", script_close_po );
        l_main_form.addButton( "cancel_po" , "Cancel PO"   ,"", "", script_cancel_po);
    }    
    
    if( l_p_status.equals("O") || l_p_purchase_order_id.equals("") )
    {
//        l_main_form.addButton( "save" , "Save" ,"", "", "if(disableSubmit()) { ProcessCommand( 'SAVE' ); processmain(this); }");
		l_main_form.addButton( "save" , "Save" ,"", "", "if(disableSubmit()) { ProcessCommand( 'SAVE' ); if(processmain(this)==false) submitPressed = false; }");     
    }

    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.Debug( "Close the page up" );
    
    l_multi_form.setExtraJS();
    l_main_form.form_buttons();
    l_main_form.client_js();
    l_main_form.post_form();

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
