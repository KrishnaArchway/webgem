<%@ page import="com.wds.html.*
,com.wds.mde_aol.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<script >
function moref3Checks( p_form, p_force)
{
    var l_errs = new Array ();
    xalert( 'moref3Checks Called p_force: ' + ( p_force == null
                                              ? 'null'
                                              : ( p_force == true
                                                ? 'true'
                                                : 'false')));

    if( p_force == true)
        return '';
        
    var i = 0;
    var l_iCount = 0;
    var l_iFixedQty = 0;
    for( i = 0; i < p_form.elements.length; i += 6)
    {
        var l_sku_value              = p_form.elements[ i + 0].value;
        var l_ship_profile_qty_value = p_form.elements[ i + 4].value;    
        var l_fixed_qty_value        = p_form.elements[ i + 5].value;
        
        xalert( 'i = ' + i
              + ' l_sku_value: ' + l_sku_value
              + ' l_ship_profile_qty_value: ' + l_ship_profile_qty_value
              + ' l_fixed_qty_value: ' + l_fixed_qty_value);
        
        if( l_sku_value != '')
        {
            if(    (l_ship_profile_qty_value == 'N')
                && (l_fixed_qty_value == ''))
                l_errs.push( 'For Stock Number ' + l_sku_value + ', Either "Ship Profile Qty" needs to be checked, or a "Fixed Qty" needs to be enetered.');
            ++l_iCount;
            if( l_fixed_qty_value != '')
                ++l_iFixedQty;
        }
    }
    
    if( l_iCount == 0)
        l_errs.push( 'You need to enter in at least one stock number');
    //else if( l_iFixedQty == 0)
    //    l_errs.push( 'You need to enter in at least one stock number that has a "Fixed Qty" entered.');
    
    return  l_errs.length > 0
          ? ('   - ' + l_errs.join( '\r\n   - '))
          : '';
}
</script>
<%
wds_xml_properties.initialize( getServletConfig());
mde_action_custom_base l_main = new mde_action_aol_manual_ord_search (session, request, response, out);
l_main.execute();
%>
