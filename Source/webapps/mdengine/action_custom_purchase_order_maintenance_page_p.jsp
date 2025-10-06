<%@ page import="com.wds.html.*
,com.wds.utils.*                                
,com.wds.xml.*
,com.wds.mde.*
,org.apache.regexp.RE
,java.util.*
,java.io.*" %>
<script >

function DisplayReport( p_url )
{
    dalert( 'Display Report' );	

    var msgWindow = window.open( p_url
                               , '_blank'
                               , 'toolbar=no,width=550,height=350,directories=no,status=no,scrollbars=yes,resizable=yes,menubar=no'
                               );
    msgWindow.focus();
    //location.href = 'action_custom_purchase_order_maintenance_page.jsp?PURCHASE_ORDER_ID=<%= request.getParameter( "PURCHASE_ORDER_ID") %>';
}

</script>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_cust_page    = null;
wds_oracle_sp   l_sp           = null;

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
  
    String l_p_command            = l_page.getParameter( "COMMAND"          );
    String l_p_index              = l_page.getParameter( "INDEX"            );
    
    String l_po_client            = l_page.getParameter( "CLIENT"           );
    String l_po_purchase_order_id = l_page.getParameter( "PURCHASE_ORDER_ID");
    String l_po_buyer             = l_page.getParameter( "BUYER"            ); 
    String l_po_close_date        = l_page.getParameter( "CLOSE_DATE"       ); 
    String l_po_comments          = l_page.getParameter( "COMMENTS"         ); 
    String l_po_dc                = l_page.getParameter( "DC"               ); 
    String l_po_due_date          = l_page.getParameter( "DUE_DATE"         ); 
    String l_po_job_number        = l_page.getParameter( "JOB_NUMBER"       ); 
    String l_po_job_numbers       = l_page.getParameter( "JOB_NUMBERS"      ); 
    String l_po_po_number         = l_page.getParameter( "PO_NUMBER"        ); 
    String l_po_purchase_date     = l_page.getParameter( "PURCHASE_DATE"    ); 
    String l_po_required_date     = l_page.getParameter( "DUE_DATE"         ); 
    String l_po_status            = l_page.getParameter( "STATUS"           ); 
    String l_po_supplier          = l_page.getParameter( "SUPPLIER"         ); 
    String l_po_suppliers         = l_page.getParameter( "SUPPLIERS"        ); 
    String l_po_terms             = l_page.getParameter( "TERMS"            ); 
    String l_po_order_by          = l_page.getParameter( "ORDER_BY"         ); 
    String l_po_report_name       = l_page.getParameter( "REPORT_NAME"      ); 
   
	Vector l_pi_sku = new Vector();
	Vector l_pi_description = new  Vector();
    Vector l_pi_uofm = new  Vector();
    Vector l_pi_uofmqty = new  Vector();
    
	int     l_iSQLCode    = 0;
    String  l_SQLMsg      = "";
	String  action        = "";
    boolean process_items = false;
    
    // Update the Purchase Order

    if( l_p_command.equals("SAVE") )
    {
		l_po_status   = (l_po_purchase_order_id.equals("")? "O" : l_po_status);
		action        = (l_po_purchase_order_id.equals("")? "I" : "U");
        process_items = true;
    }
    
    if( l_p_command.equals("ORDER_BY") )
    {
    	action = "";
        process_items = false;
    }
    
    if( l_p_command.equals("CANCELPO") )
    {
    	action = "X";
        process_items = false;
    }
    
    if( l_p_command.equals("PRINTPO") )
    {
    	action = "";
        process_items = false;

    	l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
        	                   , "PO_API_PKG.print_po"
            		           , 5
                               );
    	
    	                 l_sp.setString( l_po_purchase_order_id ); // 1  in_action          
    	                 l_sp.setString( l_po_report_name);        // 2  in_action          
		int l_iIdxURL  = l_sp.setOutString();                      // 3 out_job_number_id    
		int l_iIdxCode = l_sp.setOutInt();                         // 4 
		int l_iIdxMsg  = l_sp.setOutString();		               // 5 
        if( l_page.isDebug()) l_sp.dump( l_out);
		l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
		
		l_iSQLCode      = l_sp.getOutInt   ( l_iIdxCode);                                                            
		l_SQLMsg        = l_sp.getOutString( l_iIdxMsg ); 
    		
        String l_RetURL = l_sp.getOutString( l_iIdxURL );
      	
		if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
        l_sp.closeStmt();

        if(    (l_RetURL == null)
            || (l_RetURL.equals( "")))
            throw new wds_form_exception( "** UNEXPECTED: Nothing was returned in the URL.");

		if( l_page.isDebug()) l_out.println( "<h2>CP101</h2>");
        //if( l_iSQLCode == 0)
        //{
    		if( l_page.isDebug()) l_out.println( "<h2>CP102</h2>");
                
    		if( l_page.isDebug()) l_out.println( "<h2>CP103</h2>");
			//Added by Shrinivas as per the heat ticket# 169957
    		//String l_url = wds_properties.GetProperties().http_report_base() + l_RetURL;
			String l_url = l_RetURL;
			//Ended by Shrinivas as per the heat ticket# 169957
			
    		if( l_page.isDebug()) l_out.println( "<h2>CP104</h2>");
    		if( l_page.isDebug()) l_out.println( "<h3>l_url: " + l_url + "</h3>");
    		if( l_page.isDebug()) l_out.println( "<h2>CP105</h2>");
        
            l_out.println( "<script language=\"JavaScript\">" );
            l_out.println( "DisplayReport('" + l_url + "');"  );
            l_out.println( "</script>"                        );
        //}
        //else
        //    throw new wds_form_exception( "** UNEXPECTED: Call to PO_API_PKG.print_po fails");
    }
        
    if( !action.equals("") )
    {    
        // --------------------------------------------------------- job_number_id
    	l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
        	                   , "JOB_NUMBER_API_PKG.GetJobNumberId"
            		           , 5
                               );
    	
		                          l_sp.setString( l_po_client     ); // 1 in_client           
		                          l_sp.setString( l_po_job_number ); // 2 in_job_nt           
		int l_iIdxJob_Number_Id = l_sp.setOutString();               // 3 out_job_number_id    
		int l_iIdxCode          = l_sp.setOutInt();                  // 4 
		int l_iIdxMsg           = l_sp.setOutString();		         // 5 
        if( l_page.isDebug()) l_sp.dump( l_out);
		l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
		
		l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
		l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
      	
		if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
		
		String l_po_job_number_id = l_sp.getOutString( l_iIdxJob_Number_Id );
		if( l_page.isDebug()) l_out.println( "<h3>l_po_job_number_id: " + l_po_job_number_id + "</h3>");
        l_sp.closeStmt();
    	
        
        // --------------------------------------------------------- supplier_id
    	l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
        	                   , "BP_API_PKG.GetBusinessPartnerId"
            		           , 5
                               );
    	
		                          l_sp.setString( l_po_client     ); // 1 in_client           
		                          l_sp.setString( l_po_supplier   ); // 2 in_supplier         
		int l_iIdxSupplier_Id   = l_sp.setOutString();               // 3 out_supplier_id         
		    l_iIdxCode          = l_sp.setOutInt();                  // 4 
		    l_iIdxMsg           = l_sp.setOutString();		         // 5 
        if( l_page.isDebug()) l_sp.dump( l_out);
		l_sp.execute();
        if( l_page.isDebug()) l_sp.dump( l_out);
		
		       l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
		       l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
      	
		if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
		
		String l_po_supplier_id = l_sp.getOutString( l_iIdxSupplier_Id );
		if( l_page.isDebug()) l_out.println( "<h3>l_po_supplier_id: " + l_po_supplier_id + "</h3>");
        l_sp.closeStmt();
        
        
        // Get all of the line items and store them into arrays.
        Vector l_pi_action_item = new Vector();
        Vector l_pi_purchase_items_id = new Vector();
        Vector l_pi_line_number = new Vector(); 
        //Vector l_pi_sku = new Vector();
		// Vector l_pi_description = new  Vector();
        Vector l_pi_unit_cost = new Vector();
        Vector l_pi_supplier_part = new Vector();
        Vector l_pi_purchase_qty = new Vector();
        Vector l_pi_total_received = new Vector();
        Vector l_pi_status = new Vector();
        Vector l_pi_update_prev_recv = new Vector();
        String sku = "";
        int index = 0;
        boolean done = false;
    	while( !done )
    	{
    		String pn_line_number = "VLINE_NUMBER_" + index;	
    		String pn_sku         = "VSKU_"         + index;	
    	    
    		if     ( !l_page.parameterExists   ( pn_line_number )           ) done = true;
    	    //else if( !l_page.getParameterString( pn_line_number ).equals("") &&
            //        !l_page.getParameterString( pn_sku         ).equals("") )
			else if(!l_page.getParameterString( pn_sku).equals(""))
    		{
                
    			/*String l_pi_purchase_items_id = l_page.getParameter( "VPURCHASE_ITEMS_ID_" + index );
    			String l_pi_line_number       = l_page.getParameter( "VLINE_NUMBER_"       + index );
    			String l_pi_sku               = l_page.getParameter( "VSKU_"               + index );
    			String l_pi_unit_cost         = l_page.getParameter( "VUNIT_COST_"         + index );
    			String l_pi_supplier_part     = l_page.getParameter( "VSUPPLIER_PART_"     + index );
    			String l_pi_purchase_qty      = l_page.getParameter( "VPURCHASE_QTY_"      + index );
    			String l_pi_total_received    = l_page.getParameter( "VTOTAL_RECEIVED_"    + index );
    			String l_pi_status            = l_page.getParameter( "VSTATUS_"            + index );
    			String l_pi_update_prev_recv  = l_page.getParameter( "VUPDATE_PREV_RECV_"  + index );*/
                
                String action_item = ("".equals(l_page.getParameter( "VPURCHASE_ITEMS_ID_" + index ))? "I" : "U");
    	        
                l_pi_action_item.add(            action_item);
                l_pi_purchase_items_id.add(      l_page.getParameter( "VPURCHASE_ITEMS_ID_" + index ));
                l_pi_line_number.add(            l_page.getParameter( "VLINE_NUMBER_"       + index ));
                l_pi_unit_cost.add(              l_page.getParameter( "VUNIT_COST_"         + index ));
				
				l_pi_description.add(           l_page.getParameter( "VDESCRIPTION_"		+ index ));
				l_pi_uofm.add(					l_page.getParameter( "VUOFM_"				+ index ));
				l_pi_uofmqty.add(				l_page.getParameter( "VUOFM_QTY_"			+ index ));

                l_pi_supplier_part.add(          l_page.getParameter( "VSUPPLIER_PART_"     + index ));
                l_pi_purchase_qty.add(           l_page.getParameter( "VPURCHASE_QTY_"      + index ));
                l_pi_total_received.add(         "I".equals(action_item)? "0" : l_page.getParameter( "VTOTAL_RECEIVED_"    + index ));
                l_pi_status.add(                 l_page.getParameter( "VSTATUS_"            + index ));
                l_pi_update_prev_recv.add(       l_page.getParameter( "VUPDATE_PREV_RECV_"  + index ));
                sku =                            l_page.getParameter( "VSKU_"               + index );
                
                // --------------------------------------------------------- SKU ID
                l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
                                       , "SKU_API_PKG.GetNomenclatureId"
                                       , 5
                                       );
                
                                   l_sp.setString( l_po_client ); // 1 in_job_nt           
                                   l_sp.setString( sku         ); // 2 in_sku           
                int l_iIdxSKU_Id = l_sp.setOutString();           // 3 out_sku              
                l_iIdxCode       = l_sp.setOutInt();              // 4 
                l_iIdxMsg        = l_sp.setOutString();           // 5 
                // if( l_page.isDebug()) l_sp.dump( l_out);
                l_sp.execute();
                // if( l_page.isDebug()) l_sp.dump( l_out);
                
                l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
                l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
                
                // if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
                
                l_pi_sku.add(                    l_sp.getOutString( l_iIdxSKU_Id ));
                //String l_pi_sku_id = l_sp.getOutString( l_iIdxSKU_Id );
                //if( l_page.isDebug()) l_out.println( "<h3>l_pi_sku_id: " + l_pi_sku_id + "</h3>");
                l_sp.closeStmt();
    	        
    	        
    	    }
    	    index++;
        }
			 l_out.println( "<h2> DS1 l_pi_uofmqty.size() " + l_pi_uofmqty.size());

		 for(int i =0 ; i < l_pi_sku.size();i++){
        
        	 if( l_page.isDebug()) 
				 l_out.println( "<h2> DS l_pi_description </h2> " + i + " , " + l_pi_description.get(i) + ", " + l_pi_uofm.get(i) + ", " + l_pi_uofmqty.get(i) );
        	        
        }
		 
        if(l_pi_action_item != null) {
            l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
                                   , "PO_API_PKG.MaintainPOWrapper"
                                   , 29
                                   );
                
                l_sp.setString    ( action                                      ); // 1  in_action          
                l_sp.setString    ( l_po_purchase_order_id                      ); // 2  in_action          
                l_sp.setString    ( l_po_client                                 ); // 3  in_client          
                l_sp.setStringDrop( l_po_dc            , wds_form.f_null_option ); // 4  in_dc              
                l_sp.setString    ( l_po_job_number_id                          ); // 5  in_job_number_id   
                l_sp.setString    ( l_po_po_number                              ); // 6  in_po_number       
                l_sp.setStringDrop( l_po_terms         , wds_form.f_null_option ); // 7  in_po_terms        
                l_sp.setString    ( l_po_buyer                                  ); // 8  in_po_buyer        
                l_sp.setString    ( l_po_status                                 ); // 9  in_po_status       
                l_sp.setString    ( l_po_purchase_date                          ); // 10 in_po_date         
                l_sp.setString    ( l_po_due_date                               ); // 11 in_po_due_date     
                l_sp.setString    ( l_po_close_date                             ); // 12 in_po_close_date   
                l_sp.setString    ( l_po_required_date                          ); // 13 in_po_required_date
                l_sp.setString    ( l_po_supplier_id                            ); // 14 in_po_supplier_id  
                l_sp.setString    ( l_po_comments                               ); // 15 in_comments        
                
                l_sp.setArray     ( l_pi_action_item                            ); // 16 in_pi_action       
                l_sp.setArray     ( l_pi_purchase_items_id                      ); // 17 in_purchase_items_id       
                l_sp.setArray     ( l_pi_line_number                            ); // 18 in_line_number        
                l_sp.setArray     ( l_pi_sku                                    ); // 19 in_sku        
                l_sp.setArray     ( l_pi_unit_cost                              ); // 20 in_unit_cost        
                l_sp.setArray     ( l_pi_supplier_part                          ); // 21 in_supplier_part        
                l_sp.setArray     ( l_pi_purchase_qty                           ); // 22 in_purchased_qty        
                l_sp.setArray     ( l_pi_total_received                         ); // 23 in_total_received_qty        
                l_sp.setArray     ( l_pi_status                                 ); // 24 in_status        
                l_sp.setArray     ( l_pi_update_prev_recv                       ); // 25 in_update_prev_rcvg        
                //l_sp.dump( l_out);
                int     l_pi_id    = l_sp.setOutArray();                           // 26
                int     l_ID       = l_sp.setOutInt();                             // 27
                        l_iIdxCode = l_sp.setOutInt();                             // 28
                        l_iIdxMsg  = l_sp.setOutString();                          // 29
                                                                                                          if( l_page.isDebug()) l_sp.dump( l_out);
            l_sp.execute();
                                                                                                              if( l_page.isDebug()) l_sp.dump( l_out);
            l_iSQLCode             =      l_sp.getOutInt   ( l_iIdxCode );     
            //l_out.println("l_iSQLCode='"+ l_iSQLCode +"'");
            l_SQLMsg               =      l_sp.getOutString( l_iIdxMsg  ); 								  if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
            //l_out.println("l_SQLMsg='"+ l_SQLMsg +"'");
            l_po_purchase_order_id = "" + l_sp.getOutInt   ( l_ID       );
            l_sp.closeStmt();
        }
	}
    
    if( l_p_command.equals("CLOSEPO") )
    {
    	action = "";
        process_items = false;
        
    	boolean done = false;
    	int index = 0;
    	while( !done )
    	{
    		String pn_line_number = "VLINE_NUMBER_" + index;	
    	    String l_closed	= "N";

    		if     ( !l_page.parameterExists   ( pn_line_number )           ) done = true;
    	    else if( !l_page.getParameterString( pn_line_number ).equals(""))                   
    		{
    			String l_pi_purchase_items_id = (l_page.parameterExists( "VPURCHASE_ITEMS_ID_" + index )) ? l_page.getParameterString( "VPURCHASE_ITEMS_ID_" + index ) : "";
        
        		if( !l_pi_purchase_items_id.equals("") )
                {
    				l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
    			    	                   , "PO_API_PKG.ClosePOItem"
    			        	               , 5
    			            	           );
    			
	    			                      l_sp.setString( l_pi_purchase_items_id ); // 1  
    				                      l_sp.setString( l_po_purchase_order_id ); // 2  
    				int    l_iIdxClosed = l_sp.setOutString();                      // 3 
    				int    l_iIdxCode   = l_sp.setOutInt();                         // 4 
    				int    l_iIdxMsg    = l_sp.setOutString();                      // 5 
        																                   if( l_page.isDebug()) l_sp.dump( l_out);
    				l_sp.execute();
        																                   if( l_page.isDebug()) l_sp.dump( l_out);
        		        l_closed     = l_sp.getOutString( l_iIdxClosed );                   if( l_page.isDebug()) l_out.println( "<h3>l_closed "  + l_closed + "</h3>"); 
    			    	l_iSQLCode   = l_sp.getOutInt   ( l_iIdxCode   );                                                            
    			    	l_SQLMsg     = l_sp.getOutString( l_iIdxMsg    );                   if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>"); 
    				l_sp.closeStmt();
        
       				if( l_iSQLCode != 0 ) done = true;
             	}       
        	}

			index++;
        }
    }
    
    if( l_p_command.equals("CLOSEITEM") )
    {
    	action = "";
        process_items = false;
    	        
        String l_pi_purchase_items_id = (l_page.parameterExists( "VPURCHASE_ITEMS_ID_" + l_p_index )) ? l_page.getParameterString( "VPURCHASE_ITEMS_ID_" + l_p_index ) : "";
                
    	l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
    	                       , "PO_API_PKG.ClosePOItem"
    	                       , 5
    	                       );
    	
    	                      l_sp.setString( l_pi_purchase_items_id ); // 1  
    	                      l_sp.setString( l_po_purchase_order_id ); // 2  
    	int    l_iIdxClosed = l_sp.setOutString();                      // 3 
    	int    l_iIdxCode   = l_sp.setOutInt();                         // 4 
    	int    l_iIdxMsg    = l_sp.setOutString();                      // 5 
        														 if( l_page.isDebug()) l_sp.dump( l_out);
    	l_sp.execute();
        														 if( l_page.isDebug()) l_sp.dump( l_out);
        String l_Closed     = l_sp.getOutString( l_iIdxClosed ); if( l_page.isDebug()) l_out.println( "<h3>l_Closed "  + l_Closed + "</h3>"); 
    	       l_iSQLCode   = l_sp.getOutInt   ( l_iIdxCode   );                                                            
    	       l_SQLMsg     = l_sp.getOutString( l_iIdxMsg    ); if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>"); 
    	l_sp.closeStmt();
        
    }
    
    // Update the Purchase Order Items
    
    /*if( process_items && l_iSQLCode == 0 )
    {
    	boolean done = false;
    	int index = 0;
    	while( !done )
    	{
    		String pn_line_number = "VLINE_NUMBER_" + index;	
    		String pn_sku         = "VSKU_"         + index;	
    	    
    		if     ( !l_page.parameterExists   ( pn_line_number )           ) done = true;
    	    else if( !l_page.getParameterString( pn_line_number ).equals("") &&
                     !l_page.getParameterString( pn_sku         ).equals("") )
    		{
    	        
    			String l_pi_purchase_items_id = l_page.getParameter( "VPURCHASE_ITEMS_ID_" + index );
    			String l_pi_line_number       = l_page.getParameter( "VLINE_NUMBER_"       + index );
    			String l_pi_sku               = l_page.getParameter( "VSKU_"               + index );
    			String l_pi_unit_cost         = l_page.getParameter( "VUNIT_COST_"         + index );
    			String l_pi_supplier_part     = l_page.getParameter( "VSUPPLIER_PART_"     + index );
    			String l_pi_purchase_qty      = l_page.getParameter( "VPURCHASE_QTY_"      + index );
    			String l_pi_total_received    = l_page.getParameter( "VTOTAL_RECEIVED_"    + index );
    			String l_pi_status            = l_page.getParameter( "VSTATUS_"            + index );
    			String l_pi_update_prev_recv  = l_page.getParameter( "VUPDATE_PREV_RECV_"  + index );
        
                // --------------------------------------------------------- SKU          
                l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
                                       , "SKU_API_PKG.GetNomenclatureId"
                                       , 5
                                       );
                
                                   l_sp.setString( l_po_client ); // 1 in_job_nt           
                                   l_sp.setString( l_pi_sku    ); // 2 in_job_nt           
                int l_iIdxSKU_Id = l_sp.setOutString();           // 3 out_sku              
                int l_iIdxCode   = l_sp.setOutInt();              // 4 
                int l_iIdxMsg    = l_sp.setOutString();           // 5 
             // if( l_page.isDebug()) l_sp.dump( l_out);
                l_sp.execute();
             // if( l_page.isDebug()) l_sp.dump( l_out);
                
                       l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
                       l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
                
             // if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
                
                String l_pi_sku_id = l_sp.getOutString( l_iIdxSKU_Id );
             // if( l_page.isDebug()) l_out.println( "<h3>l_pi_sku_id: " + l_pi_sku_id + "</h3>");
                l_sp.closeStmt();
    	        
    	        String action_item = (l_pi_purchase_items_id.equals(""))? "I" : "U";
    	        if( action_item.equals("I") )
    	        {
    	        	l_pi_total_received = "0";
    	        }
    	        
    			l_sp = new wds_oracle_sp( l_cust_page.get_base_connection()
    			                       , "PO_API_PKG.MaintainPOItem"
    			                       , 14
    			                       );
    			
    			                 l_sp.setString( action_item            ); // 1  
    			                 l_sp.setString( l_po_purchase_order_id ); // 2  
    			                 l_sp.setString( l_pi_purchase_items_id ); // 3  
    			                 l_sp.setString( l_pi_line_number       ); // 4  
    			                 l_sp.setString( l_pi_sku_id            ); // 5  
    			                 l_sp.setString( l_pi_unit_cost         ); // 6  
    			                 l_sp.setString( l_pi_supplier_part     ); // 7  
    			                 l_sp.setString( l_pi_purchase_qty      ); // 8  
    			                 l_sp.setString( l_pi_total_received    ); // 9  
    			                 l_sp.setString( l_pi_status            ); // 10 
    			                 l_sp.setString( l_pi_update_prev_recv  ); // 11 
    			int l_ID       = l_sp.setOutInt();                         // 12
    			    l_iIdxCode = l_sp.setOutInt();                         // 13
    			    l_iIdxMsg  = l_sp.setOutString();                      // 14
    			                                                                   if( l_page.isDebug()) l_sp.dump( l_out);
    			l_sp.execute();
    			                                                                   if( l_page.isDebug()) l_sp.dump( l_out);
    			l_iSQLCode             =      l_sp.getOutInt   ( l_iIdxCode );                                                            
    			l_SQLMsg               =      l_sp.getOutString( l_iIdxMsg  );     if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>"); 
//  			l_pi_purchase_items_id = "" + l_sp.getOutInt  ( l_ID       );
    	    	
    	    	if( l_iSQLCode != 0 ) done = true;
    	    	l_sp.closeStmt();
    	    }
    	    
    	    index++;
    	}
    }*/

//  l_page.process_error( l_out, l_iSQLCode, l_SQLMsg);

    //=========================================================================
    // Close the page up
    //=========================================================================
    
    if( l_iSQLCode != 0 )
    {
       /*wds_form       l_main_form  = new wds_form( l_out, "main", "action_custom_purchase_order_maintenance_page.jsp");
    
        String parameters = "";    
	    Enumeration l_enum = request.getParameterNames();
	    for(; l_enum.hasMoreElements();)
	    {
	        String l_arg_name  = (String)l_enum.nextElement();
	        String l_arg_value = l_page.getParameterString( l_arg_name );
	
			if( l_arg_value.length() > 0)
	        {
	        	l_main_form.add( new wds_hidden ( l_main_form , l_arg_name , l_arg_value ));
	        }
	    }
        
	    String l_next_page = "action_custom_purchase_order_maintenance_page.jsp?" + parameters; 
        */
        l_out.println( "<div class=\"known-exception-text\">");
        if( l_SQLMsg.indexOf( "|") != -1)
        {
            l_out.println( "<ul>");
            l_out.println( "<li>" + l_SQLMsg + "</li>");
            l_out.println( "</ul>");
            
        }
        else
            l_out.println( l_SQLMsg);
        l_out.println( "</div>");
    	//l_main_form.addButton( "back" , "Back" ,"", "", "processmain(this);");
        //l_main_form.m_table_class = "form-table-hide";
		
		l_out.println("<input type=\"hidden\" name=\"CAME_BACK\" value=\"Y\" />");
		l_out.println("<br><br><input type='button' value='Back' class='form-button' onClick='javascript:history.go( -1);'>");	
        
		//l_main_form.add( new wds_hidden( l_main_form, "CAME_BACK", "Y"));
        //l_main_form.render_all();		
		
    }
    else if( !l_p_command.equals("PRINTPO"))
    {
    	String l_next_page = "action_custom_purchase_order_maintenance_page.jsp?" + "PURCHASE_ORDER_ID=" + l_po_purchase_order_id;
    	wds_html_page.forwardURL( session, request, response, out, l_next_page);
	}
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
//  if( l_sp != null)
//      l_sp.closeStmt();
//  if( l_cust_page != null)
//      l_cust_page.close();
}
%>
