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
 * This class will manage a screen presentations SQL query.
 * It also will create SQL for Insert, Update and Delete statements.
 * It will also manage all of the data associated with a screen and
 * the presentation which it belongs to.
 */
public class mde_fields extends wds_logging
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
     * Create a new presentation given a presentation id.  If this presentation has
     * multiple screens associated with it, then will all be returned.
     */
    public mde_fields( int a_wg_presentation_id, int a_wg_screen_id)
    {
        super( "com.wds.mde.class");
        m_wg_presentation_id = a_wg_presentation_id;
        m_wg_screen_id       = a_wg_screen_id;
    }

    //==========================================================================
    // methods
    //==========================================================================
    
    public void setSearchScreen( boolean a_bSearchScreen)
    { m_bSearchScreen = a_bSearchScreen; }

    /*
     * This is the main query for getting the presentation data.  This will return
     * everything.  It is used for testing.
     */
    //public String get_query_all()
    //{
    //    String l_sql = "select " + m_field_cols
    //                 + ", a.wg_widget_type_code as a_wg_widget_type_code "
    //                 + ", b.table_name as b_table_name "
    //                 + ", b.aternate_view as b_aternate_view "
    //                 + ", b.distinct_table_cols_flag as b_distinct_table_cols_flag "
    //                 + "from wg_screen_fields a "
    //                 + ", wg_screen_tables b "
    //                 + "where a.wg_screen_table_id = b.wg_screen_table_id "
    //                 + "and a.active_flag = 'Y' "
    //                 ;
    //
    //    m_log.debug( "mde_fields.get_query_all returns: " + l_sql);
    //
    //    return l_sql;
    //}

    /**
     * This is the main query for getting the presentation data.
     */
    private String get_query( String a_ob)
    {
        String l_sql = "select " + m_field_cols
                     + ", decode( b.table_name, null, '[NOT USED]', b.table_name) as b_table_name "  // 47
                     + ", b.alternate_view as b_alternate_view "                                     // 48
                     + ", b.distinct_table_cols_flag as b_distinct_table_cols_flag "                 // 49
                     ;
        if( m_bSearchScreen)
        {
            l_sql = l_sql
                     + ", (case when g.wg_widget_type_code is null "
                             + "then a.wg_widget_type_code "
                             + "else g.wg_widget_type_code end) as virt_wg_widget_type_code "       // 50
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.s_field_delim_left "
                             + "else g.s_field_delim_left end) as virt_s_field_delim_left "         // 51
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.s_field_delim_right "
                             + "else g.s_field_delim_right end) as virt_s_field_delim_right "       // 52
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.iu_field_delim_left "
                             + "else g.iu_field_delim_left end) as virt_iu_field_delim_left "       // 53
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.iu_field_delim_right "
                             + "else g.iu_field_delim_right end) as virt_iu_field_delim_right "     // 54
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.instruction_text "
                             + "else g.instruction_text end) as virt_instruction_text "             // 55
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.compare_left "
                             + "else g.compare_left end) as virt_compare_left "                     // 56
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.compare_right "
                             + "else g.compare_right end) as virt_compare_right "                   // 57
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.widget_class "
                             + "else g.widget_class end) as virt_widget_class "                     // 58
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.mod_delim_left "
                             + "else g.mod_delim_left end) as virt_mod_delim_left "                 // 59
                     + ", (case when g.wg_widget_type_code is null "
                             + "then f.mod_delim_right "
                             + "else g.mod_delim_right end) as virt_mod_delim_right "               // 60
                     ;
        }
        else
        {
            l_sql = l_sql
                     + ", a.wg_widget_type_code as virt_wg_widget_type_code "                       // 50
                     + ", f.s_field_delim_left as virt_s_field_delim_left "                         // 51
                     + ", f.s_field_delim_right as virt_s_field_delim_right "                       // 52
                     + ", f.iu_field_delim_left as virt_iu_field_delim_left "                       // 53
                     + ", f.iu_field_delim_right as virt_iu_field_delim_right "                     // 54
                     + ", f.instruction_text as virt_instruction_text "                             // 55
                     + ", f.compare_left as virt_compare_left "                                     // 56
                     + ", f.compare_right as virt_compare_right "                                   // 57
                     + ", f.widget_class as virt_widget_class "                                     // 58
                     + ", f.mod_delim_left as virt_mod_delim_left "                                 // 59
                     + ", f.mod_delim_right as virt_mod_delim_right "                               // 60
                     ;
        }
        l_sql = l_sql + ", a.wg_widget_type_code as orig_wg_widget_type_code "                      // 61
                      + ", f.s_field_delim_left as orig_s_field_delim_left "                        // 62
                      + ", f.s_field_delim_right as orig_s_field_delim_right "                      // 63
                      + ", f.iu_field_delim_left as orig_iu_field_delim_left "                      // 64
                      + ", f.iu_field_delim_right as orig_iu_field_delim_right "                    // 65
                      + ", f.instruction_text as orig_instruction_text "                            // 66
                      + ", f.compare_left as orig_compare_left "                                    // 67
                      + ", f.compare_right as orig_compare_right "                                  // 68
                      + ", f.widget_class as orig_widget_class "                                    // 69
                      + ", f.mod_delim_left as orig_mod_delim_left "                                // 70
                      + ", f.mod_delim_right as orig_mod_delim_right "                              // 71
                      + "from wg_screen_fields a"
                      + ", wg_screen_tables b "
                      + ", wg_screens c"
                      + ", wg_screen_order d"
                      + ", wg_presentations e "
                      + ", wg_widget_types f "
                      + ", wg_widget_types g "
                      + "where a.active_flag = 'Y' "
                      + "and a.wg_screen_id = c.wg_screen_id "
                      + "and a.wg_screen_table_id = b.wg_screen_table_id (+) "
                      + "and c.wg_screen_id = d.wg_screen_id "
                      + "and d.wg_presentation_id = e.wg_presentation_id "
                      + "and a.wg_widget_type_code = f.wg_widget_type_code "
                      + "and a.wg_search_widget_type_code = g.wg_widget_type_code (+) "
                      + "and (0 = " + m_wg_presentation_id + " or e.wg_presentation_id = " + m_wg_presentation_id + ") "
                      + "and (0 = " + m_wg_screen_id + " or c.wg_screen_id = " + m_wg_screen_id + ") "
                      + "order by d.screen_seq"
                      + ", a." + a_ob
                      + ", a." + f_default_order_seq
                      ;

        m_log.debug( "mde_fields::get_query returns: " + l_sql);

        return l_sql;
    }

    public wds_query getQuery( wds_oracle_sql a_db, String a_ob)
    throws wds_stream_exception
    , java.sql.SQLException
    {
        m_log.debug( "med_fields::getQuery: " + a_ob);
        return a_db.select( get_query( a_ob));
    }

    public int wg_presentation_id()
    { return m_wg_presentation_id; }

    public int wg_screen_id()
    { return m_wg_screen_id = 0; }

    public static final String m_scr_wg_search_widget_type_code = "A_WG_SEARCH_WIDGET_TYPE_CODE";
    public static final String m_scr_order_seq                  = "A_ORDER_SEQ";
    public static final String m_scr_append_flag                = "A_APPEND_FLAG";
    public static final String m_scr_table_col_flag             = "A_TABLE_COL_FLAG";
    public static final String m_scr_multi_row_num_rows         = "A_MULTI_ROW_NUM_ROWS";
    public static final String m_scr_multi_row_order_by         = "A_MULTI_ROW_ORDER_BY";
    public static final String m_scr_dep_key1_tbl_col           = "A_DEP_KEY1_TBL_COL";
    public static final String m_scr_search_required_flag       = "A_SEARCH_REQUIRED_FLAG";
    public static final String m_scr_set_session_vars           = "A_SET_SESSION_VARS";
    public static final String m_scr_alternate_grid_proc        = "A_ALTERNATE_GRID_PROC";
    public static final String m_scr_alternate_grid_xlt         = "A_ALTERNATE_GRID_XLT";
    public static final String m_scr_grid_filter                = "A_GRID_FILTER";
    public static final String m_scr_alternate_grid_num_parms   = "A_ALTERNATE_GRID_NUM_PARMS";
    public static final String m_scr_wg_screen_id               = "A_WG_SCREEN_ID";
    public static final String m_scr_client                     = "A_CLIENT";
    public static final String m_scr_generic_screen_id          = "A_GENERIC_SCREEN_ID";
    public static final String m_scr_description                = "A_DESCRIPTION";
    public static final String m_scr_cmnt_text                  = "A_CMNT_TEXT";
    public static final String m_scr_instr_text                 = "A_INSTR_TEXT";
    public static final String m_scr_alternate_file             = "A_ALTERNATE_FILE";
    public static final String m_scr_alternate_p_file           = "A_ALTERNATE_P_FILE";
    public static final String m_scr_update_only_flag           = "A_UPDATE_ONLY_FLAG";
    public static final String m_scr_update_allowed_flag        = "A_UPDATE_ALLOWED_FLAG";
    public static final String m_scr_multi_row_block_flag       = "A_MULTI_ROW_BLOCK_FLAG";
    public static final String m_scr_active_flag                = "A_ACTIVE_FLAG";
    public static final String m_scr_foreign_key_name           = "A_FOREIGN_KEY_NAME";
    public static final String m_scr_search_pres_filter         = "A_SEARCH_PRES_FILTER";
    public static final String m_scr_field_section_header       = "A_FIELD_SECTION_HEADER";
    public static final String m_scr_lov_fk_where               = "A_LOV_FK_WHERE";
    public static final String m_scr_created_by                 = "A_CREATED_BY";
    public static final String m_scr_creation_date              = "A_CREATION_DATE";
    public static final String m_scr_last_updated_by            = "A_LAST_UPDATED_BY";
    public static final String m_scr_last_updated_date          = "A_LAST_UPDATED_DATE";
    public static final String m_scr_required_flag              = "A_REQUIRED_FLAG";
    public static final String m_scr_element_name               = "A_ELEMENT_NAME";
    public static final String m_scr_field_label                = "A_FIELD_LABEL";
    public static final String m_scr_show_flag                  = "A_SHOW_FLAG";
    public static final String m_scr_read_only_flag             = "A_READ_ONLY_FLAG";
    public static final String m_scr_data_type                  = "A_DATA_TYPE";
    public static final String m_scr_data_length                = "A_DATA_LENGTH";
    public static final String m_scr_session_variable           = "A_SESSION_VARIABLE";
    public static final String m_scr_default_value              = "A_DEFAULT_VALUE";
    public static final String m_scr_default_sql                = "A_DEFAULT_SQL";

    public static final String m_scr_lov_table_name             = "A_LOV_TABLE_NAME";
    public static final String m_scr_lov_key1_col               = "A_LOV_KEY1_COL";
    public static final String m_scr_lov_col_code               = "A_LOV_COL_CODE";
    public static final String m_scr_lov_col_descr              = "A_LOV_COL_DESCR";
    public static final String m_scr_show_on_grid_seq           = "A_SHOW_ON_GRID_SEQ";
    public static final String m_scr_sequence_name              = "A_SEQUENCE_NAME";

    public static final String m_scr_orig_widget_type_code      = "ORIG_WG_WIDGET_TYPE_CODE";
    public static final String m_scr_virt_widget_type_code      = "VIRT_WG_WIDGET_TYPE_CODE";
    public static final String m_scr_primary_key_seq            = "A_PRIMARY_KEY_SEQ";
    public static final String m_scr_foreign_key_seq            = "A_FOREIGN_KEY_SEQ";
    public static final String m_scr_lov_static_where           = "A_LOV_STATIC_WHERE";
    public static final String m_scr_lov_where                  = "A_LOV_WHERE";
    public static final String m_scr_lov_order_by               = "A_LOV_ORDER_BY";
    public static final String m_scr_static_field_data          = "A_STATIC_FIELD_DATA";
    public static final String m_scr_action_procedure           = "A_ACTION_PROCEDURE";
    public static final String m_scr_action_num_parms           = "A_ACTION_NUM_PARMS";
    public static final String m_scr_lov_procedure              = "A_LOV_PROCEDURE";
    public static final String m_scr_search_screen_seq          = "A_SEARCH_SCREEN_SEQ";
    public static final String m_scr_search_presentation_id     = "A_SEARCH_PRESENTATION_ID";
    public static final String m_scr_validation_proc_input_seq  = "A_VALIDATION_PROC_INPUT_SEQ";
    public static final String m_scr_validation_procedure       = "A_VALIDATION_PROCEDURE";
    public static final String m_scr_maintenance_procedure      = "A_MAINTENANCE_PROCEDURE";
    public static final String m_scr_help_text                  = "A_HELP_TEXT";

    public static final String m_tbl_table_name                 = "B_TABLE_NAME";
    public static final String m_tbl_distinct_table_cols_flag   = "B_DISTINCT_TABLE_COLS_FLAG";
    public static final String m_tbl_alternate_view             = "B_ALTERNATE_VIEW";

    public static final String m_wgt_orig_ui_field_delim_left   = "ORIG_IU_FIELD_DELIM_LEFT";
    public static final String m_wgt_orig_ui_field_delim_right  = "ORIG_IU_FIELD_DELIM_RIGHT";
    public static final String m_wgt_orig_s_field_delim_left    = "ORIG_S_FIELD_DELIM_LEFT";
    public static final String m_wgt_orig_s_field_delim_right   = "ORIG_S_FIELD_DELIM_RIGHT";
    public static final String m_wgt_orig_instruction_text      = "ORIG_INSTRUCTION_TEXT";
    public static final String m_wgt_orig_mod_delim_left        = "ORIG_MOD_DELIM_LEFT";
    public static final String m_wgt_orig_mod_delim_right       = "ORIG_MOD_DELIM_RIGHT";
    public static final String m_wgt_orig_widget_class          = "ORIG_WIDGET_CLASS";
    public static final String m_wgt_orig_compare_left          = "ORIG_COMPARE_LEFT";
    public static final String m_wgt_orig_compare_right         = "ORIG_COMPARE_RIGHT";

    public static final String m_wgt_virt_ui_field_delim_left   = "VIRT_IU_FIELD_DELIM_LEFT";
    public static final String m_wgt_virt_ui_field_delim_right  = "VIRT_IU_FIELD_DELIM_RIGHT";
    public static final String m_wgt_virt_s_field_delim_left    = "VIRT_S_FIELD_DELIM_LEFT";
    public static final String m_wgt_virt_s_field_delim_right   = "VIRT_S_FIELD_DELIM_RIGHT";
    public static final String m_wgt_virt_instruction_text      = "VIRT_INSTRUCTION_TEXT";
    public static final String m_wgt_virt_mod_delim_left        = "VIRT_MOD_DELIM_LEFT";
    public static final String m_wgt_virt_mod_delim_right       = "VIRT_MOD_DELIM_RIGHT";
    public static final String m_wgt_virt_widget_class          = "VIRT_WIDGET_CLASS";
    public static final String m_wgt_virt_compare_left          = "VIRT_COMPARE_LEFT";
    public static final String m_wgt_virt_compare_right         = "VIRT_COMPARE_RIGHT";

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private int m_wg_presentation_id;
    private int m_wg_screen_id = 0;
    
    private boolean m_bSearchScreen = false;

    private static String m_field_cols = " a.wg_screen_field_id as a_wg_screen_field_id"                 // 00
                                + ", a.generic_wg_screen_field_id as a_generic_wg_screen_field_id"       // 01
                                + ", a.wg_screen_id as a_wg_screen_id"                                   // 02
                                + ", a.wg_screen_table_id as a_wg_screen_table_id"                       // 03
                                + ", upper( a.element_name) as a_element_name"                           // 04
                                + ", a.show_flag as a_show_flag"                                         // 05
                                + ", a.required_flag as a_required_flag"                                 // 06
                                + ", a.append_flag as a_append_flag"                                     // 07
                                + ", a.update_allowed_flag as a_update_allowed_flag"                     // 08
                                + ", a.default_value as a_default_value"                                 // 09
                                + ", a.default_sql as a_default_sql"                                     // 10
                                + ", a.field_label as a_field_label"                                     // 11
                                + ", a.data_type as a_data_type"                                         // 12
                                + ", decode( a.data_length, null, 0, a.data_length) as a_data_length"    // 13
                                + ", a.data_precision as a_data_precision"                               // 14
                                + ", a.data_scale as a_data_scale"                                       // 15
                                + ", a.lov_table_name as a_lov_table_name"                               // 16
                                + ", a.lov_key1_col as a_lov_key1_col"                                   // 17
                                + ", a.lov_col_code as a_lov_col_code"                                   // 18
                                + ", a.lov_col_descr as a_lov_col_descr"                                 // 19
                                + ", a.lov_static_where as a_lov_static_where"                           // 20
                                + ", a.lov_where as a_lov_where"                                         // 21
                                + ", a.lov_order_by as a_lov_order_by"                                   // 22
                                + ", a.dep_key1_tbl_col as a_dep_key1_tbl_col"                           // 23
                                + ", a.search_required_flag as a_search_required_flag"                   // 24
                                + ", a.cmnt_text as a_cmnt_text"                                         // 25
                                + ", a.order_seq as a_order_seq"                                         // 26
                                + ", a.created_by as a_created_by"                                       // 27
                                + ", a.creation_date as a_creation_date"                                 // 28
                                + ", a.last_updated_by as a_last_updated_by"                             // 29
                                + ", a.last_updated_date as a_last_updated_date"                         // 30
                                + ", a.last_updated_date as a_last_updated_date"                         // 30
                                + ", a.read_only_flag as a_read_only_flag"                               // 32
                                + ", a.session_variable as a_session_variable"                           // 33
                                + ", a.sequence_name as a_sequence_name"                                 // 33
                                + ", a.primary_key_seq as a_primary_key_seq"                             // 34
                                + ", a.foreign_key_seq as a_foreign_key_seq"                             // 35
                                + ", a.static_field_data as a_static_field_data"                         // 36
                                + ", a.show_on_grid_seq as a_show_on_grid_seq"                           // 37
                                + ", a.lov_procedure as a_lov_procedure"                                 // 38
                                + ", a.search_screen_seq as a_search_screen_seq"                         // 39
                                + ", a.table_col_flag as a_table_col_flag"                               // 40
                                + ", a.help_text as a_help_text"                                         // 41
                              //+ ", decode( a.foreign_key_name, null, upper( a.element_name), upper( a.foreign_key_name)) as a_foreign_key_name" // 42
                                + ", (case when a.foreign_key_seq is not null "
                                    + "then decode( a.foreign_key_name, null, upper( a.element_name), upper( a.foreign_key_name)) "
                                    + "else null end) as a_foreign_key_name"
                                + ", a.lov_fk_where as a_lov_fk_where"                                   // 43
                                + ", a.validation_proc_input_seq as a_validation_proc_input_seq"         // 44
                                + ", a.search_presentation_id as a_search_presentation_id"               // 45
                                + ", a.wg_search_widget_type_code as a_wg_search_widget_type_code"       // 46
                                + ", a.search_pres_filter as a_search_pres_filter"                       // ** ADDED ANOTHER ONE
                                + ", a.field_section_header as a_field_section_header "                  // ** ADDED ANOTHER ONE
                                ;

    public static final String f_default_order_seq = "order_seq";
}
