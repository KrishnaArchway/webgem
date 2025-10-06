package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================


//=============================================================================
// Main Class
//=============================================================================
public class wds_col
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /*
     * This is a column value that is uninitialized and null.  It is used to
     * represent a null column value.
     */
    public wds_col()
    {
        m_is_null = true;
        m_val     = ""; // This will avoid a null exception...
    }

    /*
     * This sets the initial value of the column of data.  This is used to represent
     * a non null column value.  Note that is stores the value in a string format.
     */
    public wds_col( String a_val)
    {
        m_is_null = (((a_val == null) || (a_val.equals( ""))) ? true : false);
        if( m_is_null == true)
            m_val     = "";
        else
            m_val     = a_val;
    }
    
    //==========================================================================
    // methods
    //==========================================================================
    /**
     * This method is used to change the contents of the column value.  It should
     * be used with care.  Usually the column should not be changed.
     */
    public void changeValue( String a_val)
    {
        //m_is_null = (a_val == null ? true : false);
        m_is_null = (((a_val == null) || (a_val.equals( ""))) ? true : false);
        if( m_is_null == true)
            m_val     = "";
        else
            m_val     = a_val;
    }
    
    /**
     * Trim the columns value.
     */
    public void trim()
    {
        if( m_is_null == false)
            m_val = m_val.trim();
    }
        
    /*
     * This returns the stored string value for this column.  isNull() should
     * be checked to see if this is a valid value.
     */
    public String getString()
    { return m_val; }

    /*
     * This returns the stored string value for this column.  isNull() should
     * be checked to see if this is a valid value.
     */
    public String getNullableString()
    { return isNull() ? "" : m_val; }

    /*
     * This returns the stored string value in an integer format for this column.
     * isNull() should be checked to see if this is a valid value.
     */
    public int getInt()
    { return Integer.parseInt( m_val); }

    /*
     * This returns true if this object represents a null column value.
     */
    public boolean isNull()
    { return m_is_null; }

    /*
     * This returns true if this object does not represent a null column value.
     */
    public boolean isNotNull()
    { return m_is_null == false; }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private boolean m_is_null;
    private String  m_val;
}
