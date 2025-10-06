package com.wds.html;


import com.wds.utils.*;


/**
 * This class embodies the single text box input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and maxlength can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 */
public class wds_button extends wds_element
{
    //=========================================================================
    //=========================================================================
    // CONSTRUCTORS
    //=========================================================================
    //=========================================================================

    
    /**
     * Constructor
     *
     * @param a_form        The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only   Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text        The text label for the HTML input form element
     * @param a_name        The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val         If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required    If <b>true</b> then the user must enter a value in this field to submit the form.
     * @param a_size        The size of the input text box.
     * @param a_maxlength  The maximum length that can be input by the user.  Please note that this may be greater then the number of characters specified for visual presentation (size).
     *
     * @see   wds_single
     */
    public wds_button( wds_form    a_form                 
                   , String      a_text
                   , String      a_name
                   , String      a_val
                   , boolean     a_required
                   , String      a_OnClick
                   )
    {
        super( a_form
             , false
             , a_text
             , a_name
             , a_val
             , a_required);
        m_onClick = a_OnClick;
        l_class  = "class=\"form-button\"";
        
    }
    public wds_button( wds_form    a_form                 
                       , String    a_text
                       , String    a_name
                       , String    a_val
                       , String	   a_class	
                       , boolean   a_required
                       , String    a_OnClick
                       )
        {
            super( a_form
                 , false
                 , a_text
                 , a_name
                 , a_val
                 , a_required);
            m_onClick = a_OnClick;
            l_class  = a_class;
            
        }
    
    public wds_button( wds_form    a_form                 
            , String    a_text
            , String    a_name
            , String    a_val
            , String	a_class	
            , boolean   a_required
            , String    a_OnClick
            , boolean	a_colDisplay
            )
			{
			 super( a_form
			      , false
			      , a_text
			      , a_name
			      , a_val
			      , a_required);
			 m_onClick = a_OnClick;
			 l_class  = a_class;
			 colDisplay = a_colDisplay;
			 
			}

    public void render()
    throws wds_stream_exception
    {
        m_log.debug( "wds_button::render: enter");
		
        //String l_class  = "class=\"form-button\"";
                
        /*form().out().print( "<input " + l_class   //+ l_read_only 
            			      + " type=\""	+ m_html_type + "\""
         	                  + " name=\""  + name()	  + "\""
         	                  + " value=\"" + val()		  + "\""
         	                  + " onclick=\""  + m_onClick  + "\""
                              );
        */
        if(colDisplay)
        {
        	form().out().print( "<input " + l_class 
    	                  + " type=\"button\"  name=\""  + name()	  + "\""
    	                  + " value=\""+val()+"\""
    	                  + " onclick=\""  + m_onClick  + "\"/>"    	                 
                         );
        }
        else
        {
	        form().out().print( "</td><td>&nbsp;&nbsp;&nbsp;"
	                          +"<input " + l_class 
	       	                  + " type=\"button\" name=\""  + name()	  + "\""
	       	                  + " value=\""+val()+"\""
	       	                  + " onclick=\""  + m_onClick  + "\"/>"	       	                  
	       	                  +"</td>"
	                            );
	        
        }
        	if( m_tabIndex  != 0) form().out().print( " tabindex=\""  + m_tabIndex  + "\"" );
        	
            if( getMoreAttrib().length() > 0) form().out().print( getMoreAttrib());
		//	form().out().println( " />");
		                
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.STRING_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemText"); }

    public void post_form()
    throws wds_stream_exception
    {
        m_log.debug( "wds_button::post_form: enter");
        super.post_form();
    }
       
   
    
    protected String m_onClick   = "";    
    protected String m_html_type = "BUTTON";
    protected String l_class	 =	"";
    protected boolean colDisplay	 =	false;
    
}
