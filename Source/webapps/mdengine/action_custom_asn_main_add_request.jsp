<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.sql.SQLException
,java.io.IOException
,java.lang.ClassNotFoundException
,org.xml.sax.SAXException
,javax.xml.parsers.ParserConfigurationException
,javax.xml.transform.TransformerConfigurationException
,javax.xml.transform.TransformerException
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());

class action_custom_asn_main_add_request
extends mde_action_add_request
{
    public action_custom_asn_main_add_request( HttpSession          a_session
                                             , HttpServletRequest   a_request
                                             , HttpServletResponse  a_response
                                             , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        m_next_page = "action_custom_asn_main_add_request_p.jsp";
    }

    /**
     * This will call the super class.
     */
     
    private String get_columns()
    {
        String l_sql = "select stock_number "
                     + ", status"
                     + ", asn_nomenclature_id"
                     + ", description"
                     + ", unit_of_measure"
                     + ", uofm_quantity"
                     + ", low_water"
                     + ", lead_time"
                     + ", ideal_max_quantity"
                     + ", review_for_scrap_date"
                     + ", sku_type"
                     + ", stakeholder"
                     + ", business_unit"
                     + ", owner"
                     + ", regular_frequency"
                     + ", subscription_item"
                     + ", gm_store_flag"
                     + ", consumer_store_flag"
                     + ", push_only_flag"
                     + ", printed_pod_flag"
                     + ", efulfillment_flag"
                     + ", dropship_flag"
                     + ", kit_flag"
                     + ", comments "
                     ;
        return l_sql;
    }
    
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    , mde_form_exception
    {
      //a_form.addButton( "prev_page",  "< Prev. Page",     "", "");
        
        String l_mode = "[NOT SET]";
        try
        {
            if( !m_page.parameterExists( "self"))
            {
                if( m_page.getParameterString( "MODE").equals( "new"))
                {
                    String l_new_val = m_pres.db().selectValueString( "select asn_nomenclature_id_seq.nextval from dual");
                    wds_element l_elem = a_form.get_element( "K_0_ASN_NOMENCLATURE_ID");
                    l_elem.setVal( l_new_val);
        
                    l_elem = a_form.get_element( "K_0_STATUS");
                    l_elem.setVal( "O");
        
                    l_elem = a_form.get_element( "K_0_STOCK_NUMBER");
                    l_elem.setVal( m_page.getParameterString( "SKU"));
                    l_mode = "new";
                }
                else if( m_page.getParameterString( "MODE").equals( "continue"))
                {
                    wds_query l_query = m_pres.db().select( get_columns() 
                                                          + "from vw_gm_asn_main_page_edit_view "
                                                          + "where stock_number='" + m_page.getParameterString( "SKU") + "' ");
                    a_form.load_values( l_query);
                    l_mode = "continue";
                }
                else if( m_page.getParameterString( "MODE").equals( "edit"))
                {
                    wds_query l_query = m_pres.db().select( get_columns() 
                                                          + "from vw_gm_nomn_main_page_edit_view "
                                                          + "where stock_number='" + m_page.getParameterString( "SKU") + "' ");
                    a_form.load_values( l_query);
                    l_mode = "edit";
                }
            }
            else
                l_mode = m_page.getParameterString( "MODE");
        }
        catch( Exception e)
        { throw new mde_form_exception (m_scrn, e.getMessage()); }
        
      //a_form.addButton( "next_page", "Next Page >", "", "");
        a_form.addButton( "save",      "Next Page",   "", "");
      //a_form.addButton( "exit",      "Exit",        "", "");
        a_form.addButton( "send",      "Send",        "", "");
      //a_form.addButton( "cancel",    "Cancel",      "", "");
        a_form.addButton( "approve",   "Approve",     "", "");
        a_form.addButton( "hold",      "Hold",        "", "");
      //a_form.useLinks();
        a_form.add( new wds_hidden( a_form, "MODE", l_mode));
        a_form.add( new wds_hidden( a_form, wds_form.f_button_field, "submit"));
    }
}

mde_action_base l_main = new action_custom_asn_main_add_request (session, request, response, out);
l_main.execute();

//=============================================================================
// If the page is self called, we need to make sure that the mode is set.
//=============================================================================
if( request.getParameter( "self") != null)
{
%>
<script >
<!--
document.pstmain.MODE.value = '<%= request.getParameter( "MODE") %>';
-->
</script>
<%
}
%>