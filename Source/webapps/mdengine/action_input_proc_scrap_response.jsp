<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<script >
<!--
function changeScrapType( p_element)
{
    dalert( 'changeScrapType: enter');
    dalert( 'changeScrapType: current value: ' + p_element.value);
    if( p_element.value == 'S')
    {
        p_element.form.PSSCRAPQTY.focus();
        p_element.form.PSSCRAPQTY.select();
        
        p_element.form.PSSCRAPQTY.style.backgroundColor = '#FFFFCC';
        p_element.form.PSIMMEDFLAG.style.backgroundColor = 'white';
    }
    else if( p_element.value == 'A')
    {
        p_element.form.PSSCRAPQTY.style.backgroundColor = 'white';
        p_element.form.PSIMMEDFLAG.style.backgroundColor = '#FFFFCC';
        if( confirm( 'Does this need to be done immediately?\r\n\r\n- OK Means it does\r\n- Cancel means it does not')) 
            p_element.form.PSIMMEDFLAG.checked = true;
        else
            p_element.form.PSIMMEDFLAG.checked = false;
    }
    else
    {
        p_element.form.PSSCRAPQTY.style.backgroundColor = 'white';
        p_element.form.PSIMMEDFLAG.style.backgroundColor = 'white';
        p_element.form.PSIMMEDFLAG.checked = false;
    }
}

function moremainChecks( p_form, p_force)
{
    dalert( 'moremainChecks: enter');
    var l_err     = '';

    if( p_force != null)
        return '';
        
    if(    (p_form.PSSCRAPTYPE.value == 'S')
        && (p_form.PSSCRAPQTY.value == ''))
    {
        p_form.PSSCRAPQTY.style.backgroundColor = '#FFFFCC';
        p_form.PSIMMEDFLAG.style.backgroundColor = 'white';
        l_err = 'If "Scrap Type" is "Scrap Down To", then\r\nthe "Scrap To Quantity" must be entered.';
        p_form.PSSCRAPQTY.focus();
        p_form.PSSCRAPQTY.select();
    }
    if(    (p_form.PSSCRAPTYPE.value != 'A')
        && (p_form.PSIMMEDFLAG.checked))
    {
        l_err = 'The "Do it Immediately?" field only applies if\r\n"Scrap Type" is "Scrap All but Leave Active"';
        p_form.PSIMMEDFLAG.focus();
    }
    if(    (p_form.PSSCRAPTYPE.value != 'S')
        && (p_form.PSSCRAPQTY.value != ''))
    {
        //if( confirm( 'The "Scrap To Quantity" field only applies\r\nif "Scrap Type" is "Scrap Down To"\r\n\r\nWould you like to reset the "Scrap To Quantity" field?'))
        //    p_form.PSSCRAPQTY.value = '';
        //else
        //{
            l_err = 'The "Scrap To Quantity" field only applies\r\nif "Scrap Type" is "Scrap Down To"';
            p_form.PSIMMEDFLAG.focus();
        //}
    }
    return l_err;
}
-->
</script>
<%
class mde_action_input_proc_scrap_response
extends mde_action_input_proc_response
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /**
     * Default constructor.
     */
    public mde_action_input_proc_scrap_response( HttpSession          a_session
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
    
    public wds_form get_new_wds_form( wds_stream a_out, String a_form_name, String a_action)
    throws mde_form_exception
    { 
        wds_form l_form = null;
        
        try
        {
            wds_sstream  l_out = new wds_sstream ();
            
            wds_query l_image_results = m_pres.db().select( "select b.image_id,b.image_name "
                                                          + "from nomenclature a "
                                                          + ", images b "
                                                          + "where a.stock_number = '" + m_page.getParameterString( "PSSTOCKNUMBER") + "' " 
                                    //                    + "and a.client = '1' "
                                                          + "and b.valid_flag = 'Y' "
                                                          + "and a.nomenclature_id = b.nomenclature_id "
                                       //                 + "and b.image_type='T' "
                                                          );
  	        if( m_page.isDebug()) l_image_results.dump( l_out);
            
            //if( m_page.isDebug()) l_out.println( "<p><b>SQL</b>: " + m_pres.db().sql() + "</p>");
            if( l_image_results.num_rows() == 1)
            {
            	String l_ext = wds_utils.rightMost( l_image_results.col( 0, 1).getString(), ".");
            	if(    (!l_ext.toUpperCase().equals( "JPG"))
                	&& (!l_ext.toUpperCase().equals( "GIF")))
                	l_out.println( "<h5>Image Name must have GIF or JPG extension.  Right now it's " + l_ext.toUpperCase() + "</h5>");
                else
                	l_out.println( "<img src=\"" + m_page.properties().nomn_upload_url() + "/" + l_image_results.col( 0, 0).getInt() + "." + l_ext + "\" "
                  	                //+ "height=\"45\" "
                    	              //+ "width=\"45\" "
                        	          + "border=\"0\"/>");
            }                      
            else
                l_out.println( "<h5>No Image Available</h5>");

            // Do Nothing
            m_log.debug( "action_input_proc_scrap_response::get_new_wds_form: enter");
            l_form = new wds_form_2_cols_to_1 ( a_out
                                              , a_form_name
                                              , a_action
                                              , l_out
                                              , 12
                                              );
            //l_form.setBorder( 2);
        }
        catch( Exception e)
        { throw new mde_form_exception (m_scrn, e.getMessage()); }

        return l_form;
    }

    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        try
        {
            wds_element l_elem = a_form.get_element( "PSSCRAPTYPE");
            if( l_elem == null)
                throw new mde_form_exception( m_scrn, "** UNEXPECTED: Could not find element PSSCRAPTYPE");
            
            l_elem.setMoreAttrib( " onChange=\"changeScrapType( this);\" ");
        }
        catch( Exception e)
        { throw new mde_form_exception (m_scrn, e.getMessage()); }
        // Do Nothing
    }
}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_input_proc_scrap_response (session, request, response, out);
l_main.execute();
%>
