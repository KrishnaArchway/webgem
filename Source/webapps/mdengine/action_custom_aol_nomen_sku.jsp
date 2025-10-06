<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream m_out  = new mde_skinstream (out);
mde_screen     m_scrn = null;

//=============================================================================
// Page Constants
//=============================================================================
String           l_chg_key         = "NAPID_";
String           l_url_ri          = "br";
//String         l_cached_qry_name = "AOL_NOMEN_SKU";
String           l_cached_deltas   = "AOL_NOMEN_SKU_DELTA";
int              l_iMaxRecords     = 200;
//int            l_iMaxRecords     = 5;
mde_presentation m_pres            = null;
wds_oracle_sp    l_sp              = null;
wds_oracle_sp    l_sp1             = null;
wds_oracle_sp    l_sp2             = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_page (session, request, m_out, "Show Data");
    l_page.isDebug();

    m_pres = new mde_presentation( l_page, Integer.parseInt( request.getParameter( "PRES_ID")), 0);

    if( l_page.isDebug()) m_pres.setDebug( m_out);
    if( l_page.isDebug()) m_pres.dump( m_out);

    Vector l_screens = m_pres.prepare_screens();
    m_scrn = (mde_screen)l_screens.get( 0);
    l_page.session().generate_bc_html( m_out);

    m_scrn.header( m_out);

    if( l_page.isDebug())
    {
        m_out.println( "<h3>Page Session Object</h3>");
        l_page.session().xmlTXHtml( m_out);
    }

    //=========================================================================
    // Get or create the cached query.  This will hold the results of items
    // Changed
    //=========================================================================
    wds_xml_query l_delta_xml_query = null;
    
    if( l_page.isDebug()) m_out.println( "<h2>Getting Cached Query</h2>");
    if( !l_page.session().cachedQueryExists( l_cached_deltas))
    {
        if( l_page.isDebug()) m_out.println( "<h4>Creating Cached Query</h4>");
        // Create the deltas query...
        Vector l_columns = new Vector ();
        l_columns.add( "NOMN_AOL_PROFILE_ID");
        l_columns.add( "AOL_PROFILE_ID");
        //l_columns.add( "MILLISECONDS");
        wds_query l_wds_query = new wds_query (l_columns, 0);
        l_delta_xml_query = new wds_xml_query (l_wds_query);
    }
    else
    {
        l_delta_xml_query = l_page.session().removeCachedQuery( l_cached_deltas);
        if( l_page.isDebug()) m_out.println( "<h4>Using Cached Query</h4>");
    }
    if( l_page.isDebug()) l_delta_xml_query.htmlXmlOut( m_out);

    //=========================================================================
    // If the form has potential changes.
    //=========================================================================
    if( l_page.getParameter( "change") != null)
    {
        Hashtable l_changes = new Hashtable ();
        if( l_page.isDebug()) m_out.println( "<h1>RECORDING DELTAS</h1>");
        
        Enumeration l_enum = request.getParameterNames();
        //=====================================================================
        // Find out which items in the form have changed.
        //=====================================================================
        while( l_enum.hasMoreElements())
        {
            String l_arg_name  = (String)l_enum.nextElement();
            //if( l_page.isDebug()) m_out.println( "<p>l_arg_name: " + l_arg_name + "</p>");
            if(    (l_arg_name.length() > 6)
                && (l_arg_name.substring( 0, 6).equals( l_chg_key)))
            {
                String l_old_arg_name  = "OLD_" + l_arg_name;
                //if( l_page.isDebug()) m_out.println( "<p>l_old_arg_name: " + l_old_arg_name + "</p>");
                
                String l_arg_value     = request.getParameter( l_arg_name);
                String l_old_arg_value = request.getParameter( l_old_arg_name);
    
                //if( l_page.isDebug()) m_out.println( "<p>l_arg_value: " + l_arg_value + "</p>");
                //if( l_page.isDebug()) m_out.println( "<p>l_old_arg_value: " + l_old_arg_value + "</p>");
                
                if( !l_arg_value.equals( l_old_arg_value))
                {
                    String l_pk  = l_arg_name.substring( 6, l_arg_name.length());
                    l_pk         = wds_utils.decrypt( l_pk);
                    int l_eq_pos = l_pk.indexOf( "=");
                    l_pk         = l_pk.substring( l_eq_pos + 1, l_pk.length());
                    
                    if( l_page.isDebug()) m_out.println( "<p>ADDING CHANGE: " + l_pk + ":" + l_arg_value + "</p>");
                    l_changes.put( (String)l_pk, (String)l_arg_value);
                }
            }
        }
    
        //=====================================================================
        // Here, we have loaded the changes into a Hashtable.  We are going
        // To updated the cached query to include those changes on the list
        // screen.
        //=====================================================================
        if (l_changes.size() > 0)
        {
            if( l_page.isDebug()) m_out.println( "<h4>Adding Changes</h4>");
            
            // Get access to the XML document representing the vector data.                
            wds_xml_doc l_delta_wds_xml_doc   = l_delta_xml_query.get_wds_xml_doc();
            Document    l_delta_doc           = l_delta_wds_xml_doc.getDocument();
            Element     l_delta_root          = l_delta_wds_xml_doc.getDocumentElement();
            NodeList    l_delta_root_children = l_delta_root.getChildNodes();
            Element     l_delta_root_row      = (Element)l_delta_root_children.item( 1);
    
            Enumeration l_enum2 = l_changes.keys();
            while( l_enum2.hasMoreElements())
            {
                // Get the (pk, arg_value) tuple.
                String l_pk        = (String)l_enum2.nextElement();
                String l_arg_value = (String)l_changes.get( l_pk);
                if( l_page.isDebug()) m_out.println( "<h4>PK: " + l_pk + " ARG: " + l_arg_value + "</h4>");
                
                if( l_page.isDebug()) m_out.println( "<h4>CP001</h4>");
                NodeList  l_delta_rows   = l_delta_root_row.getChildNodes();
                int       l_existValsIdx = 0;
                Element   l_new_row      = null;
                
                for( l_existValsIdx = 0; l_existValsIdx < l_delta_rows.getLength(); ++l_existValsIdx)
                {
                    if( l_page.isDebug()) m_out.println( "<h4>CP002</h4>");
                    wds_xml_node l_row    = new wds_xml_node (l_delta_rows.item( l_existValsIdx));
                    if( l_page.isDebug()) m_out.println( "<h4>CP003</h4>");
                    NodeList     l_cols   = l_row.getChildNodes();
                    if( l_page.isDebug()) m_out.println( "<h4>CP004</h4>");
                    String       l_pk_col = l_cols.item( 0).getChildNodes().item( 0).getNodeValue();
                    if( l_page.isDebug()) m_out.println( "<h4>CP005</h4>");
                    if( l_page.isDebug()) m_out.println( "<h5>Node Value[" + l_existValsIdx + "] = " + l_pk_col + "</h5>");
                    if( l_pk_col.equals( l_pk))
                    {
                        if( l_page.isDebug()) m_out.println( "<h4>CP006</h4>");
                        l_row.removeChildren();
                        if( l_page.isDebug()) m_out.println( "<h4>CP007</h4>");
                        l_new_row = (Element)l_row.getNode();
                        if( l_page.isDebug()) m_out.println( "<h4>CP008</h4>");
                        break;
                    }
                }
                
                // Create a new row node.
                if( l_new_row == null)
                    l_new_row = l_delta_doc.createElement( "row");
                
                Element l_new_col1 = l_delta_doc.createElement( "col");
                //Text    l_txtCol1  = l_delta_doc.createTextNode( wds_utils.encrypt( "NOMN_AOL_PROFILE_ID=" + l_pk));
                //Text    l_txtCol1  = l_delta_doc.createTextNode( "NOMN_AOL_PROFILE_ID=" + l_pk);
                Text    l_txtCol1  = l_delta_doc.createTextNode( l_pk);
                l_new_col1.appendChild( l_txtCol1);
                l_new_row.appendChild( l_new_col1);
                
                Element l_new_col2 = l_delta_doc.createElement( "col");
                l_new_col2.setAttribute( "cached_value", "Y");
                Text    l_txtCol2  = l_delta_doc.createTextNode( l_arg_value);
                l_new_col2.appendChild( l_txtCol2);
                l_new_row.appendChild( l_new_col2);
                
                // Append it to the root
                l_delta_root_row.appendChild( l_new_row);
            }
            
            if( l_page.isDebug())
            {
                m_out.println( "<h3>DELTA WDS_XML_QUERY</h3>");
                l_delta_xml_query.htmlXmlOut( m_out);
            }
        }    
    }
    
    //=========================================================================
    // At this point, the items in the cahced query may or may not have
    // changed, in any case, the delta query is "attached" to the session
    // object as a means of persisting the data.
    //=========================================================================
    if( l_page.isDebug()) m_out.println( "<h3>Cacheing Query</h3>");
    l_page.session().cacheQuery( l_cached_deltas, l_delta_xml_query);
    
    //=========================================================================
    // WRITE THE CHANGES (The "Save Changes" button has been pressed.
    //
    // We will get the Cached Query.  This has changes that were made as well
    // as timestamps.  This first pass is to fill up a hash table that has
    // only the latest changes for a particular item.
    //=========================================================================
    if( l_page.parameterExists( "make_changes"))
    {
        if( l_page.isDebug()) m_out.println( "<h2>WRITING CHANGES</h2>");
        l_delta_xml_query = l_page.session().removeCachedQuery( l_cached_deltas);
        
        Element    l_dltRoot         = l_delta_xml_query.get_wds_xml_doc().getDocumentElement();
        NodeList   l_dltRootChildren = l_dltRoot.getChildNodes();
        Element    l_dltCols         = (Element)l_dltRootChildren.item( 0);
        Element    l_dltRows         = (Element)l_dltRootChildren.item( 1);
        
        NodeList   l_dltRowsList     = l_dltRows.getChildNodes();
        
        //=====================================================================
        // Fill up the hash table discarding earlier timestamps of changes.
        //=====================================================================
        Hashtable l_dltHash        = new Hashtable ();
        for( int l_dltIdx = 0; l_dltIdx < l_dltRowsList.getLength(); ++l_dltIdx)
        {
            Element  l_dltRow      = (Element)l_dltRowsList.item( l_dltIdx);
            NodeList l_dltColList  = l_dltRow.getChildNodes();
            
            String l_id            = l_dltColList.item( 0).getChildNodes().item( 0).getNodeValue();
            String l_value         = l_dltColList.item( 1).getChildNodes().item( 0).getNodeValue();
    
            if( l_page.isDebug())
            {
                m_out.println( "<span class=\"table-dump\">");
                m_out.println( "<table cellspacing=\"0\">");
                m_out.println( "<tr><th>Index " + l_dltIdx + "</th></tr>");
                m_out.println( "<tr><td>" + l_id        + "</td></tr>");
                m_out.println( "<tr><td>" + l_value     + "</td></tr>");
                m_out.println( "</table>");
                m_out.println( "</span>");
            }
            
            if( l_id.substring(0, 1).equals( "-"))
            {
                if( l_page.isDebug()) m_out.println( "<h3>NOMENCLATURE_ID UPDATE</h3>");
                l_sp1 = new wds_oracle_sp( m_pres.get_base_connection()
                                         , "frmNomnAOLProfileMaint.add_nomn_aol_profile"
                                         , 5);
                                   l_sp1.setString( l_page.session().getValue( "USER_ID"));
                                   l_sp1.setString( l_id.substring( 1, l_id.length()));
                                   l_sp1.setString( l_value);
                int    l_iOutIdx = l_sp1.setOutInt();
                                   l_sp1.setOutString();
                                   
                if( l_page.isDebug()) l_sp1.dump( m_out);
                l_sp1.execute();
                
                int    l_sqlcode = l_sp1.getOutInt(    l_iOutIdx + 0);
                String l_sqlerrm = l_sp1.getOutString( l_iOutIdx + 1);
                if( l_page.isDebug()) m_out.println( "<h4>add_nomn_aol_profile Result Code: "
                                                   + l_sqlcode
                                                   + " Msg: "
                                                   + l_sqlerrm
                                                   + "</h4>");
            }
            else
            {
                if( l_page.isDebug()) m_out.println( "<h3>NOMN_AOL_PROFILE_ID UPDATE</h3>");
                l_sp2 = new wds_oracle_sp( m_pres.get_base_connection()
                                         , "frmNomnAOLProfileMaint.update_nomn_aol_profile"
                                         , 5);
                                   l_sp2.setString( l_page.session().getValue( "USER_ID"));
                                   l_sp2.setString( l_id);
                                   l_sp2.setString( l_value);
                int    l_iOutIdx = l_sp2.setOutInt();
                                   l_sp2.setOutString();
                                   
                if( l_page.isDebug()) l_sp2.dump( m_out);
                l_sp2.execute();
                
                int    l_sqlcode = l_sp2.getOutInt(    l_iOutIdx + 0);
                String l_sqlerrm = l_sp2.getOutString( l_iOutIdx + 1);
                if( l_page.isDebug()) m_out.println( "<h4>update_nomn_aol_profile Result Code: "
                                                   + l_sqlcode
                                                   + " Msg: "
                                                   + l_sqlerrm
                                                   + "</h4>");
            }
            if( l_page.isDebug()) m_out.println( "<h3>FINISHED UPDATE</h3>");
        }
    
        //=====================================================================
        // Let's re-create the query.
        //=====================================================================
        if( l_page.isDebug()) m_out.println( "<h4>Re-Creating Cached Query</h4>");
        // Create the deltas query...
        Vector l_columns = new Vector ();
        l_columns.add( "NOMN_AOL_PROFILE_ID");
        l_columns.add( "AOL_PROFILE_ID");
        l_columns.add( "MILLISECONDS");
        wds_query l_wds_query = new wds_query (l_columns, 0);
        l_delta_xml_query = new wds_xml_query (l_wds_query);
    }

    //=========================================================================
    // App goes here...
    //=========================================================================
    String l_categories = "";
    if( l_page.parameterExists( "K_0_STOCK_NUMBER"))
        l_categories = l_page.getParameter( "K_0_STOCK_NUMBER");

    //=========================================================================
    // Figure out where the record index pointer is.
    // Remove the cached query if this is the first pate.
    //=========================================================================
    int l_iRecordIndex = 0;
    if( l_page.parameterExists( l_url_ri))
        l_iRecordIndex = l_page.getParameterInt( l_url_ri);
            
    //=========================================================================
    // Get the SQL for the selection
    //=========================================================================
    String l_sql = m_scrn.grid_select( l_page.session(), null, "");
    int l_iFromPosition = l_sql.indexOf( "\nfrom ");
    if( l_page.isDebug()) m_out.println( "<h4>Expected Cursor Column Order</h4><pre>" + l_sql.substring( 7, l_iFromPosition) + "</pre>");
    
    if( l_page.isDebug()) m_out.println("<h4>using alternate_grid_proc</h4>");
    l_sp = new wds_oracle_sp ( m_pres.get_base_connection()
                             , m_scrn.alternate_grid_proc()
                             , m_scrn.alternate_grid_num_parms()
                             );
    if( l_page.isDebug()) m_out.println("<h4>using get_proc_grid_search_filled</h4>");
    int l_iOutIdx = m_scrn.get_proc_grid_search_filled( new wds_hash( request), l_sp, "K_0", null);
    
    if( l_page.isDebug()) m_out.println("<h4>excute sp</h4>");
    l_sp.execute();
    if( l_page.isDebug()) l_sp.dump( m_out);
    
    int    l_sqlcode = l_sp.getOutInt(    l_iOutIdx);
    String l_sqlerrm = l_sp.getOutString( l_iOutIdx + 1);
    if( l_page.isDebug()) m_out.println( "<h1>SQL Code: " + l_sqlcode + " SQL Error Message : " + l_sqlerrm + "</h1>");

    wds_query l_results = null;
    if( l_sqlcode == 0)
    {
        int l_start_row = (l_page.parameterExists( l_url_ri) ? l_page.getParameterInt( l_url_ri) : 0);
        if( l_page.isDebug()) m_out.println( "<h3>Success</h3>");
        l_results = l_sp.getQuery( l_start_row, l_start_row + m_scrn.get_max_grid_size());
        if( l_page.isDebug()) m_out.println( "<h3>Query Matrix</h3>");
        if( l_page.isDebug()) l_results.dump( m_out);
    }
    else
        m_out.println( "<h3>Error: " + l_sqlerrm + "</h3>");
    
    if( l_sqlcode == 0)
    {
        //=========================================================================
        // Prepare the presentation XML structure
        //=========================================================================
        Vector l_ea = wds_xml_pres_query.extra_attributes( m_pres.wg_presentation_id()
                                                         , m_scrn.wg_screen_id()
                                                         , l_page.getParameterInt( "AID")
                                                         );
        wds_xml_doc l_temp_doc = null;
        
        
        // Transform the quert into a document...
        wds_xml_pres_query  l_select_results = new wds_xml_pres_query( l_results, l_ea);
        if( l_page.isDebug()) m_out.println( "<p>Rows Returned: " + l_results.num_rows() + "</p>");
        l_temp_doc = l_select_results.get_wds_xml_doc();
        
        //=========================================================================
        // Get the Dropdown List that will be used for each row of the grid
        //=========================================================================
        wds_query     l_vect_query      = m_pres.db().select( "select aol_profile_id, profile from aol_profile order by profile");
        wds_xml_query l_vect_query_xml  = new wds_xml_query( l_vect_query);
        wds_xml_doc   l_vect_query_doc  = l_vect_query_xml.get_wds_xml_doc();
        Vector        l_update_codes    = m_pres.db().nameValueVector( l_vect_query);
        
        
        //=========================================================================
        // Create and render the grid
        //=========================================================================
        boolean l_bRO = false;
        wds_form l_form = new wds_form( m_out, "fmain", "action_custom_aol_nomen_sku_p.jsp");
        l_form.setSubmitButtonText( "Apply Changes");
        l_form.add( new wds_sel_query( l_form, l_bRO, "Change To", "change_aol_profile",  "",  false, l_update_codes));
        l_form.m_extra_js = "\nreturn setAllSelections( p_form, document.changeAolProfile);\n";
        l_form.render_all();
        
        //if( l_page.isDebug()) l_temp_doc.htmlXmlOut( m_out);
        
        //=========================================================================
        // Create the XML structure out of the form elements, and the queried data.
        //=========================================================================
        mde_pres_report     l_report         = new mde_pres_report( m_pres, l_temp_doc);
        wds_xml_doc         l_rep_doc        = l_report.getGridXML( m_scrn
                                                                  , ""
                                                                  , l_page.getParameterString( "AID")
                                                                  , ""
                                                                  , ""
                                                                  , ""
                                                                  , ""
                                                                  , ""
                                                                  , m_pres.properties().default_skin_dir()
                                                                  );
        //if( l_page.isDebug()) m_out.println( "<h4>XML Rowset 1</h4>");
        //if( l_page.isDebug()) l_rep_doc.htmlXmlOut( m_out);
        
        //=========================================================================
        // Write out another main node off of the document root to provide the
        // vector of choices for the drop down lists.
        //=========================================================================
        if( l_page.isDebug()) m_out.println( "<h3>CP1</h3>");
        Element l_root     = (Element)l_rep_doc.getDocumentElement();
        if( l_page.isDebug()) m_out.println( "<h3>CP2</h3>");
        //wds_xml_node l_vect_node = new wds_xml_node( l_rep_doc.importNode( (Node)l_vect_query_doc.getDocumentElement(), true));
        Node l_vect_node = l_rep_doc.importNode( (Node)l_vect_query_doc.getDocumentElement(), true);
        if( l_page.isDebug()) m_out.println( "<h3>CP3</h3>");
        l_root.appendChild( l_vect_node);
        

        //=========================================================================
        // Now we have the grid, but we want to go make adjustments where items
        // have been changed, and have an entry in the "deltas" Section.
        //=========================================================================
        if( l_page.isDebug()) m_out.println( "<h3>Adjust This</h3>");
        if( l_page.isDebug()) l_rep_doc.htmlXmlOut( m_out);
        NodeList l_sections = l_root.getChildNodes();
        NodeList l_adj_list = l_sections.item( 1).getChildNodes();
        if( l_page.isDebug()) m_out.println( "<pre>");
        for( int l_adjIdx = 0; l_adjIdx < l_adj_list.getLength(); ++l_adjIdx)
        {
            Node     l_adj_row  = l_adj_list.item( l_adjIdx);
            NodeList l_adj_cols = l_adj_row.getChildNodes();
            Node     l_adj_pk   = l_adj_cols.item( 6);
            Node     l_adj_val  = l_adj_cols.item( 3);
            
            String   l_str_pk   = l_adj_pk.getChildNodes().item( 0).getNodeValue();
            String   l_str_val  = l_adj_val.getChildNodes().item( 0).getNodeValue();
            
            if( l_page.isDebug()) m_out.println( "Str PK : " + l_str_pk);
            if( l_page.isDebug()) m_out.println( "Str Val: " + l_str_val);
            
            if( l_delta_xml_query != null)
            {
                Node     l_chk_root     = l_delta_xml_query.get_wds_xml_doc().getDocumentElement();
                Node     l_chk_rows     = l_chk_root.getChildNodes().item( 1); // The Rows node
                NodeList l_chk_row_list = l_chk_rows.getChildNodes();
                int l_chkIdx = 0;
                for( l_chkIdx = 0; l_chkIdx < l_chk_row_list.getLength(); ++l_chkIdx)
                {
                    Node     l_chk_row  = l_chk_row_list.item( l_chkIdx);
                    NodeList l_col_list = l_chk_row.getChildNodes();
                    
                    String   l_col_pk   = l_col_list.item( 0).getChildNodes().item( 0).getNodeValue();
                    String   l_col_val  = l_col_list.item( 1).getChildNodes().item( 0).getNodeValue();
                    
                    if( l_page.isDebug()) m_out.println( "  l_col_pk : " + l_col_pk);
                    if( l_page.isDebug()) m_out.println( "  l_col_val: " + l_col_val);
                    
                    if( l_col_pk.equals( l_str_pk))
                    {
                        Text l_newTextNode = l_rep_doc.createTextNode( l_col_val);
                        l_adj_val.replaceChild( l_newTextNode, l_adj_val.getChildNodes().item( 0));
                        break;
                    }
                }
                if( l_page.isDebug()) m_out.println( "<br/>");
            }
        }
        if( l_page.isDebug()) m_out.println( "</pre>");
    
        //=========================================================================
        // If changes have occurred, then they will be recorded in here.
        //=========================================================================
        if( l_delta_xml_query != null)
        {
            if( l_page.isDebug())
            {
                m_out.println( "<h3>New Session Object</h3>");
                l_page.session().xmlTXHtml( m_out);
                l_page.session().htmlXmlOut( m_out);
            }
            l_page.writeSession();
        }
        
        //=========================================================================
        // Add the request parameters into the document.
        //=========================================================================
        Element l_parms = l_report.appendRequestValues( l_rep_doc, request, l_chg_key);
        Element l_rep_root = l_rep_doc.getDocumentElement();
        l_rep_root.appendChild( l_parms);
        
        //=========================================================================
        // Add the recorded changes into the document.  Let the XSL decide what 
        // values the page is initialized with
        //=========================================================================
        if(    (l_delta_xml_query != null)
            || (l_page.session().cachedQueryExists( l_cached_deltas)))
        {
            if( l_delta_xml_query == null)
                l_delta_xml_query = l_page.session().getCachedQuery( l_cached_deltas);
        
            Element l_root_of_deltas       = l_delta_xml_query.get_wds_xml_doc().getDocumentElement();
            Element l_delta_query_node     = (Element)l_rep_doc.importNode( (Node)l_root_of_deltas, true);
            Element l_delta_element        = l_rep_doc.createElement( "deltas");
            l_delta_element.appendChild( l_delta_query_node);
            l_rep_root.appendChild( l_delta_element);
        }
        
        if( l_page.isDebug())
        {
            m_out.println( "<h4>XML Rowset 2</h4>");
            l_rep_doc.htmlXmlOut( m_out);
        }
        
        //=========================================================================
        // Do the final transformation on the document.
        //=========================================================================
        wds_sstream l_sstrm = new wds_sstream ();
        String l_tx_xlt = l_page.properties().http_base() + "/xlt/action_custom_aol_nomen_sku_grid.xlt";
        if( l_page.isDebug())
        {
            m_out.println( "<h4>Grid Transformation Stylesheet</h4>");
            m_out.println( "<pre>" + l_tx_xlt + "</pre>");
        }
        l_rep_doc.transform( l_tx_xlt, l_sstrm.getWriter());
        m_out.print( l_sstrm.str());
    }
    else
        throw new mde_grid_exception ("Unexpected failure from grid retrival from " + m_scrn.alternate_grid_proc());
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    m_out.add_skin();
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_xml_session_exception e)
{
    m_out.println( "<h2>Session Terminated</h2>");
    wds_html_page.clientSideTimedRedirect( m_out, mde_action_base.m_logon_page, 2);
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        m_out.println( "<h2>wds_xml_session_exception</h2>");
        m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        m_out.println( "<pre>");
        m_out.dumpStackTrace( e);
        m_out.println( "</pre>");
    }
    m_out.add_skin();
}
catch( Exception e)
{
    if(    wds_properties.GetProperties().show_unknown_exceptions()
        || (m_scrn == null))
    {
        m_out.println( "<h2>System Error</h2>");
        if( wds_properties.GetProperties().show_unknown_exceptions())
        {
            m_out.println( "<h2>Illegal</h2>");
            m_out.println( "<div class=\"known-exception-text\">"
                         + (m_scrn == null ? "m_scrn == null" : m_scrn.process_error( e.getMessage()).output_error_text())
                         + "</div>");
            m_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
            m_out.println( "<pre>");
            m_out.dumpStackTrace( e);
            m_out.println( "</pre>");
        }
    }
    else
    {
        m_out.println( "<h2>Illegal</h2>");
        m_out.println( "<div class=\"known-exception-text\">"
                     + m_scrn.process_error( e.getMessage()).output_error_text()
                     + "</div>");
    }
    m_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
}
finally
{
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_sp1 != null)
        l_sp1.closeStmt();
    if( m_pres != null)
        m_pres.close();
}
%>
