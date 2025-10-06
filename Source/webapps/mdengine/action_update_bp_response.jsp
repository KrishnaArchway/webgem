<%@ page import="com.wds.utils.*
,com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<%
class mde_action_update_bp_response
extends mde_action_update_response
{
    //==========================================================================
    // constructors
    //==========================================================================
    /**
     * Default constructor.
     */
    public mde_action_update_bp_response( HttpSession          a_session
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

    public void successful_back_button()
    throws wds_stream_exception
    {
        //m_out.println( "<h1>BLAH!!</h1>");
        // This is like hitting the back button twice
        //m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -2)\"/>&nbsp;&nbsp;");
        // This is taking the 2nd to last breadcrumb and displaying it.
        m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"location.href = '" + m_page.session().get_next_to_last_bc_url() + "';\"/>&nbsp;&nbsp;");
    }
}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_update_bp_response (session, request, response, out);
l_main.execute();
%>
