package com.wds.html;


import com.wds.utils.*;


/**
 * This class is for the cost center.  It is a trivial implementation
 * extending the wds_text_split class.
 */
public class wds_cost_cntr extends wds_text_split // wds_text
{
    //=========================================================================
    //=========================================================================
    // CONSTRUCTORS
    //=========================================================================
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
     *
     * @see   wds_text
     */
    public wds_cost_cntr( wds_form    a_form
                        , boolean     a_read_only
                        , String      a_text
                        , String      a_name
                        , String      a_val
                        , boolean     a_required)
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required
             , null
             , "-"
             , true);
        setSizes( m_sizes);        
    }
    
    //public String onKeyUpBefore()
    //{
    //    return "if( typeof(this['onKeyUp_" + form().form_name() + "_" + name() + "']) != 'undefined' "
    //         + "? typeof(this['onKeyUp_" + form().form_name() + "_" + name() + "']) == 'function' "
    //         + ": false) "
    //            + " onKeyUp_" + form().form_name() + "_" + name() + "( this);"
    //         ;
    //}

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.COST_CENTER; }
    
    //ARCHGM 862
    //Long story.  They want to change it back.
	public void render()
    throws wds_stream_exception
    {              
    	super.render();    	
    	
    	String l_str = "Upper Case, No Spaces or Dashes";
		form().out().print( "<span class=\"input-help-text\">");
       	form().out().print(l_str);
       	form().out().println( "</span>");    	
       	
//        if (m_format_sizes == null)
//            throw new wds_stream_exception ("wds_cost_cntr::render was called without setSizes having been called.");
//
//        m_log.debug( "wds_cost_cntr::render: enter");
//		
//        int l_totalFieldSize = 0;
//		for (int x=0; x < m_format_sizes.length; x++)
//            l_totalFieldSize += m_format_sizes[ x];        
//       
//
//        if(    (val().length() != l_totalFieldSize)
//            && (val().length() != 0)
//          )
//           	form().out().print( "<span class=\"read-only-value\">** WIDGET ERROR: LENGTH MISMATCH: \"" + val() + "\" length " + val().length() + "</span>");
//        else 
//        {
//            int l_iOffset = 0;
//            if( val().length() != 0)
//            {
//               	form().out().print( "<span class=\"input-help-text\">");
//                for (int x = 0; x < m_format_sizes.length; ++x)
//                {
//                    if( x > 0)
//                        form().out().print( m_seperator);
//                    form().out().print( val().substring( l_iOffset, l_iOffset + m_format_sizes[ x]));
//                    l_iOffset += m_format_sizes[ x];
//                }
//           	    form().out().println( "</span>");
//            }
//            else
//            {
//            	form().out().print( "<span class=\"input-help-text\">");
//            	form().out().print(l_str);
//            	form().out().println( "</span>");
//            }
//        }    		
        
    }	

    public void client_js()
    throws wds_stream_exception
    {
        if( read_only() == false)
        {
            form().out().println( "var l_ary_" + form().form_name() + "_" + name() + " = new Array ();");
            for( int i = 0; i < m_sizes.length; ++i)
                form().out().println( "l_ary_" + form().form_name() + "_" + name() + ".push( document." + form().form_name() + "." + name() + i + ");");

            form().out().println( "l_str = CheckCostCntr( l_ary_" + form().form_name() + "_" + name() 
	    			                                  + ", document.pst" + form().form_name() + "." + name()
		    		                                  + ", \"" + text() + "\""
                                                      + ", " + (required() == true ? "true" : "false")
                                                      + ");\n"
                                + "if( l_str.length > 0)\n"
                                + "{\n"
                                + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"
                                + "    g_bErrorInForm = true;\n"
                                + "}\n"
                                );
        }
    }

    private int[] m_sizes = {2,4,5,5,3,3,4};
    //ARCHGM 862
    //private int[] m_sizes = {26};
    private int[] m_format_sizes = {2,4,5,5,3,3,4};
    protected String    m_seperator = "-";
}
