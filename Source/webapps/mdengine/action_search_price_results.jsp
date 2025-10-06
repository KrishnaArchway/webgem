<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.io.UnsupportedEncodingException
,java.sql.*" %>

<style type="text/css">
.price-sku-table-header
.price-sku-table th
{
    font-type:          Arial;
    font-size:          12pt;
    font-weigth:        bold;
}
</style>

<%

// We are going to print something before the grid is shown on the
// page.
class mde_action_search_price_results
extends mde_action_search_results
{
    public mde_action_search_price_results( HttpSession          a_session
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
    
    public void moreURLArgs()
    throws UnsupportedEncodingException
    {
        m_url_args += "&CLIENT="       + m_request.getParameter( "CLIENT");
        m_url_args += "&STOCK_NUMBER=" + wds_utils.escape( m_request.getParameter( "STOCK_NUMBER"));
    }

    public void beforeGrid( wds_stream a_out)
    throws wds_stream_exception
    , SQLException
    , wds_xml_session_parm_exception
    {
        wds_query l_query = m_pres.db().select( "select a.description "
                                              + ", a.unit_of_measure "
                                              + ", a.uofm_quantity "
                                              + "from nomenclature a "
                                              + "where 1=1 "
                                              + "and client = '" + m_page.getParameterString( "CLIENT") + "' "
                                              + "and stock_number = '" + wds_utils.esq( m_page.getParameterString( "STOCK_NUMBER")) + "' "
                                              );
        if( l_query.num_rows() >= 1)
        {
            a_out.println( "<div class=\"price-sku-table-header\">");
            a_out.println( l_query.col( 0, 0).getString());
            a_out.println( "</div>");
            a_out.println( "<div class=\"price-sku-table\">");
            a_out.println( "<table cellspacing=\"0\"><tr>");
              //a_out.println( "<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>");
                a_out.println( "<th>Unit of Measure:</th><td>" + l_query.col( 0, 1).getString() + "</td>");
                a_out.println( "<td>&nbsp;&nbsp;&nbsp;</td>");
                a_out.println( "<th>UofM Quantity:</th><td>" + l_query.col( 0, 2).getString() + "</td>");
            a_out.println( "</tr></table>");
            a_out.println( "</div>");
        }
    }
}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_search_price_results (session, request, response, out);
l_main.execute();
%>
