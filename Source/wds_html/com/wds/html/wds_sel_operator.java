package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.wds_stream;
import java.io.*;
import java.util.*;
import com.wds.utils.*;

import com.wds.utils.wds_stream_exception;

public class wds_sel_operator extends wds_element
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================

    //=========================================================================
    // Accessors
    //=========================================================================
    public int type()
    { return wds_element.SELECTION_TYPE; }

    /**
     * This will give a read only value for a particular code for this control
     * It will look up the value in the vector used for the drop down
     */
    public String decodeValue( String a_code)
    {
        m_log.debug( "wds_sel_operator::decodeValue( '" + a_code + "')");
        if(    (a_code == null)
            || (a_code.equals( "")))
            return wds_element.m_blankChangedValue;
            
        for( int i = 0; i < m_vect.size(); ++i)
            if( ((wds_ro_pair)m_vect.get( i)).first().equals( a_code))
                return ((wds_ro_pair)m_vect.get( i)).second();

        return (    (a_code == null)
                 || (a_code.equals( ""))
                 || (a_code.equals( wds_form.f_null_option))
               )
               ? m_blankChangedValue
               : m_dependentChangedValue;
    }
    
    //=========================================================================
    // Constructors
    //=========================================================================
    public wds_sel_operator( wds_form    a_form
                        , boolean     a_read_only
                        , String      a_text
                        , String      a_name
                        , String      a_val
                        , boolean     a_required
                        , String      a_type
                        )
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);

        m_vect          = getOperatorList(a_type);
        m_multiple_size = 0;
        m_all           = false;

        try
        {
            m_bRequiredEmptySelection = properties().require_empty_selection();
        }
        catch( wds_properties_exception e)
        { }
    }

    
    /**
     * Gets the Operator dropdownlist
     * @param istrOPeratorType - Operator Type String
     * @param istrOperatorName - Operator Field Name String
     * @param istrOperatorValue - Operator Value String
     * @return String Operator DropdownList 
     */
     private Vector getOperatorList(String istrOperatorType)
     {
         Vector lobjOperatorList = new Vector();
         if (istrOperatorType.equalsIgnoreCase("STR"))
         {
         	lobjOperatorList.add(new wds_ro_pair("CT","contains"));
         	lobjOperatorList.add(new wds_ro_pair("NC","does not contain"));
         	lobjOperatorList.add(new wds_ro_pair("EQ","equals"));
         	lobjOperatorList.add(new wds_ro_pair("NE","does not equal"));
         	lobjOperatorList.add(new wds_ro_pair("SW","starts with"));
         	lobjOperatorList.add(new wds_ro_pair("EW","ends with"));
         	lobjOperatorList.add(new wds_ro_pair("SE","is empty"));
         	lobjOperatorList.add(new wds_ro_pair("SN","is not empty"));
         }
         if (istrOperatorType.equalsIgnoreCase("NUM"))
         {
         	lobjOperatorList.add(new wds_ro_pair("EQ","equals"));
         	lobjOperatorList.add(new wds_ro_pair("NE","does not equal"));
         	lobjOperatorList.add(new wds_ro_pair("LT","less than"));
         	lobjOperatorList.add(new wds_ro_pair("LE","less than equals"));
         	lobjOperatorList.add(new wds_ro_pair("GT","greater than"));
         	lobjOperatorList.add(new wds_ro_pair("GE","greater than equals"));
         	lobjOperatorList.add(new wds_ro_pair("SE","is empty"));
         	lobjOperatorList.add(new wds_ro_pair("SN","is not empty"));
         }
         if (istrOperatorType.equalsIgnoreCase("DATE"))
         {
         	lobjOperatorList.add(new wds_ro_pair("EQ","equals"));
         	lobjOperatorList.add(new wds_ro_pair("NE","does not equal"));
         	lobjOperatorList.add(new wds_ro_pair("LT","less than"));
         	lobjOperatorList.add(new wds_ro_pair("LE","less than equals"));
         	lobjOperatorList.add(new wds_ro_pair("GT","greater than"));
         	lobjOperatorList.add(new wds_ro_pair("GE","greater than equals"));
         	//lobjOperatorList.add(new wds_ro_pair("BW","between"));
         	lobjOperatorList.add(new wds_ro_pair("SE","is empty"));
         	lobjOperatorList.add(new wds_ro_pair("SN","is not empty"));
         }
         if (istrOperatorType.equalsIgnoreCase("LOV"))
         {
         	lobjOperatorList.add(new wds_ro_pair("EQ","equals"));
         	lobjOperatorList.add(new wds_ro_pair("NE","does not equal"));
         	lobjOperatorList.add(new wds_ro_pair("SE","is empty"));
         	lobjOperatorList.add(new wds_ro_pair("SN","is not empty"));
         }
         if (istrOperatorType.equalsIgnoreCase("MLOV"))
         {
         	lobjOperatorList.add(new wds_ro_pair("IN","includes"));
         	lobjOperatorList.add(new wds_ro_pair("NI","does not include"));
         	lobjOperatorList.add(new wds_ro_pair("SE","is empty"));
         	lobjOperatorList.add(new wds_ro_pair("SN","is not empty"));
         }
         if (istrOperatorType.equalsIgnoreCase("LOVM"))
         {
         	lobjOperatorList.add(new wds_ro_pair("EQ","equals"));
         	lobjOperatorList.add(new wds_ro_pair("NE","does not equal"));
         }
         if (istrOperatorType.equalsIgnoreCase("MLOVM"))
         {
         	lobjOperatorList.add(new wds_ro_pair("IN","includes"));
         	lobjOperatorList.add(new wds_ro_pair("NI","does not include"));
         }
         return lobjOperatorList;
     } //end method
     
     
     /**
     * Gets the Operator Description
     * @param istrOperatorCode - Operator Code 
     * @return String array of Operator Description
     */
     public static String getOperatorDescription(String istrOperatorCode)
     {
          if(istrOperatorCode == null)
              return null;
          String lstrOperatordesc = "";
          if(istrOperatorCode.equalsIgnoreCase("CT"))
              lstrOperatordesc =  "contains";
          if(istrOperatorCode.equalsIgnoreCase("NC"))
              lstrOperatordesc =  "does not contain";
          if(istrOperatorCode.equalsIgnoreCase("EQ"))
              lstrOperatordesc =  "equals";
          if(istrOperatorCode.equalsIgnoreCase("NE"))
              lstrOperatordesc =  "does not equal";
          if(istrOperatorCode.equalsIgnoreCase("SW"))
              lstrOperatordesc =  "starts with";
          if(istrOperatorCode.equalsIgnoreCase("EW"))
              lstrOperatordesc =  "ends with";
          if(istrOperatorCode.equalsIgnoreCase("SE"))
              lstrOperatordesc =  "is empty";
          if(istrOperatorCode.equalsIgnoreCase("SN"))
              lstrOperatordesc =  "is not empty";
          if(istrOperatorCode.equalsIgnoreCase("IN"))
              lstrOperatordesc =  "includes";
          if(istrOperatorCode.equalsIgnoreCase("NI"))
              lstrOperatordesc =  "does not include";
          if(istrOperatorCode.equalsIgnoreCase("LT"))
              lstrOperatordesc =  "less than";
          if(istrOperatorCode.equalsIgnoreCase("LE"))
              lstrOperatordesc =  "less than equals";
          if(istrOperatorCode.equalsIgnoreCase("GT"))
              lstrOperatordesc =  "greater than";
          if(istrOperatorCode.equalsIgnoreCase("GE"))
              lstrOperatordesc =  "greater than equals";
          if(istrOperatorCode.equalsIgnoreCase("BT"))
              lstrOperatordesc =  "between";
         return lstrOperatordesc;  
      } //end method
     
     
     /**
	    * Gets the RHS condition based on the operator and value
	    * @param istrOperator (S: String; C: Character; D: Date; N: Number; L:LOV)
	    * @param istrValue value
	    * @param istrDatatype data type
	    * @return String SQL text for RHS condition along with operator
	    */
	   public static String getOperatorValueStmt(String istrOperator, String istrValue, String istrDatatype)
	   {
	       String lstrOperatorValueStmt = "";
	       if ((istrDatatype.equalsIgnoreCase("STR")))
	       {
		       istrValue = istrValue.replaceAll("\\'","\\'\\'");
	       	   if (istrOperator.equalsIgnoreCase("EQ") )
	               lstrOperatorValueStmt = " = '"+istrValue+"'";
	           else if (istrOperator.equalsIgnoreCase("NE") )
	               lstrOperatorValueStmt = " <> '"+istrValue+"'";
	           else if( istrOperator.equalsIgnoreCase("SW"))
	               lstrOperatorValueStmt = " LIKE '"+ istrValue+"%'";
	           else if (istrOperator.equalsIgnoreCase("EW"))
	               lstrOperatorValueStmt = " LIKE '%"+istrValue+"'";
	           else if (istrOperator.equalsIgnoreCase("CT"))
	               lstrOperatorValueStmt = " LIKE '%"+istrValue+"%'";
	           else if (istrOperator.equalsIgnoreCase("NC"))
	               lstrOperatorValueStmt = " NOT LIKE '%"+istrValue+"%'";
	           else if (istrOperator.equalsIgnoreCase("IN"))
	               lstrOperatorValueStmt = " IN "+ getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("NI"))
	               lstrOperatorValueStmt = " NOT IN "+ getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("SE"))
	           	   lstrOperatorValueStmt = " IS NULL ";
	           else if (istrOperator.equalsIgnoreCase("SN"))
	           	   lstrOperatorValueStmt = " IS NOT NULL ";
	           else if (istrOperator.equalsIgnoreCase("LT") )
	               lstrOperatorValueStmt = " < '"+istrValue+"'";
	           else if( istrOperator.equalsIgnoreCase("LE"))
	               lstrOperatorValueStmt = " <= '"+istrValue+"'";
	           else if (istrOperator.equalsIgnoreCase("GT"))
	               lstrOperatorValueStmt = " > '"+istrValue+"'";
	           else if (istrOperator.equalsIgnoreCase("GE"))
	        	   lstrOperatorValueStmt = " >= '"+istrValue+"'";
	       }
	       else if (istrDatatype.equalsIgnoreCase("NUM"))
	       {
		       istrValue = istrValue.replaceAll("\\'","\\'\\'");
	       	   if (istrOperator.equalsIgnoreCase("EQ") )
	               lstrOperatorValueStmt = " = " + istrValue;
	           else if (istrOperator.equalsIgnoreCase("LT") )
	               lstrOperatorValueStmt = " < " + istrValue;
	           else if( istrOperator.equalsIgnoreCase("LE"))
	               lstrOperatorValueStmt = " <= " + istrValue;
	           else if (istrOperator.equalsIgnoreCase("GT"))
	               lstrOperatorValueStmt = " > " + istrValue;
	           else if (istrOperator.equalsIgnoreCase("GE"))
	               lstrOperatorValueStmt = " >= " + istrValue;
	           else if (istrOperator.equalsIgnoreCase("NE"))
	               lstrOperatorValueStmt = " <> " + istrValue;
	           else if (istrOperator.equalsIgnoreCase("IN"))
	               lstrOperatorValueStmt = " IN "+ getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("NI"))
	               lstrOperatorValueStmt = " NOT IN "+ getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("SE"))
	           	   lstrOperatorValueStmt = " IS NULL ";
	           else if (istrOperator.equalsIgnoreCase("SN"))
	           	   lstrOperatorValueStmt = " IS NOT NULL ";
	       }
	       else if (istrDatatype.equalsIgnoreCase("DATE"))
	       {
	           if (istrOperator.equalsIgnoreCase("EQ") )
	               lstrOperatorValueStmt = " = " + getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("LT") )
	               lstrOperatorValueStmt = " < " + getFormattedValue(istrDatatype,istrValue);
	           else if( istrOperator.equalsIgnoreCase("LE"))
	               lstrOperatorValueStmt = " <= " + getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("GT"))
	               lstrOperatorValueStmt = " > " + getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("GE"))
	               lstrOperatorValueStmt = " >= " + getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("NE"))
	               lstrOperatorValueStmt = " <> " + getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("IN"))
	               lstrOperatorValueStmt = " IN "+ getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("NI"))
	               lstrOperatorValueStmt = " NOT IN "+ getFormattedValue(istrDatatype,istrValue);
	           else if (istrOperator.equalsIgnoreCase("BW"))
	           {
	           	   String[] lstrVals;
	           	   if(istrValue.trim().toUpperCase().startsWith("TO_DATE"))
	           	   {
	           	       lstrVals = istrValue.split("\\)\\,");
	                   lstrOperatorValueStmt = " BETWEEN "+ getFormattedValue(istrDatatype,lstrVals[0]) + ") AND "+getFormattedValue(istrDatatype,lstrVals[1]);
	           	   }
	           	   else
	           	   {
	           	       lstrVals = istrValue.split("\\,");
	           	       lstrOperatorValueStmt = " BETWEEN "+ getFormattedValue(istrDatatype,lstrVals[0]) + " AND "+getFormattedValue(istrDatatype,lstrVals[1]);
	           	   }
	           }
	           else if (istrOperator.equalsIgnoreCase("SE"))
	           	   lstrOperatorValueStmt = " IS NULL ";
	           else if (istrOperator.equalsIgnoreCase("SN"))
	           	   lstrOperatorValueStmt = " IS NOT NULL ";
	       }
	       return lstrOperatorValueStmt;
	   } //end method
	
	   /**
	    * Converts date,char and numtypes eg: A,B,C to ('A','B','C') , eg: 1,2,3 to (1,2,3)
	    * @param istrType type
	    * @param istrValue value
	    * @return string formatted value
	    */
	   public static String getFormattedValue(String istrType,String istrValue)
	   {
	      String lstrValue = istrValue;
	      StringBuffer lstrBuff= new StringBuffer();
	      if (istrType.equalsIgnoreCase("STR"))
	      {
	     	  lstrValue = lstrValue.replaceAll("'","''") ;
	     	  lstrValue = lstrValue.replaceAll(",","','") ;
	          lstrBuff = new StringBuffer("('" + lstrValue + "')");
	      }
	      else if (istrType.equalsIgnoreCase("DATE"))
	      {
	     	  if(!lstrValue.trim().toUpperCase().startsWith("TO_DATE"))
	     	  	lstrValue = "TO_DATE('"+istrValue+"','MM/dd/YYYY')";
	     	  else
	     	  	lstrValue = istrValue;
	     	  lstrBuff = new StringBuffer(lstrValue);
	      }
	      else if (istrType.equalsIgnoreCase("NUM"))
	      {
	          lstrBuff = new StringBuffer("(" + lstrValue + ")");
	      }
	       lstrValue= lstrBuff.toString();
	       return lstrValue;
	   }
     
    
    
    protected boolean forceROSet()
    {
        m_log.debug( "wds_sel_operator::forceROSet: (" + name() + ") enter");
        //return false;
        //debug( "wds_sel_operator::forceROSet: continuing..");
        boolean l_b = (    (m_vect.size() == 1)
                        && (required() == true)
                      );

        // if(    (l_b)                 // So far we are going to make it read only
        //     && (val().length() > 0)  // But what if the current updating value is not in the list?
        //                              // (It probably wont becuase the dependency has changed.)
        //     && (!val().equals( ((wds_ro_pair)m_vect.get( 0)).first()))) // If this (line) is true then that means the currently
        //     return false;                                  // stored value is invalid.  So we want to present the
        //                                                    // list.
        m_log.debug( "wds_sel_operator::forceROSet: l_b: " + l_b);
        return l_b;
    }

    //=========================================================================
    // public void client_js()
    //=========================================================================
    public void client_js()
    throws wds_stream_exception
    {
        m_log.debug( "wds_sel_operator::client_js: (" + name() + ") enter");
        if(    (!forceROSet())
            && (read_only() == false)
          )
        {
            String l_str = "l_str = "
                         + ( m_multiple_size == 0 
                           ? "CheckElemSelection"
                           : "CheckElemMultipleSelection"
                           )
                         + "( "
                         + elemName()
                         + ", "
                         + pstElemName()
                         + ", '"
                         + text()
                         + "', "
                         + (required() == true ? "true" : "false")
                         + ", '"
                         + wds_form.f_null_option
                         + "');\n"
                         + "if( l_str.length > 0)\n"
                         + "{\n"
                         + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"
                         + "    g_bErrorInForm = true;\n"
                         + "}\n"
                         ;
            m_form.out().print( l_str);
        }
    }

    //=========================================================================
    // public void post_form()
    //=========================================================================
    public void post_form()
    throws wds_stream_exception
    {
        if(    (read_only() == false)
            && (forceROSet()))
        {
            // It doesn't matter if there was a value 
            Enumeration l_enum_hash = m_vect.elements();
            wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
            setVal( l_pair.first());
        }
        super.post_form();
    }

    //=========================================================================
    // public void render()
    //=========================================================================
    public void render()
    throws wds_stream_exception
    {
        int l_iCount = 0;
        if( read_only() == true)
        {
            if( val().length() > 0)
            {
                Enumeration l_enum_hash = m_vect.elements();
                while( l_enum_hash.hasMoreElements())
                {
                    wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
                    m_log.debug( "wds_sel_operator::render: read_only: cmp " + l_pair.first() + " and " + val());
                    if( l_pair.first().equals( val()))
                        form().out().print( "<span class=\"read-only-value\">" + l_pair.second() + "</span>");
                }
        }   }
        else if( forceROSet())
        {
            // We know read_only() is false
            Enumeration l_enum_hash = m_vect.elements();
            wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash.nextElement();
            form().out().print( "<span class=\"read-only-value\">" + l_pair.second() + "</span>");
        }
        else
        {
        	String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

            form().out().print( "<select style=\"width: 140px\"" + l_class + " name=\"" + name() + "\"");
            if( m_multiple_size > 0)
                form().out().print( " multiple=\"multiple\" size=\"" + m_multiple_size + "\" ");
            if( getMoreAttrib().length() > 0)
                form().out().print( " " + getMoreAttrib() + " ");
            form().out().print( ">\n");
            boolean l_bValSelected = false;
            if(    (    (required() == false)
                     && (m_multiple_size == 0))
                || (    (m_bRequiredEmptySelection == true)
                     && (m_multiple_size == 0)))
            {
                //form().out().print( "<option " + l_class + " value=\"" + m_null_option + "\"");
                if(    (val().length() > 0)
                    && (val().equals( m_null_option))
                    && (!m_bChooseFirst)
                  )
                {
                    form().out().print( " selected");
                    l_bValSelected = true;
                }
                form().out().print( ">" + m_null_text + "</option>\n");
            }
            Enumeration l_enum_hash2 = m_vect.elements();
            String l_cmp_val = "|" + val() + "|";
            int l_iNumOptions = 0;
            while( l_enum_hash2.hasMoreElements())
            {
                wds_ro_pair l_pair = (wds_ro_pair) l_enum_hash2.nextElement();
                String l_name  = (String)l_pair.first();
                String l_value = (String)l_pair.second();

                form().out().print( "<option " + l_class);
                //if(    (val().length() > 0)
                //    && (l_name.equals( val())))
                if(    (    (val().length() == 0)
                         || (val().equals( wds_form.f_null_option)))
                    && (l_iNumOptions == 0)
                    && (m_bChooseFirst)
                    && (!l_bValSelected))
                    form().out().print( " selected");
                else if(    (    (m_multiple_size == 0)
                         && (val().length() > 0)
                         && (l_name.equals( val())))
                    || (    (m_multiple_size != 0)
                         && (val().length() > 0)
                         && (l_cmp_val.indexOf( "|" + l_name + "|") != -1)))
                    form().out().print( " selected");
                form().out().print( " value=\"" + l_name + "\">" + l_value + "</option>\n");
                l_iNumOptions++;
            }
            form().out().print( "</select>\n");
        }
    }

    public void set_null( String a_code, String a_text)
    {
        m_null_option = a_code;
        m_null_text   = a_text;
    }
    
    public String get_null ()
    {
        return m_null_text;
    }
    

    public void set_all( String a_code, String a_text)
    {
    }

    public void ChooseFirst()
    { m_bChooseFirst = true; }

    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private   int          m_multiple_size;
    private   boolean      m_all;

    private   String               m_null_option   = wds_form.f_null_option;
    private   String               m_null_text     = wds_form.f_null_text;

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    protected Vector       m_vect                    = null;;
    protected boolean      m_bRequiredEmptySelection = true;
    private   boolean      m_bChooseFirst            = false;
}
