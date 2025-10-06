<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    var l_errs = new Array ();
    dalert( 'moreMainChecks Called p_force: ' + ( p_force == null
                                                ? 'null'
                                                : ( p_force == true
                                                  ? 'true'
                                                  : 'false')));

    if( p_force != null)
        return '';
        
    if(    (p_form.K_0_MESSAGE_TYPE.value == 'I')
        && (p_form.K_0_MESSAGE_HEADER.value.length > 0))
        l_errs.push( 'The "Message Hader" must be blank when the "Message Type" is "I-MANAGE".');

    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '   - \r\n')
          : '';
}


  function isDate(p_Expression){
	return !isNaN(new Date(p_Expression));
}


// REQUIRES: isDate()
function dateAdd(p_Interval, p_Number, p_Date){
        
        dalert(p_Date);
	if(!isDate(p_Date))
    {
        alert( "invalid date: '" + p_Date + "'");
        return "";
    }
	if(isNaN(p_Number))
    {
        alert( "invalid number: '" + p_Number + "'");
        return "";
    }	

	p_Number = new Number(p_Number);
	var dt = new Date(p_Date);
	switch(p_Interval.toLowerCase()){
		case "yyyy": {// year
			dt.setFullYear(dt.getFullYear() + p_Number);
			break;
		}
		case "q": {		// quarter
			dt.setMonth(dt.getMonth() + (p_Number*3));
			break;
		}
		case "m": {		// month
			dt.setMonth(dt.getMonth() + p_Number);
			break;
		}
		case "y":		// day of year
		case "d":		// day
		case "w": {		// weekday
			dt.setDate(dt.getDate() + p_Number);
			break;
		}
		case "ww": {	// week of year
			dt.setDate(dt.getDate() + (p_Number*7));
			break;
		}
		case "h": {		// hour
			dt.setHours(dt.getHours() + p_Number);
			break;
		}
		case "n": {		// minute
			dt.setMinutes(dt.getMinutes() + p_Number);
			break;
		}
		case "s": {		// second
			dt.setSeconds(dt.getSeconds() + p_Number);
			break;
		}
		case "ms": {		// second
			dt.setMilliseconds(dt.getMilliseconds() + p_Number);
			break;
		}
		default: {
			return "invalid interval: '" + p_Interval + "'";
		}
	}
        
	return dt.getMonth() + 1 + "/" + dt.getDate() + "/" + dt.getYear();
}
function tarangSCutomScript( p_obj)
{
    dalert( 'cp2');    
    if(    (document.main.K_0_MESSAGE_TYPE.value == 'D')
        || (document.main.K_0_MESSAGE_TYPE.value == 'S'))
    {
        dalert( 'cp2a');    
        document.main.K_0_END_DATE.value = dateAdd('m',1,document.main.K_0_START_DATE.value);
    }
}
-->
</script>
<%


class mde_action_update_gm_msg_request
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
    public mde_action_update_gm_msg_request( HttpSession          a_session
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
        try
        {
            l_e = a_form.get_element( "K_0_START_DATE"); // it is the second control
            l_e.setMoreAttrib( " onBlur=\"dalert('cp1'); tarangSCutomScript( this); \" ");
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
mde_action_base l_main = new mde_action_update_gm_msg_request (session, request, response, out);
l_main.execute();
%>
