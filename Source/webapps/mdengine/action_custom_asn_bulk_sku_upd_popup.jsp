<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " hide_branding=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp0  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    l_db   = new mde_custom_page (l_page, l_out);

    l_out.println( "<div class=\"screen-description\">This is a popup</div>");
    
    
    l_out.println( "<form action=\"action_custom_asn_bulk_sku_upd_popup_p.jsp\" method=\"POST\" name=\"main\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_0\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_1\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_10\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_11\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_12\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_13\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_14\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_15\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_16\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_17\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_18\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_19\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_2\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_20\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_21\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_22\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_23\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_24\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_25\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_26\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_27\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_28\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_29\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_3\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_30\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_31\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_32\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_33\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_34\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_35\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_36\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_37\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_38\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_39\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_4\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_5\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_6\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_7\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_8\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"ACTION_9\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"BUSINESS_UNIT\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"COST_CENTER\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_0\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_1\"  value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_10\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_11\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_12\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_13\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_14\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_15\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_16\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_17\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_18\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_19\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_2\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_20\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_21\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_22\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_23\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_24\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_25\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_26\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_27\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_28\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_29\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_3\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_30\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_31\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_32\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_33\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_34\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_35\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_36\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_37\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_38\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_39\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_4\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_5\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_6\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_7\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_8\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"EMAIL_9\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"OWNER\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"RFS_DATE\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"SKU_LIST\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"STAKE_HOLDER\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_0\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_1\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_10\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_11\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_12\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_13\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_14\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_15\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_16\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_17\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_18\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_19\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_2\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_20\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_21\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_22\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_23\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_24\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_25\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_26\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_27\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_28\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_29\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_3\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_30\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_31\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_32\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_33\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_34\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_35\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_36\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_37\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_38\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_39\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_4\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_5\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_6\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_7\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_8\" value=\"\">");
    l_out.println( "<input type=\"HIDDEN\" name=\"TYPE_9\" value=\"\">");
    l_out.println( "</form>");

    l_out.println( "<script language=\"JavaScript\">");
    l_out.println( "document.main.ACTION_0.value = opener.document.pstmain.ACTION_0.value;");
    l_out.println( "document.main.ACTION_1.value = opener.document.pstmain.ACTION_1.value;");
    l_out.println( "document.main.ACTION_10.value = opener.document.pstmain.ACTION_10.value;");
    l_out.println( "document.main.ACTION_11.value = opener.document.pstmain.ACTION_11.value;");
    l_out.println( "document.main.ACTION_12.value = opener.document.pstmain.ACTION_12.value;");
    l_out.println( "document.main.ACTION_13.value = opener.document.pstmain.ACTION_13.value;");
    l_out.println( "document.main.ACTION_14.value = opener.document.pstmain.ACTION_14.value;");
    l_out.println( "document.main.ACTION_15.value = opener.document.pstmain.ACTION_15.value;");
    l_out.println( "document.main.ACTION_16.value = opener.document.pstmain.ACTION_16.value;");
    l_out.println( "document.main.ACTION_17.value = opener.document.pstmain.ACTION_17.value;");
    l_out.println( "document.main.ACTION_18.value = opener.document.pstmain.ACTION_18.value;");
    l_out.println( "document.main.ACTION_19.value = opener.document.pstmain.ACTION_19.value;");
    l_out.println( "document.main.ACTION_2.value = opener.document.pstmain.ACTION_2.value;");
    l_out.println( "document.main.ACTION_20.value = opener.document.pstmain.ACTION_20.value;");
    l_out.println( "document.main.ACTION_21.value = opener.document.pstmain.ACTION_21.value;");
    l_out.println( "document.main.ACTION_22.value = opener.document.pstmain.ACTION_22.value;");
    l_out.println( "document.main.ACTION_23.value = opener.document.pstmain.ACTION_23.value;");
    l_out.println( "document.main.ACTION_24.value = opener.document.pstmain.ACTION_24.value;");
    l_out.println( "document.main.ACTION_25.value = opener.document.pstmain.ACTION_25.value;");
    l_out.println( "document.main.ACTION_26.value = opener.document.pstmain.ACTION_26.value;");
    l_out.println( "document.main.ACTION_27.value = opener.document.pstmain.ACTION_27.value;");
    l_out.println( "document.main.ACTION_28.value = opener.document.pstmain.ACTION_28.value;");
    l_out.println( "document.main.ACTION_29.value = opener.document.pstmain.ACTION_29.value;");
    l_out.println( "document.main.ACTION_3.value = opener.document.pstmain.ACTION_3.value;");
    l_out.println( "document.main.ACTION_30.value = opener.document.pstmain.ACTION_30.value;");
    l_out.println( "document.main.ACTION_31.value = opener.document.pstmain.ACTION_31.value;");
    l_out.println( "document.main.ACTION_32.value = opener.document.pstmain.ACTION_32.value;");
    l_out.println( "document.main.ACTION_33.value = opener.document.pstmain.ACTION_33.value;");
    l_out.println( "document.main.ACTION_34.value = opener.document.pstmain.ACTION_34.value;");
    l_out.println( "document.main.ACTION_35.value = opener.document.pstmain.ACTION_35.value;");
    l_out.println( "document.main.ACTION_36.value = opener.document.pstmain.ACTION_36.value;");
    l_out.println( "document.main.ACTION_37.value = opener.document.pstmain.ACTION_37.value;");
    l_out.println( "document.main.ACTION_38.value = opener.document.pstmain.ACTION_38.value;");
    l_out.println( "document.main.ACTION_39.value = opener.document.pstmain.ACTION_39.value;");
    l_out.println( "document.main.ACTION_4.value = opener.document.pstmain.ACTION_4.value;");
    l_out.println( "document.main.ACTION_5.value = opener.document.pstmain.ACTION_5.value;");
    l_out.println( "document.main.ACTION_6.value = opener.document.pstmain.ACTION_6.value;");
    l_out.println( "document.main.ACTION_7.value = opener.document.pstmain.ACTION_7.value;");
    l_out.println( "document.main.ACTION_8.value = opener.document.pstmain.ACTION_8.value;");
    l_out.println( "document.main.ACTION_9.value = opener.document.pstmain.ACTION_9.value;");
    l_out.println( "document.main.BUSINESS_UNIT.value = opener.document.pstmain.BUSINESS_UNIT.value;");
    l_out.println( "document.main.COST_CENTER.value = opener.document.pstmain.COST_CENTER.value;");
    l_out.println( "document.main.EMAIL_0.value = opener.document.pstmain.EMAIL_0.value;");
    l_out.println( "document.main.EMAIL_1.value = opener.document.pstmain.EMAIL_1.value;");
    l_out.println( "document.main.EMAIL_10.value = opener.document.pstmain.EMAIL_10.value;");
    l_out.println( "document.main.EMAIL_11.value = opener.document.pstmain.EMAIL_11.value;");
    l_out.println( "document.main.EMAIL_12.value = opener.document.pstmain.EMAIL_12.value;");
    l_out.println( "document.main.EMAIL_13.value = opener.document.pstmain.EMAIL_13.value;");
    l_out.println( "document.main.EMAIL_14.value = opener.document.pstmain.EMAIL_14.value;");
    l_out.println( "document.main.EMAIL_15.value = opener.document.pstmain.EMAIL_15.value;");
    l_out.println( "document.main.EMAIL_16.value = opener.document.pstmain.EMAIL_16.value;");
    l_out.println( "document.main.EMAIL_17.value = opener.document.pstmain.EMAIL_17.value;");
    l_out.println( "document.main.EMAIL_18.value = opener.document.pstmain.EMAIL_18.value;");
    l_out.println( "document.main.EMAIL_19.value = opener.document.pstmain.EMAIL_19.value;");
    l_out.println( "document.main.EMAIL_2.value = opener.document.pstmain.EMAIL_2.value;");
    l_out.println( "document.main.EMAIL_20.value = opener.document.pstmain.EMAIL_20.value;");
    l_out.println( "document.main.EMAIL_21.value = opener.document.pstmain.EMAIL_21.value;");
    l_out.println( "document.main.EMAIL_22.value = opener.document.pstmain.EMAIL_22.value;");
    l_out.println( "document.main.EMAIL_23.value = opener.document.pstmain.EMAIL_23.value;");
    l_out.println( "document.main.EMAIL_24.value = opener.document.pstmain.EMAIL_24.value;");
    l_out.println( "document.main.EMAIL_25.value = opener.document.pstmain.EMAIL_25.value;");
    l_out.println( "document.main.EMAIL_26.value = opener.document.pstmain.EMAIL_26.value;");
    l_out.println( "document.main.EMAIL_27.value = opener.document.pstmain.EMAIL_27.value;");
    l_out.println( "document.main.EMAIL_28.value = opener.document.pstmain.EMAIL_28.value;");
    l_out.println( "document.main.EMAIL_29.value = opener.document.pstmain.EMAIL_29.value;");
    l_out.println( "document.main.EMAIL_3.value = opener.document.pstmain.EMAIL_3.value;");
    l_out.println( "document.main.EMAIL_30.value = opener.document.pstmain.EMAIL_30.value;");
    l_out.println( "document.main.EMAIL_31.value = opener.document.pstmain.EMAIL_31.value;");
    l_out.println( "document.main.EMAIL_32.value = opener.document.pstmain.EMAIL_32.value;");
    l_out.println( "document.main.EMAIL_33.value = opener.document.pstmain.EMAIL_33.value;");
    l_out.println( "document.main.EMAIL_34.value = opener.document.pstmain.EMAIL_34.value;");
    l_out.println( "document.main.EMAIL_35.value = opener.document.pstmain.EMAIL_35.value;");
    l_out.println( "document.main.EMAIL_36.value = opener.document.pstmain.EMAIL_36.value;");
    l_out.println( "document.main.EMAIL_37.value = opener.document.pstmain.EMAIL_37.value;");
    l_out.println( "document.main.EMAIL_38.value = opener.document.pstmain.EMAIL_38.value;");
    l_out.println( "document.main.EMAIL_39.value = opener.document.pstmain.EMAIL_39.value;");
    l_out.println( "document.main.EMAIL_4.value = opener.document.pstmain.EMAIL_4.value;");
    l_out.println( "document.main.EMAIL_5.value = opener.document.pstmain.EMAIL_5.value;");
    l_out.println( "document.main.EMAIL_6.value = opener.document.pstmain.EMAIL_6.value;");
    l_out.println( "document.main.EMAIL_7.value = opener.document.pstmain.EMAIL_7.value;");
    l_out.println( "document.main.EMAIL_8.value = opener.document.pstmain.EMAIL_8.value;");
    l_out.println( "document.main.EMAIL_9.value = opener.document.pstmain.EMAIL_9.value;");
    l_out.println( "document.main.OWNER.value = opener.document.pstmain.OWNER.value;");
    l_out.println( "document.main.RFS_DATE.value = opener.document.pstmain.RFS_DATE.value;");
    l_out.println( "document.main.SKU_LIST.value = opener.document.pstmain.SKU_LIST.value;");
    l_out.println( "document.main.STAKE_HOLDER.value = opener.document.pstmain.STAKE_HOLDER.value;");
    l_out.println( "document.main.TYPE_0.value = opener.document.pstmain.TYPE_0.value;");
    l_out.println( "document.main.TYPE_1.value = opener.document.pstmain.TYPE_1.value;");
    l_out.println( "document.main.TYPE_10.value = opener.document.pstmain.TYPE_10.value;");
    l_out.println( "document.main.TYPE_11.value = opener.document.pstmain.TYPE_11.value;");
    l_out.println( "document.main.TYPE_12.value = opener.document.pstmain.TYPE_12.value;");
    l_out.println( "document.main.TYPE_13.value = opener.document.pstmain.TYPE_13.value;");
    l_out.println( "document.main.TYPE_14.value = opener.document.pstmain.TYPE_14.value;");
    l_out.println( "document.main.TYPE_15.value = opener.document.pstmain.TYPE_15.value;");
    l_out.println( "document.main.TYPE_16.value = opener.document.pstmain.TYPE_16.value;");
    l_out.println( "document.main.TYPE_17.value = opener.document.pstmain.TYPE_17.value;");
    l_out.println( "document.main.TYPE_18.value = opener.document.pstmain.TYPE_18.value;");
    l_out.println( "document.main.TYPE_19.value = opener.document.pstmain.TYPE_19.value;");
    l_out.println( "document.main.TYPE_2.value = opener.document.pstmain.TYPE_2.value;");
    l_out.println( "document.main.TYPE_20.value = opener.document.pstmain.TYPE_20.value;");
    l_out.println( "document.main.TYPE_21.value = opener.document.pstmain.TYPE_21.value;");
    l_out.println( "document.main.TYPE_22.value = opener.document.pstmain.TYPE_22.value;");
    l_out.println( "document.main.TYPE_23.value = opener.document.pstmain.TYPE_23.value;");
    l_out.println( "document.main.TYPE_24.value = opener.document.pstmain.TYPE_24.value;");
    l_out.println( "document.main.TYPE_25.value = opener.document.pstmain.TYPE_25.value;");
    l_out.println( "document.main.TYPE_26.value = opener.document.pstmain.TYPE_26.value;");
    l_out.println( "document.main.TYPE_27.value = opener.document.pstmain.TYPE_27.value;");
    l_out.println( "document.main.TYPE_28.value = opener.document.pstmain.TYPE_28.value;");
    l_out.println( "document.main.TYPE_29.value = opener.document.pstmain.TYPE_29.value;");
    l_out.println( "document.main.TYPE_3.value = opener.document.pstmain.TYPE_3.value;");
    l_out.println( "document.main.TYPE_30.value = opener.document.pstmain.TYPE_30.value;");
    l_out.println( "document.main.TYPE_31.value = opener.document.pstmain.TYPE_31.value;");
    l_out.println( "document.main.TYPE_32.value = opener.document.pstmain.TYPE_32.value;");
    l_out.println( "document.main.TYPE_33.value = opener.document.pstmain.TYPE_33.value;");
    l_out.println( "document.main.TYPE_34.value = opener.document.pstmain.TYPE_34.value;");
    l_out.println( "document.main.TYPE_35.value = opener.document.pstmain.TYPE_35.value;");
    l_out.println( "document.main.TYPE_36.value = opener.document.pstmain.TYPE_36.value;");
    l_out.println( "document.main.TYPE_37.value = opener.document.pstmain.TYPE_37.value;");
    l_out.println( "document.main.TYPE_38.value = opener.document.pstmain.TYPE_38.value;");
    l_out.println( "document.main.TYPE_39.value = opener.document.pstmain.TYPE_39.value;");
    l_out.println( "document.main.TYPE_4.value = opener.document.pstmain.TYPE_4.value;");
    l_out.println( "document.main.TYPE_5.value = opener.document.pstmain.TYPE_5.value;");
    l_out.println( "document.main.TYPE_6.value = opener.document.pstmain.TYPE_6.value;");
    l_out.println( "document.main.TYPE_7.value = opener.document.pstmain.TYPE_7.value;");
    l_out.println( "document.main.TYPE_8.value = opener.document.pstmain.TYPE_8.value;");
    l_out.println( "document.main.TYPE_9.value = opener.document.pstmain.TYPE_9.value;");
    l_out.println( "document.main.submit();");
    l_out.println( "</script>");

    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
//catch( wds_matrix_exception e)
//{
//    //=========================================================================
//    // This will trap any of the matrix and vector functions used in loading
//    // the form.
//    //=========================================================================
//    String l_errMsg = e.getMessage();
//    l_out.println( "<div class=\"known-exception-text\">");
//    if( l_errMsg.indexOf( "|") != -1)
//    {
//        Vector l_messages = wds_utils.split( l_errMsg, "|");
//        l_out.println( "<ul>");
//        for( int i = 0; i < l_messages.size(); ++i)
//            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
//        l_out.println( "</ul>");
//
//    }
//    else
//        l_out.println( l_errMsg);
//    l_out.println( "</div>");
//
//    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
//    l_out.add_skin();
//}
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    l_out.println( "<h2>wds_xml_session_exception</h2>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    wds_html_page.forwardURL( session, request, response, out, "logon.jsp");
    l_out.add_skin();
}
catch( Exception e)
{
    l_out.println( "<h2>System Error</h2>");
    l_out.println( "<div class=\"known-exception-text\">"
                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                 + "</div>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    l_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
}
finally
{
    if( l_sp0 != null)
        l_sp0.closeStmt();
    if( l_db != null)
       l_db.close();
}
%>
