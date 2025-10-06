package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import java.io.*;

import com.wds.utils.wds_stream_exception;


public class wds_srch_text_disp_sku extends wds_srch_text_disp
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
    public wds_srch_text_disp_sku( wds_form       a_form
                                 , boolean        a_read_only
                                 , String         a_text
                                 , String         a_name
                                 , String         a_val
                                 , boolean        a_required
                                 , int            a_size
                                 , String         a_PRES_ID
                                 , String         a_AID
                                 , String         a_prefix
                                 , String         a_dep_control
                                 , wds_oracle_sql a_db
                                 , String         a_user_id)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_size
    	     , a_PRES_ID
             , a_AID
             , a_prefix
             , a_dep_control
             );
        m_db    = a_db;
        m_user_id = a_user_id;
        //m_iRows = 1;  // set by Bob L. as reasonable default for now
    }

    /**
     * Returns nothing.
     */
    protected String buttonOnBlur()
    {
        m_log.debug( "wds_srch_base::buttonOnBlur");
    
        if( m_bRepressValidation)
            return "";
    
        try
        {            
            form().add_init_js( "function ajaxResponse" + name() + "()");
            form().add_init_js( "{");
            form().add_init_js( "    if( l_ajax_" + name() + ".processResults( l_ajax_" + name() + "))");
            form().add_init_js( "    {");
            form().add_init_js( "        //alert( 'In ajaxResponse" + name() + ": trying to set node: ' + l_ajax_" + name() + ".m_xmlhttp.responseText);");
            form().add_init_js( "        var l_root = l_ajax_" + name() + ".m_xmlhttp.responseXML.documentElement;");
            form().add_init_js( "        if( l_root.nodeName == 'stock_number_description')");
            form().add_init_js( "            " + elemName() + "_DISP.value = l_root.firstChild.nodeValue;");
            form().add_init_js( "        else");
            form().add_init_js( "        {");
            form().add_init_js( "            " + buttonOnClick());
            form().add_init_js( "        }");
            form().add_init_js( "    }");
            form().add_init_js( "}");
            form().add_init_js( "var l_ajax_" + name() + " = new wds_ajax( ajaxResponse" + name() + ");");
            
            return " onBlur=\""
                   + "if (    (" + elemNameVal() + ".length > 0) "
                   + "     && (" + elemName()    + "_DISP != null) "
                   + "     && (" + elemNameVal() + " != " + elemName() + "_LAST.value) "
                   + "   ) "
                   + "{ "
                   + "    l_ajax_" + name() + ".loadXMLDoc( '" + properties().http_base() + "/web_services/get_stock_details.jsp?STOCK_NUMBER=' + escape( " + elemNameVal() + ") + '&USER_ID=' + escape( '" + m_user_id + "'));"
                   + "    " + elemName() + "_LAST.value = " + elemNameVal() + ";"
                   + "} "
                   + "\" "
                   ;
        }
        catch( Exception e)
        {
            return super.buttonOnBlur();
        }
                        
    }

    public String setVal( String s)
    {
        if( s.length() > 0)
        {
            // Go get the SKU description for the item entered.
            try
            {
                if( !read_only())
                {                   
                    String l_description = m_db.selectValueString( "select description from nomenclature where stock_number='" + s + "' and client='1'");
                    form().add_init_js( elemName() + "_DISP.value = \"" + l_description.replaceAll( "\"", "&quot;" ) + "\";");
                }
            }
            catch( Exception e)
            { }
        }
        
        return super.setVal( s);
    }
    private  wds_oracle_sql      m_db;
    private  String              m_user_id;
}
