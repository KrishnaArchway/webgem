<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>
<style type="text/css">
.example-table
{
    font-family:                Verdana;
    font-size:                  9pt;
}
.example-table table
{
    border:                     1px solid black;
    font-size:                  9pt;
}
.example-table td
{
    padding:                    2px 15px 2px 15px;
    font-size:                  9pt;
}
.lower-line td
{
    border-bottom:              1px solid black;
    font-size:                  9pt;
}
</style>
<script  src="csjs/new_profile.js"><b></b></script>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    return newProfileVerify( p_form, p_force);
}
-->
</script>
<%
class mde_custom_profile_add_back_request
extends mde_action_add_back_request
{
    mde_custom_profile_add_back_request( HttpSession          a_session
                                       , HttpServletRequest   a_request
                                       , HttpServletResponse  a_response
                                       , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session, a_request, a_response, a_out);
    }

    /**
     * This will add an extra buttons
     */ 
    protected void afterRenderingForm()
    throws mde_form_exception
    {
        m_log.debug( "mde_custom_profile_add_back_request::afterRenderingForm()");
        super.afterRenderingForm();
        try
        {
            //m_out.println( "<h1>After Form Rendering</h1>");
            m_out.println( "<div class=\"example-table\">");
            m_out.println( "<table cellspacing=\"0\" border=\"0\">");
            m_out.println( "<tr>");
                m_out.println( "<td colspan=\"5\">");
                    m_out.println( "<b>Examples:</b>");
                m_out.println( "</td>");
            m_out.println( "</tr>");
            m_out.println( "<span class=\"lower-line\">");
            m_out.println( "<tr>");
                m_out.println( "<td width=\"40px\">&nbsp;</td>");
                m_out.println( "<td>Profile Type</td>");
                m_out.println( "<td>Ship U of M</td>");
                m_out.println( "<td>ROM Per Carton</td>");
                m_out.println( "<td>ROM Per Display</td>");
            m_out.println( "</tr>");
            m_out.println( "</span>");
            m_out.println( "<tr>");
                m_out.println( "<td width=\"40px\">&nbsp;</td>");
                m_out.println( "<td>ROM</td>");
                m_out.println( "<td>40</td>");
                m_out.println( "<td>40</td>");
                m_out.println( "<td>0</td>");
            m_out.println( "</tr>");
            m_out.println( "<tr>");
                m_out.println( "<td width=\"40px\">&nbsp;</td>");
                m_out.println( "<td>Display</td>");
                m_out.println( "<td>1</td>");
                m_out.println( "<td>0</td>");
                m_out.println( "<td>150</td>");
            m_out.println( "</tr>");
            m_out.println( "<tr>");
                m_out.println( "<td width=\"40px\">&nbsp;</td>");
                m_out.println( "<td>Clipstrip</td>");
                m_out.println( "<td>3</td>");
                m_out.println( "<td>72</td>");
                m_out.println( "<td>24</td>");
            m_out.println( "</tr>");
            m_out.println( "</table>");
            m_out.println( "</div>");
        }
        catch( Exception e)
        { throw new mde_form_exception( m_scrn, e.getMessage()); }
    }
}


wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_custom_profile_add_back_request (session, request, response, out);
l_main.execute();
%>
