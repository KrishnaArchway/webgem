package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import java.io.*;
import java.util.Vector;
import java.text.*;

public class wds_money extends wds_text
{
    //=========================================================================
    // Constructor
    //=========================================================================

    /**
     * Constructor
     *
     * @param a_form      The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text      The text label for the HTML input form element
     * @param a_name      The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val       If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required  If <b>true</b> then the user must enter a value in this field to submit the form.
     */
    public wds_money( wds_form    a_form
                    , boolean     a_read_only
                    , String      a_text
                    , String      a_name
                    , String      a_val
                    , boolean     a_required
                    , int         a_size)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_size);
        //m_widgetText = "$";
    }

    public void render()
    throws wds_stream_exception
    {
        m_log.debug( "wds_money::render: enter");
        
        if( isNet47Compatible() )
        {
			if( read_only() == true )
            	form().out().print( "<span class=\"read-only-value\">" + fmt_Money( val()) + "</span>");
        	else
            	super.render();
        }
        else
        {
        	setVal( fmt_Money1( val()) );
           	super.render();
        }
    }
    
    /**
     * Format the Money displayed.
     */
    public static String fmt_Money( String a_str)
    {
        if( a_str.length() == 0)
            return "-";
            
        Vector l_parts = wds_utils.split( a_str, ".");
        String l_dollars = "";
        String l_cents   = "";
        if( l_parts.size() == 1)
        {
            l_dollars = a_str;
            l_cents   = "00";
        }
        else if( l_parts.size() == 2)
        {
            l_dollars = (String)l_parts.get( 0);
            l_cents   = (String)l_parts.get( 1);
            if( l_cents.length() == 1)
                l_cents += "0";
        }
        return "$" + l_dollars + "." + l_cents;
    }
    
    /**
     * Format the Money displayed.
     */
    private String fmt_Money1( String a_str)
    {
    	try
        {
            if( a_str.equals("") ) return a_str;
            
    		double money = Double.valueOf(a_str).doubleValue();
            DecimalFormat df = new DecimalFormat( "#0.00" );
            String ms = df.format(money);
            return( ms );
    	}
        catch ( Exception e )
        {
        	return a_str + " err";
        }
    }
    
    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.MONEY_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemMoney"); }
}
