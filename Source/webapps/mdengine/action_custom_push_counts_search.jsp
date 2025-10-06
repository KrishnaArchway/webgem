<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
String l_client         = "1";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_screen      l_scrn = null;
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    
    wds_form l_form = new wds_form (l_out, "f1", "action_custom_push_counts_search_p.jsp");
    String l_job = null;
    // l_job = l_page.getParameterString( "IM_PUSH_REQUEST_ID");
    // FOR TESTING
    l_job = "6";
    // ********end testing*************
    String l_push_descr = l_db.db().selectValueString("SELECT push_description "
                                                    + " FROM  im_push_requests "
                                                    + " WHERE im_push_request_id = " + l_job);
    
    l_form.add( new wds_text( l_form, true, "Job name", "job_description", l_push_descr, true, 40));
    l_form.addButton( "save", "Save", "need page action here", "");
    l_form.addButton( "back", "Back", "#", "");
    l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));
    //l_form.useLinks();

    //l_form.setStackButtons( true);
    l_form.render_all();
    //=========================================================================
    // now that form is done must get grids
    //=========================================================================
    wds_oracle_sp l_sp_header = new wds_oracle_sp (l_db.get_base_connection() //l_sb is the custom page
                                                  , "frmGMPushOrders.GET_SHIP_TO_COUNT_HEADERS" // name of procedure
                                                  , 4 // number of parameters for procedure
                                                  );
    
    l_sp_header.setInt(Integer.parseInt(l_job));
    l_sp_header.setOutCursor();  // p_ship_to_header_rec, a ref-cursor
    int l_sqlcode_idx_head = l_sp_header.setOutInt();  //p_return_code
    int l_sqlmsg_head = l_sp_header.setOutString(); //p_return_value
    l_sp_header.execute();
    int    l_sqlcode_head = 0 + l_sp_header.getOutInt( l_sqlcode_idx_head);
    String l_sqlerrm_head = l_sp_header.getOutString( l_sqlmsg_head);
    final int c_non_numeric_columns = 4; // number of columns for row identifiers and hidden cells
    int l_num_numeric_cols = 0;
    if( l_sqlcode_head == 0)
    {
      wds_query l_qry_header = l_sp_header.getQuery();
      if( l_qry_header.num_rows() == 0)
          l_out.println( "<div class=\"no-results-found\">No Records Found</div>");
      else  // there are rows to print, create table and header row and cells
      {
         l_out.println( "<span class=\"table-dump\"> \n");
         l_out.println( "<table class=\"calendar-table\" cellspacing=\"0\"> \n");
         l_out.println( "<tr> \n");  // create table header row
         l_num_numeric_cols = l_qry_header.num_rows() - c_non_numeric_columns;
         for (int k = 0; k < l_qry_header.num_rows(); ++k)
         {
            l_out.println( "<th style=\"text_color -align: right;\">&nbsp" + l_qry_header.col( k, 0).getString() + "</th> \n");
         } // end loop through number of header rows
         l_out.println( "</tr> \n");  // close table header row
      }  // end of create table and header row

    } // end no error getting header ref cursor
    else  // there was an error getting header ref cursor
    {
      throw new mde_form_exception ( l_scrn, "Error getting column titles: "+ l_sqlcode_head + " " + l_sqlerrm_head + ".");
/*      l_out.println( "<h2>Illegal</h2>");
      l_out.println( "<div class=\"known-exception-text\">"
                   + l_scrn.process_error( "" + l_sqlcode_head).output_error_text()
                   + "</div>");

      if( wds_properties.GetProperties().show_unknown_exceptions())
          l_out.println( "<h4>Error</h4><p>" + l_sqlcode_head + "</p>"); 
*/
    } // end error getting ref_cursor for header
    int col_tots[] = new int[l_num_numeric_cols];
    wds_oracle_sp l_sp_body = new wds_oracle_sp (l_db.get_base_connection() //l_sb is the custom page
                                                , "frmGMPushOrders.GET_SHIP_TO_COUNTS_SCREEN" // name of procedure
                                                , 4 // number of parameters for procedure
                                                );
    l_sp_body.setInt(Integer.parseInt(l_job));
    l_sp_body.setOutCursor();  // p_ship_to_counts_rec, a ref-cursor
    int l_sqlcode_idx = l_sp_body.setOutInt();  //p_return_code
    int l_sqlmsg = l_sp_body.setOutString(); //p_return_value
    l_sp_body.execute();
    int    l_sqlcode = 0 + l_sp_body.getOutInt( l_sqlcode_idx);  // return invalid column type error

    String l_sqlerrm = l_sp_body.getOutString( l_sqlmsg);
    if( l_sqlcode == 0)
    {
      wds_query l_qry_body = l_sp_body.getQuery();
      if( l_qry_body.num_rows() == 0)
          l_out.println( "<div class=\"no-results-found\">No Records Found</div>");
      else
      {
         final int c_num_key_fields = 9;  // number of fields that are part of the hidden primary key
         final int c_num_colored_fields = 3; // number of fields that have a different back ground
         int l_num_key_and_colored_fields = c_num_key_fields + c_num_colored_fields;
         final String c_skuLabel = "STOCK_NUMBER";
         final int c_skuLabelLength = 12;
         String l_col_name = null;
         int l_array_idx = 0; // used to track where we are when populating totals array
         
         // loop through each row and each field in each row and create a td for each item
         for( int i = 0; i < l_qry_body.num_rows(); ++i)
         {
            // create new table row for each row in the query
            l_out.println( "<tr> \n");
            l_array_idx = 0 ; // on each row, set array index back to 0
            for( int j = 0; j < l_qry_body.num_cols(); ++j)
            {
               if (j == 0 )
               {
                  l_out.println( "<td \"text_color -align: left;\">" + String.valueOf(i + 1));
               } // end initial td for hidden inputs
               if (j < c_num_key_fields)
               {
                  l_out.println("<input type=\"hidden\" value=\"" + l_qry_body.col( i, j).getString()
                              + "\" name=\"key" + String.valueOf(j) + "\">");
               } // end of field is part of hidden primary key for record
               else if (j < l_num_key_and_colored_fields)
               {
                  if (j == c_num_key_fields)
                  {
                     l_out.println("</td> \n");
                  }  // end close td of hidden inputs
                  
                  l_out.println( "<td style=\"text_color -align: left;\">&nbsp " + l_qry_body.col( i, j).getString() + "</td>");
               }  // end of field is part of label beginning of line
               else
               {
                  l_col_name = l_qry_body.colName(j); // get column name, if name starts with c_skuLabel do not print column
                  if (l_col_name.length() > 12)
                  {
                     l_col_name = l_col_name.substring(0, c_skuLabelLength);
                  }
                  if (l_col_name.equals(c_skuLabel)) // do not need to print column
                  {
                     ;
                  }
                  else
                  {
                     if (l_qry_body.col( i, j).isNotNull() )
                     {
                        l_out.println( "<td style=\"text-align: center;\">"
                                       + "<a HREF=\"action_custom_push_counts_search_p.jsp?" + l_qry_body.col( i, j - 1).getString() 
                                       + "&"+ l_qry_body.col(i, 0).getString() + "\">"
                                       + l_qry_body.col( i, j).getString() + "</a></td>");
                        // add value to the total for this column
                        col_tots[l_array_idx] = col_tots[l_array_idx] + Integer.parseInt(l_qry_body.col( i, j).getString());
                     }
                     else
                     {
                        l_out.println( "<td style=\"text-align: center;\">" + 0 + "</td>");
                     }
                     l_array_idx = ++l_array_idx; // increment array index
                  } // end of need to print column
               } // end of field is a data field holding a numeric value 
            } // end of column for loop
            // at end of row, close the tr
            l_out.println("</tr> \n");
         }  // end of row for loop
      } // end there are rows in recordset
    } // end no error getting ref_cursor
    else
    {
      throw new mde_form_exception ( l_scrn, "Error getting ship to counts: "+ l_sqlcode + " " + l_sqlerrm + ".");
/*      l_out.println( "<h2>Illegal</h2>");
      l_out.println( "<div class=\"known-exception-text\">"
                   + l_scrn.process_error( "" + l_sqlcode).output_error_text()
                   + "</div>");

      if( wds_properties.GetProperties().show_unknown_exceptions())
          l_out.println( "<h4>Error</h4><p>" + l_sqlcode + "</p>");
*/      
    } // end error getting ref_cursor
    
    l_out.println("<tr> \n"); // create row for column totals
    l_out.println( "<th style=\"text_color -align: right;\" colspan=" + String.valueOf(c_non_numeric_columns) + "> Totals to Ship:</th>");
    for (int l = 0; l < l_num_numeric_cols; ++l)
    {
      l_out.println( "<td style=\"text-align: center;\">&nbsp " + String.valueOf(col_tots[l]) + "</td> \n");
    }
    l_out.println("</tr> \n");
    // now get Quantity on Hand (if availible) and create last two total rows of table
    
    wds_oracle_sp l_sp_qoh = new wds_oracle_sp (l_db.get_base_connection() //l_db is the custom page
                                                  , "frmGMPushOrders.GET_SHIP_TO_COUNT_QOH" // name of procedure
                                                  , 4 // number of parameters for procedure
                                                  );
    
    l_sp_qoh.setInt(Integer.parseInt(l_job));
    l_sp_qoh.setOutCursor();  // p_ship_to_qoh_rec, a ref-cursor
    int l_sqlcode_idx_qoh = l_sp_qoh.setOutInt();  //p_return_code
    int l_sqlmsg_qoh = l_sp_qoh.setOutString(); //p_return_value
    if( l_page.isDebug()) l_out.println("<!-- " + l_sp_qoh.exec_str() + "-->");
    l_sp_qoh.execute();
    int    l_sqlcode_qoh = 0 + l_sp_qoh.getOutInt( l_sqlcode_idx_qoh);
    String l_sqlerrm_qoh = l_sp_qoh.getOutString( l_sqlmsg_qoh);

    if( l_sqlcode_qoh == 0)
    {
      wds_query l_qry_qoh = l_sp_qoh.getQuery();
      if( l_qry_qoh.num_rows() == 0)
          l_out.println( "<div class=\"no-results-found\">No Records Found</div>");
      else  // there are rows to print, create table and header row and cells
      {
         l_out.println( "<tr> \n");  // create row for qoh
         l_out.println( "<th style=\"text_color -align: right;\" colspan=" + String.valueOf(c_non_numeric_columns) + "> Quantity Available:</th>");
         // now must check if qoh is availible (only will be if job_number was set by Archer at some time)
         if (l_qry_qoh.col(0, 0).getInt() == -1) // job number not available, output message in bottom 2 total rows
         {
            for (int m = 0; m < l_num_numeric_cols; ++m)
            {
               l_out.println( "<td style=\"text-align: center;\">&nbsp N/A</td> \n");
            }
            l_out.println("</tr> \n");
            l_out.println( "<tr> \n");  // create row for Remaining Quant
            l_out.println( "<th style=\"text_color -align: right;\" colspan=" + String.valueOf(c_non_numeric_columns) + "> Remaining Quantity:</th>");
            for (int m = 0; m < l_num_numeric_cols; ++m)
            {
               l_out.println( "<td style=\"text-align: center;\">&nbsp N/A</td> \n");
            }
            l_out.println("</tr> \n");
         }  // end qoh not available
         else // qoh is available
         {
            int col_remain[] = new int[l_num_numeric_cols];
            int l_array_idx = 0 ;
            for (int n = 1; n < l_qry_qoh.num_rows(); ++n) 
            // should be same number of rows in query between 1 and end of query
            // as there are numeric columns in grid
            {
               l_out.println( "<td style=\"text-align: center;\">&nbsp " + String.valueOf(l_qry_qoh.col(n, 0).getInt()) + "</td> \n");
               col_remain[l_array_idx] = l_qry_qoh.col(n, 0).getInt() - col_tots[l_array_idx] ;
               l_array_idx = ++l_array_idx;
            } // end qoh query loop
            l_out.println("</tr> \n");
            l_out.println( "<tr> \n");  // create row for Remaining Quant
            l_out.println( "<th style=\"text_color -align: right;\" colspan=" + String.valueOf(c_non_numeric_columns) + "> Remaining Quantity:</th>");
            for (int o = 0; o < l_num_numeric_cols; ++o)
            {
               l_out.println( "<td style=\"text-align: center;\">&nbsp " + String.valueOf(col_remain[o]) + "</td> \n");
            }
            l_out.println("</tr> \n");
         }  // end qoh avaiable
      }  // end there are QOH cursor rows
    } // end no error getting QOH ref cursor
    else  // there was an error getting QOH ref cursor
    {
      throw new mde_form_exception ( l_scrn, "Error getting quantity available: "+ l_sqlcode_qoh + " " + l_sqlerrm_qoh + ".");
/*      l_out.println( "<h2>Illegal QOH</h2>");
      l_out.println( "<div class=\"known-exception-text\">"
                   + l_scrn.process_error( "" + l_sqlcode_qoh).output_error_text()
                   + "</div>");

      if( wds_properties.GetProperties().show_unknown_exceptions())
          l_out.println( "<h4>Error</h4><p>" + l_sqlcode_qoh + "</p>");
*/
    } // end error getting ref_cursor for QOH
/* */
    // close the table and the span
    l_out.println("</table></span> \n");    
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
    if( l_db != null)
        l_db.close();
}
%>
