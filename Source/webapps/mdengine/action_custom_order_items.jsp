<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.mde.*
,com.wds.xml.*
,javax.xml.parsers.*
,javax.xml.transform.*
,java.io.IOException
,java.util.Vector
,org.xml.sax.SAXException
,java.sql.*" %>
<%
class mde_action_search_order_items
extends mde_action_search_final_results2
{
    public mde_action_search_order_items( HttpSession          a_session
                                        , HttpServletRequest   a_request
                                        , HttpServletResponse  a_response
                                        , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
    }

    //==========================================================================
    // Override this method so we may add some extra stuff at the bottom of the
    // page.
    //==========================================================================
    public void execute_page()
    throws SQLException
    , wds_oracle_exception
    , ParserConfigurationException
    , wds_stream_exception
    , wds_properties_exception
    , IOException
    , wds_xml_session_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    {
        super.execute_page();
        if( m_page.isDebug()) m_out.println( "<h1>SUCESSFULLY OVERLOADED PAGE</h1>");

        wds_hash l_hash = new wds_hash (m_page.getParameterString( "I"));

        String l_sql = "";
        l_sql = "select n.stock_number "
              + ", n.description "
              + ", r.description "
              + ", to_char( trunc(t.date_when_added_or_changed), 'mm/dd/yyyy') as return_date "
              + ", sum(t.quantity) quantity_returned "
              + "from trans t "
              + ", nomenclature n "
              + ", reason_for_return r "
              + "where t.client = n.client "
              + "and t.stock_number = n.stock_number "
              + "and t.client = '" + l_hash.get( "CLIENT") + "' "
              + "and t.order_number = '" + l_hash.get( "ORDER_NUMBER") + "' "
              + "and t.trans_type = 'ER' "
              + "and r.reason = t.reason "
              + "group by n.stock_number "
              + ", n.description "
              + ", r.description "
              + ", trunc(t.date_when_added_or_changed) "
              ;
        wds_query l_query1 = m_pres.db().select( l_sql);

        if( m_page.isDebug())
            l_query1.dump( m_out, "Return Items Matrix");

        l_sql = "select order_amount "
              + ", shipping_amount "
              + ", handling_amount "
              + ", service_amount "
              + ", rush_amount "
              + ", late_amount "
              + ", state_tax_amount "
              + ", county_tax_amount "
              + ", city_tax_amount "
              + ", ( order_amount "
              + "  + shipping_amount "
              + "  + handling_amount "
              + "  + service_amount "
              + "  + rush_amount "
              + "  + late_amount "
              + "  + state_tax_amount "
              + "  + county_tax_amount "
              + "  + city_tax_amount) as total_amt "
              + "from orders_amounts "
              + "where 1=1 "
              + "and client = '" + l_hash.get( "CLIENT") + "' "
              + "and order_number = '" + l_hash.get( "ORDER_NUMBER") + "' "
              ;

        wds_query l_query2 = m_pres.db().select( l_sql);

        if( m_page.isDebug())
            l_query2.dump( m_out, "Totals Matrix");
            
        Vector l_queries = new Vector ();
        Vector l_names   = new Vector ();
        
        l_queries.add( l_query1);  l_names.add( "ret_items");
        l_queries.add( l_query2);  l_names.add( "totals");


        try
        {        
            wds_xml_doc l_xml_doc = wds_xml_doc.bindQueries( l_queries, l_names);
        
            if( m_page.isDebug())
                l_xml_doc.dump( m_out, "Final Composite Matrix");
            
            if( m_page.isDebug())
                m_out.println( "<h1>Page Bottom</h1>");
                
            wds_sstream l_out = new wds_sstream ();
            l_xml_doc.transform( properties().http_base() + "/xlt/action_custom_order_items.xlt", l_out.getWriter());
            m_out.print( l_out.str());
        }
        catch( wds_matrix_exception e)
        { throw new mde_grid_exception( e.getMessage()); }

        m_out.println( "<br/><input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    }
}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_search_order_items (session, request, response, out);
l_main.execute();
%>
