<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>
<script >
<!--
function Disposition_changed( p_obj)
{
   // need to check disposition, if not R must clear, address
   // if I set Make avalible in e-store no
   if (document.main.K_0_DISPOSITION.value != 'R')
   {
      document.main.K_0_RET_FIRST_NAME.value = "";
      document.main.K_0_RET_LAST_NAME.value = "";
      document.main.K_0_RET_COMPANY.value = ""
      document.main.K_0_RET_ADDRESS1.value ="";
      document.main.K_0_RET_ADDRESS2.value = "";
      document.main.K_0_RET_CITY.value = "";
      document.main.K_0_RET_STATE.value = "";
      document.main.K_0_RET_ZIP_CODE.value = "";
      document.main.K_0_RET_COUNTRY.value = '-null';
      document.main.K_0_RET_PHONE.value = "";
      // clear pstmain items as well
      document.pstmain.K_0_RET_FIRST_NAME.value = "";
      document.pstmain.K_0_RET_LAST_NAME.value = "";
      document.pstmain.K_0_RET_COMPANY.value = "";
      document.pstmain.K_0_RET_ADDRESS1.value = "";
      document.pstmain.K_0_RET_ADDRESS2.value = "";
      document.pstmain.K_0_RET_CITY.value = "";
      document.pstmain.K_0_RET_STATE.value = "";
      document.pstmain.K_0_RET_ZIP_CODE.value = "";
      document.pstmain.K_0_RET_COUNTRY.value = '-null-';
      document.pstmain.K_0_RET_PHONE.value = "";
   } // end clear address
   if (document.main.K_0_DISPOSITION.value == 'I')
   {
      document.main.K_0_INVENTORY_ON_ESTORE.value = 'N';
      document.pstmain.K_0_INVENTORY_ON_ESTORE.value = 'N';
   }// end disposition is I
   else
   {
      document.main.K_0_INVENTORY_ON_ESTORE.value = '-null-';
      document.pstmain.K_0_INVENTORY_ON_ESTORE.value = '-null-';      
   } // end disposition is not I
   
} // end function Disposition_changed   
-->
</script>
<%


class mde_action_update_gm_push_add_sku_request
extends mde_action_update_request
// implements mde_action_interface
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
    public mde_action_update_gm_push_add_sku_request( HttpSession          a_session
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

    /**
     * This will call the super class.
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        // We want to add some javascript before rendering
        wds_element l_e = null;
        wds_stream l_js = new wds_sstream();
        try
        {
            // here add new function to and event on disposition control
            l_e = a_form.get_element( "K_0_DISPOSITION"); // get handle to control to be altered
            l_e.setMoreAttrib( " onChange=\"Disposition_changed( this); \" ");

            // now add more checks to generated javascript for the page
//            m_log.debug ("Before add data to stream");
            l_js.print ("/* custom checks for gm add Item to push order */\n");
            l_js.print ("if ((p_force != null) || (g_bErrorInForm == false)) \n");
            l_js.print ("{ \n");
            l_js.print ("\t /* check that inventory_on_estore only has value if disposition = 'I' */ \n");
            l_js.print ("\t if((document.pstmain.K_0_DISPOSITION.value != 'I') && \n");
            l_js.print ("\t  (document.pstmain.K_0_INVENTORY_ON_ESTORE.value != '-null-')) \n");
            l_js.print ("\t { \n");
            l_js.print ("\t\t g_ErrorString += (g_ErrorCount++) + ') If an item is not placed in inventory, the make available to E-Store flag may not be set!\\n'; \n");
            l_js.print ("\t\t g_bErrorInForm = true; \n");
            l_js.print ("\t }  /* end inventory on estore check */ \n");
            l_js.print ("\t /* check if address is filled in only if disposition = 'R' */ \n");
            l_js.print ("\t if((document.pstmain.K_0_DISPOSITION.value != 'I') && \n");
            l_js.print ("\t  (document.pstmain.K_0_RET_FIRST_NAME.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_LAST_NAME.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_COMPANY.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_ADDRESS1.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_ADDRESS2.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_CITY.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_STATE.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_ZIP_CODE.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_COUNTRY.value == '-null-' || \n");
            l_js.print ("\t   document.pstmain.K_0_RET_PHONE.value.length > 0)) \n");
            l_js.print ("\t { \n");
            l_js.print ("\t\t g_ErrorString += (g_ErrorCount++) + ') If an item is not to be returned, no address may be entered!\\n'; \n");
            l_js.print ("\t\t g_bErrorInForm = true; \n");
            l_js.print ("\t }  /* end address if not return check */ \n");
            l_js.print ("} /* end no error in form */ \n");
            l_js.print ("/* end custom checks for gm add Item to push order */\n");
//            m_log.debug ("After add data to stream, before populate m_extra_js");
            a_form.m_extra_js = l_js.str();
            
        }
        catch( Exception e) { throw new mde_form_exception (m_scrn, e.getMessage()); }
        try
        {
            m_pres.sdebug( "<h1>Overloading beforeRenderingForm</h1>");
            m_pres.sdebug( "<h1>element_name: " + l_e.name() + "</h1>");
            m_pres.sdebug( "<h1>getMoreAttrib: " + l_e.getMoreAttrib() + "</h1>");
        }
        catch( Exception e) { throw new mde_form_exception (m_scrn, e.getMessage()); }
        super.beforeRenderingForm( a_form);
    }
}


wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_update_gm_push_add_sku_request (session, request, response, out);
l_main.execute();
%>
