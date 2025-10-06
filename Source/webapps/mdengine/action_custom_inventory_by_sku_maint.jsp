<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*	
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<%
String l_SrchSNPres     = "542";	// WG Presentation ID	   392
String l_SrchSNAid      = "936";	// WG Action ID			   353
int    l_num_rows       = 10;		// Number of rows to display in the grid
int    l_chklist_height = 140;	//
String l_recall_key     = "self";	//
String l_client         = "1";	//														   

wds_xml_properties.initialize( getServletConfig());
mde_skinstream l_out  = new mde_skinstream (out);
mde_screen l_scrn = null;
mde_custom_page l_db = null;

wds_oracle_sp   l_sp1          = null;
wds_oracle_sp   l_sp2          = null;

try
{
	//=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
	    
    //=============================================================================
    // Screen title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">" 
                 + "Inventory By SKU"
                 + "</div>");
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    l_page.addCustomPageBreadCrumbs( l_out, "GMBPUS", "Inventory BY SKU", "action_custom_inventory_by_sku_maint.jsp?x=x");
    
    wds_form l_form = new wds_form ( l_out, "f1", "");
//	l_form.setSubmitButtonText( "Search" );
    l_form.addButton( "submit" ,	"Search", "", "");
    l_form.addButton( "exit"   ,	"Exit",   "", "","location.href = 'action_menu_request.jsp?PRES_ID=0&tr=" + ((new wds_dateobj()).milliseconds()) + "';");
    																		  
    wds_element l_e = null;
    
	// -------------- Search ------------------

	// SKU Number - the only field that can be altered by the user.

	wds_element e = null;

    l_form.add( e = new wds_srch_text( l_form, false, "Item Number", "SKU", "", true, 40, l_SrchSNPres, l_SrchSNAid, "", "") );
//	e.setMoreAttrib(" onblur=\"location.href='?self=Y';\" ");
    e.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");

	// Fields that will load once a SKU has been entered

    l_form.add( new wds_text( l_form, true, "Item Description"   ,  "SKUDescription"    , "",    false,    50   ));
    l_form.add( new wds_text( l_form, true, "Status"             ,  "SKUStatus"         , "",    false,    50   ));
    l_form.add( new wds_text( l_form, true, "Type"               ,  "SKUType"           , "",    false,    50   ));
    l_form.add( new wds_text( l_form, true, "Unit of Measure"    ,  "SKUUnitOfMeasure"  , "",    false,    50   ));
    l_form.add( new wds_text( l_form, true, "Low Water Quantity" ,  "SKULowWaterQuality", "",    false,    50   ));

    l_form.add( new wds_date( l_form, true, "Creation Date"      , "CreationDate"  , "", false ));
    l_form.add( new wds_date( l_form, true, "Next Exp. Rec. Date", "NextExpRecDate", "", false ));
    l_form.add( new wds_date( l_form, true, "Last Rec. Date"     , "LastRecDate"   , "", false ));

	if( !l_page.parameterExists("SKU") || l_page.getParameter("SKU") == "" )
	{
		l_form.render_all();
	}
	else
	{
	    String l_load_fields_sql = " select distinct"
	    						 + "   stock_number"
                                 + " , description"
                                 + " , status"
                                 + " , type"
                                 + " , uofm_description as Unit_Of_Measure"
                                 + " , low_water_point"
                                 + " , to_char(date_created) as date_created"
                                 + " , to_char((select max(next_receiving_date) from gm_vw_invbysku where client = '1' and dc = '1' and stock_number = '" + l_page.getParameter("SKU") + "')) as next_receiving_date"
                                 + " , to_char((select max(last_receiving_date) from gm_vw_invbysku where client = '1' and dc = '1' and stock_number = '" + l_page.getParameter("SKU") + "')) as last_receiving_date"
                                 + " from	gm_vw_invbysku i"
                                 + " where i.client = '1'"
                                 + " and   i.stock_number = '" + l_page.getParameter("SKU") + "'"
//                                 + " and   not i.NEXT_RECEIVING_DATE is null"
//                                 + " and   not i.LAST_RECEIVING_DATE is null"
	    		                 + " Order by stock_number " ;

        if( l_page.isDebug()) l_out.println( "<h4>Fields SQL</h4><pre>" + l_load_fields_sql + "</h4>");

        wds_query l_fields_query = l_db.db().select( l_load_fields_sql);
  	    if( l_page.isDebug()) l_fields_query.dump( l_out);
	
	
	    if( l_fields_query.num_rows() == 0 )
	    {
            l_out.println( "<div class=\"known-exception-text\">"
                         + "No data was found."
                         + "</div>");
        	l_form.render_all();
	    }
	    else	
	    {
	    	l_form.load_values(l_fields_query);
	    
        	l_form.render_all();
	    
            //=================================================================
        	// Show the image
            //=================================================================
            wds_query l_image_results = l_db.db().select( "select a.image_id,a.image_name "
                                                        + "from images a "
                                                        + ", nomenclature b "
                                                        + "where a.nomenclature_id = b.nomenclature_id "
                                                        + "and b.stock_number = '" + l_page.getParameter("SKU") + "' "
                                                        + "and a.valid_flag = 'Y' "
														+ "and a.image_type = 'T'"    // Added by Shrinivas on 06/10/2010 for Heat Ticket # 128243
                                                        );
  	        if( l_page.isDebug()) l_image_results.dump( l_out);
            
                
            if( l_image_results.num_rows() == 1)
            {
            	String l_ext = wds_utils.rightMost( l_image_results.col( 0, 1).getString(), ".");
            	if(    (!l_ext.toUpperCase().equals( "JPG"))
                	&& (!l_ext.toUpperCase().equals( "GIF")))
                	l_out.println( "<h5>Image Name must have GIF or JPG extension.  Right now it's " + l_ext.toUpperCase() + "</h5>");
                else
                	l_out.println( "<img src=\"" + l_page.properties().nomn_upload_url() + "/" + l_image_results.col( 0, 0).getString() + "." + l_ext + "\" border=\"0\"/>");
            }    
            else
                l_out.println( "<h5>No Image Available</h5>");                

            //=================================================================
        	// Load the grid
            //=================================================================
            l_sp1 = new wds_oracle_sp(l_db.get_base_connection(), "inv_api_pkg.inventory_sum",7);
    		l_sp1.setString(l_page.session().getValue("CLIENT" )); //1
    		l_sp1.setString("1"); //2 (DC)
    		l_sp1.setString(l_page.getParameter("SKU")); //3 (SKU)
    		l_sp1.setOutCursor(); //4 cursor
    		l_sp1.setOutCursor(); //5 cursor
	    	l_sp1.setOutInt(); //6 Sql code
			l_sp1.setOutString(); //7 Sql message
    		l_sp1.execute();

			int errorCode = l_sp1.getOutInt(6);
		 	String errorMsg = l_sp1.getOutString(7);
			if(errorCode != 0) 
			{
				throw new Exception(errorMsg);
	 		} 
	 		else 
	 		{
		        wds_query l_sp1_query = l_sp1.getQuery(0,0,4);
		        wds_query l_sp2_query = l_sp1.getQuery(0,0,5);
		        l_sp1.closeStmt();
	       	 	if( l_page.isDebug()) l_out.println( "Executed Procedure: " + l_sp1.exec_str());

		  		if( l_sp1_query.num_rows() == 0)
            	{ if( l_page.isDebug()) l_out.println( "<h2>No Rows Returned</h2>"); }
        		else
        		{    
            		wds_xml_query l_grid_query     = new wds_xml_query( l_sp1_query);  
            		wds_xml_doc   l_grid_query_doc = l_grid_query.get_wds_xml_doc();
	    
		    		Element  l_root          = l_grid_query_doc.getDocumentElement();
	                l_root.setAttribute( "nomn_upload_url", l_page.properties().nomn_upload_url());
		    		NodeList l_root_children = l_root.getChildNodes();
		    		Element  l_columns     	 = (Element)l_root_children.item(0);
		    		NodeList l_columns_list  = l_columns.getChildNodes();
	    
	    			Element l_column = (Element)l_columns_list.item(0); Node l_text = l_column.getFirstChild(); l_text.setNodeValue("Quantity On Hand");
	    		        //l_column = (Element)l_columns_list.item(0);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Quantity On Hand");
	    		        l_column = (Element)l_columns_list.item(1);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Quantity Unshipped");
	    		        l_column = (Element)l_columns_list.item(2);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Quantity Backordered");
	    		        l_column = (Element)l_columns_list.item(3);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Quantity Usage");
   	    		        l_column = (Element)l_columns_list.item(4);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Open Allocation Quantity");
   	    		        l_column = (Element)l_columns_list.item(5);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Net Allocation Quantity");
   	    		        l_column = (Element)l_columns_list.item(6);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Quantity Available To Order");
	    		        l_column = (Element)l_columns_list.item(7);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Last Ship Date");
	    		        //l_column = (Element)l_columns_list.item(7);      l_text = l_column.getFirstChild(); l_text.setNodeValue("Image");
                        //l_column.setAttribute( "widget", "NOMN_IMAGE");
	    
		    		Element l_rows = (Element)l_root_children.item( 1);
		    		l_rows.setAttribute( "startrow", "0");
		    		l_rows.setAttribute( "more", "false" );
	    		
	            	if( l_page.isDebug()) l_grid_query_doc.htmlXmlOut( l_out);
		    
		            String l_tx_xlt = l_page.properties().http_base() + "/xlt/action_custom_inventory_by_sku_maint.xlt";
	        	    if( l_page.isDebug())
	            	{
	                	l_out.println( "<h4>Grid Transformation Stylesheet</h4>");
		                l_out.println( "<pre>" + l_tx_xlt + "</pre><br/>");
	        	    }
		    
	            	l_grid_query_doc.transform( l_tx_xlt, l_out.getWriter());
				}
							
				if( l_sp2_query.num_rows() == 0)
            	{ if( l_page.isDebug()) l_out.println( "<h2>No Rows Returned</h2>"); }
        		else
        		{    
        			l_out.println( "<h5>Breakup By Job</h5>");
            		wds_xml_query l_grid2_query     = new wds_xml_query( l_sp2_query);  
            		wds_xml_doc   l_grid2_query_doc = l_grid2_query.get_wds_xml_doc();
	    
		    		Element  l_root2          = l_grid2_query_doc.getDocumentElement();
	                l_root2.setAttribute( "nomn_upload_url", l_page.properties().nomn_upload_url());
		    		NodeList l_root2_children = l_root2.getChildNodes();
		    		Element  l_columns2     	 = (Element)l_root2_children.item(0);
		    		NodeList l_columns2_list  = l_columns2.getChildNodes();
	    
	    			Element l_column2 = (Element)l_columns2_list.item(0); Node l_text2 = l_column2.getFirstChild(); l_text2.setNodeValue("Job Number");
	    		        l_column2 = (Element)l_columns2_list.item(1);      l_text2 = l_column2.getFirstChild(); l_text2.setNodeValue("Quantity Unshipped");
	    		        l_column2 = (Element)l_columns2_list.item(2);      l_text2 = l_column2.getFirstChild(); l_text2.setNodeValue("Quantity Backordered");
	    		        l_column2 = (Element)l_columns2_list.item(3);      l_text2 = l_column2.getFirstChild(); l_text2.setNodeValue("Quantity Usage");
	    		        l_column2 = (Element)l_columns2_list.item(4);      l_text2 = l_column2.getFirstChild(); l_text2.setNodeValue("Net Allocation Quantity");
	    
		    		Element l_rows2 = (Element)l_root2_children.item( 1);
		    		l_rows2.setAttribute( "startrow", "0");
		    		l_rows2.setAttribute( "more", "false" );
	    		
	            	if( l_page.isDebug()) l_grid2_query_doc.htmlXmlOut( l_out);
		    
		            String l_tx_xlt2 = l_page.properties().http_base() + "/xlt/action_custom_inventory_by_sku_maint_job.xlt";
	        	    if( l_page.isDebug())
	            	{
	                	l_out.println( "<h4>Grid Transformation Stylesheet</h4>");
		                l_out.println( "<pre>" + l_tx_xlt2 + "</pre><br/>");
	        	    }
		    
	            	l_grid2_query_doc.transform( l_tx_xlt2, l_out.getWriter());
				}
				
			}
   		 }
	}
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
	if( l_db != null )
 	   l_db.close();
 	if( l_sp2 != null)
       l_sp2.closeStmt();
    if( l_sp1 != null)
       l_sp1.closeStmt();
}
%>









































																							