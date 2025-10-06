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
class mde_action_search_gm_push_addr_results
extends mde_action_search_results
{
    public mde_action_search_gm_push_addr_results( HttpSession          a_session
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
    throws UnsupportedEncodingException,
	       wds_stream_exception,
		   wds_xml_session_parm_exception

    {
        wds_hash l_fks = m_pres.get_fks();

        if( m_page.isDebug()) m_out.println( "<h1>rfl 1: " + "</h1>");

        if(    (m_page.parameterExists( "K_0_IM_PUSH_REQUEST_ID"))
            || (    (l_fks != null)
                 && (l_fks.exists( "IM_PUSH_REQUEST_ID"))))
        {
              String l_im_push_request_id = m_page.parameterExists( "K_0_IM_PUSH_REQUEST_ID")
                                          ? m_page.getParameterString( "K_0_IM_PUSH_REQUEST_ID")
                                          : l_fks.get( "IM_PUSH_REQUEST_ID")
                                          ;
        	m_url_args += "&ID_PUSH_REQUEST_ID=" + l_im_push_request_id;
            if( m_page.isDebug()) m_out.println( "<h1>rfl 2: " + "</h1>");
		}

      	m_url_args += "&ID_PUSH_REQUEST_ID=" + "10";
        //m_url_args += "&I=" + m_request.getParameter( "I");
    }

}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_search_gm_push_addr_results (session, request, response, out);
l_main.execute();
%>
