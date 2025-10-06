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

}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_search_price_results (session, request, response, out);
l_main.execute();
%>
