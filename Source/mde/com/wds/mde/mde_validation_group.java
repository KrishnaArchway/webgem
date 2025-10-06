package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import java.util.Vector;
import java.util.Hashtable;

import org.apache.log4j.Logger;

/**
 * This class will deal with the validation groups for a screen
 * 
 */
public class mde_validation_group extends wds_logging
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
     * Create a new validation group given a screen id.  If this screen has
     * multiple groups associated with it, then will all be returned.
     */
    public mde_validation_group( int a_wg_screen_id)
    {
        super( "com.wds.mde.class");
        m_wg_screen_id       = a_wg_screen_id;
    }

    //==========================================================================
    // methods
    //==========================================================================
    /*
     * This is the main query for getting the validation group(s) data.  This will return
     * everything.  It is used for testing.
     */
    public String get_query_all()
    {
        String l_sql = " select wmg.wg_mand_group_id,"
                     + "        wmg.wg_action_id,"
                     + "        wmg.group_descr," 
                     + "        wmgf.WG_MAND_GROUP_FIELD_ID,"   
                     + "        wmgf.WG_SCREEN_FIELD_ID,"   
                     + "        wsf.ELEMENT_NAME,"   
                     + "        wsf.FIELD_LABEL,"   
                     + "        wa.ACTION_METHOD"   
                     + " from wg_mandatory_group wmg"   
                     + "     ,wg_mandatory_group_field wmgf"   
                     + "     ,wg_screen_fields wsf"   
                     + "     ,wg_actions wa"   
                     + " where wmg.WG_MAND_GROUP_ID = wmgf.WG_MAND_GROUP_ID"   
                     + " and   wsf.WG_SCREEN_FIELD_ID = wmgf.WG_SCREEN_FIELD_ID"   
                     + " and   wmg.WG_ACTION_ID = wa.WG_ACTION_ID"   
                     + " and   wmg.ACTIVE_FLAG = 'Y'"   
                     + " and   wmgf.ACTIVE_FLAG = 'Y'"   
                     + " and   wsf.ACTIVE_FLAG = 'Y'"   
                     + " and   wa.ACTIVE_FLAG = 'Y'"  
                     + "order by wmg.wg_mand_group_id"
                     + "        ,wsf.order_seq"
                     ;

        m_log.debug( "mde_validation_group.get_query_all returns: " + l_sql);

        return l_sql;
    }

    /*
     * This is the main query for getting the validation group(s) data.
     */
     public String get_query()
     {
        String l_sql = " select wmg.wg_mand_group_id,"
                     + "        wmg.wg_action_id,"
                     + "        wmg.group_descr," 
                     + "        wmgf.WG_MAND_GROUP_FIELD_ID,"   
                     + "        wmgf.WG_SCREEN_FIELD_ID,"   
                     + "        wsf.ELEMENT_NAME,"   
                     + "        wsf.FIELD_LABEL,"   
                     + "        wa.ACTION_METHOD," 
                     + "        wsf.wg_widget_type_code"  
                     + " from wg_mandatory_group wmg"   
                     + "     ,wg_mandatory_group_field wmgf"   
                     + "     ,wg_screen_fields wsf"   
                     + "     ,wg_actions wa"   
                     + " where wmg.WG_MAND_GROUP_ID = wmgf.WG_MAND_GROUP_ID"   
                     + " and   wsf.WG_SCREEN_FIELD_ID = wmgf.WG_SCREEN_FIELD_ID"   
                     + " and   wmg.WG_ACTION_ID = wa.WG_ACTION_ID"   
                     + " and   wmg.ACTIVE_FLAG = 'Y'"   
                     + " and   wmgf.ACTIVE_FLAG = 'Y'"   
                     + " and   wsf.ACTIVE_FLAG = 'Y'"   
                     + " and   wa.ACTIVE_FLAG = 'Y'"  
                     + " and   wsf.wg_screen_id = " + m_wg_screen_id + " "
                     + "order by wmg.wg_mand_group_id"
                     + "        ,wsf.order_seq"
                     ;

        m_log.debug( "mde_validation_group::get_query returns: " + l_sql);

        return l_sql;
    }

    public wds_query getQuery( wds_oracle_sql a_db)
    throws wds_stream_exception
    , java.sql.SQLException
    {
        m_log.debug( "mde_validation_group::getQuery: ");
        return a_db.select( get_query());
    }

    public int wg_screen_id()
    { return m_wg_screen_id = 0; }


    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private int m_wg_screen_id = 0;

}