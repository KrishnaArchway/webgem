<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>

<script >
<!--
function OnBlurtarangSCutomScript( p_obj)
{
    alert( 'cp2');    
}
-->
</script>

<%
//==============================================================================
// Custom screen for GM Scrap
//
// 1. We want to change the link text based on screen we are on:
//
//		508 - Search
//		509 - Search Results
//
// 2. If the scrap drop down is picked we want to turn off/on other fields:
//
//	      psScrapType = "Scrap Down To"              then psScrapQTY is used
//		  psScrapType = "Scrap All but Leave Active" then psImmedFlag is used
//
//==============================================================================

class mde_action_input_proc_request_JS extends mde_action_input_proc_request 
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
    public mde_action_input_proc_request_JS( HttpSession          a_session
                                           , HttpServletRequest   a_request
                                           , HttpServletResponse  a_response
                                           , JspWriter            a_out
                                           )
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
    }

    /**
     * This will call the super class.
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        // We want to add some javascript before rendering
        wds_element l_e = null;
        try
        {
			// Check to see if we are the right screen 

            m_pres.sdebug( "<h1>m_SCRN_ID: " + m_SCRN_ID + "</h1>");

			a_form.setSubmitButtonText("Send Request");

            //l_e = a_form.get_element( "K_0_START_DATE"); // it is the second control
            //l_e.setMoreAttrib( " onBlur=\"alert('cp1'); tarangSCutomScript( this); \" ");
        }
        catch( Exception e) { throw new mde_form_exception (m_scrn, e.getMessage()); }
        try
        {
            m_pres.sdebug( "<h1>Overloading beforeRenderingForm</h1>");
          //  m_pres.sdebug( "<h1>element_name: " + l_e.name() + "</h1>");
          //  m_pres.sdebug( "<h1>getMoreAttrib: " + l_e.getMoreAttrib() + "</h1>");
        }
        catch( Exception e) { throw new mde_form_exception (m_scrn, e.getMessage()); }
        super.beforeRenderingForm( a_form);
    }
	
}
wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_input_proc_request_JS (session, request, response, out);
l_main.execute();
%>
