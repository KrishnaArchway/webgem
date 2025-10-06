import java.io.*;
import java.util.*;
import com.wds.utils.*;
import java.sql.SQLException;


public class extract_meta_data
{
    public class wds_properties_gm_default
    implements wds_properties_interface
    {
        //==========================================================================
        // public  public  public  public  public  public  public  public  public  p
        // public  public  public  public  public  public  public  public  public  p
        // public  public  public  public  public  public  public  public  public  p
        //==========================================================================
        public wds_properties_gm_default ()
        { }

        //==========================================================================
        // Meta Data Information
        //==========================================================================
        public String menu_presentation_id()
        { return "0"; }

        //==========================================================================
        // Application Specific Methods
        //==========================================================================
        public String log_property_file()
        { return "log4j_programs_dos.configuration"; }

        public String upload_dir()
        { return ""; }

        public String asn_upload_dir()
        { return ""; }
        public String asn_upload_url()
        { return ""; }

        public String nomn_upload_dir()
        { return ""; }
        public String nomn_upload_url()
        { return ""; }

        //==========================================================================
        // Database Information
        //==========================================================================
        public String uri()
        { return "jdbc:oracle:thin"; }

        public String driver()
        { return "oracle.jdbc.driver.OracleDriver"; }

        public String sid()
        { return "gmdev"; }

        public String server()
        { return "158.60.140.79"; }

        public String port()
        { return "1521"; }

        public String username()
        { return "egem_prod"; }

        public String password()
        { return "egem_prod"; }

        public String http_base()
        { return ""; }

        public String http_report_base()
        { return ""; }

        public String http_report_url_checklist()
        { return "HTTP|HTTPS"; }

        //==========================================================================
        // HTML specific
        //==========================================================================
        public int max_text_size()
        { return 40; }

        public int max_int_size()
        { return 12; }

        public int textarea_cols()
        { return 90; }

        public int textarea_rows()
        { return 5; }

        public int max_rows_per_page()
        { return 20; }

        public int change_password_presentation_id()
        { return 282; }

        public int change_password_action_id()
        { return 340; }

        public boolean show_unknown_exceptions()
        { return true; }

        public boolean show_page_screen_id()
        { return true; }

        public boolean use_datasource()
        { return false; }

        public String error_email_to()
        { return "denglish@comspec-intnl.com"; }

        public boolean send_exception_email()
        { return false; }

        public String datasource_name()
        { return "jdbc/egemrem"; }

        public String error_email_from()
        { return "denglish@comspec-intnl.com"; }

        public String exception_email_subject()
        { return "exception_email_subject"; }

        public String smtp_host()
        { return "10.0.0.122"; }

        public int    smtp_port()
        { return 25; }

        public String custom_skins()
        { return "|195|"; }

        public String report_presentation_method()
        { return "popup"; }

        public boolean lock_menu()
        { return false; }

        public boolean cache_menu()
        { return false; }

        public boolean dependency_change_message()
        { return true; }

        public boolean breadcrumb_base_menu()
        { return false; }

        public boolean require_empty_selection()
        { return true; }

        //public  String process_exception_email( Exception a_Exception)
        //throws wds_stream_exception
        //, wds_properties_exception;

        public  String process_exception_email( Exception a_Exception, String a_message)
        throws wds_stream_exception
        , wds_properties_exception
        { return ""; }

        public String default_skin_dir()
        { return ""; }
        public String asn_images_email_to()
        { return ""; }
        public String asn_images_email_subject()
        {  return ""; }

        //==========================================================================
        // methods
        //==========================================================================
        public void dump( wds_stream a_out) throws wds_stream_exception
        {
            a_out.println( "change_password_action_id       : " + change_password_action_id());
            a_out.println( "change_password_presentation_id : " + change_password_presentation_id());
            a_out.println( "datasource_name                 : " + datasource_name());
            a_out.println( "dependency_change_message       : " + dependency_change_message());
            a_out.println( "driver                          : " + driver());
            a_out.println( "error_email_from                : " + error_email_from());
            a_out.println( "error_email_to                  : " + error_email_to());
            a_out.println( "send_exception_email            : " + send_exception_email());
            a_out.println( "exception_email_subject         : " + exception_email_subject());
            a_out.println( "http_base                       : " + http_base());
            a_out.println( "log_property_file               : " + log_property_file());
            a_out.println( "max_int_size                    : " + max_int_size());
            a_out.println( "max_rows_per_page               : " + max_rows_per_page());
            a_out.println( "max_text_size                   : " + max_text_size());
            a_out.println( "menu_presentation_id            : " + menu_presentation_id());
            a_out.println( "port                            : " + port());
            a_out.println( "server                          : " + server());
            a_out.println( "show_page_screen_id             : " + show_page_screen_id());
            a_out.println( "show_unknown_exceptions         : " + show_unknown_exceptions());
            a_out.println( "sid                             : " + sid());
            a_out.println( "smtp_host                       : " + smtp_host());
            a_out.println( "smtp_port                       : " + smtp_port());
            a_out.println( "custom_skins                    : " + custom_skins());
            a_out.println( "lock_menu                       : " + lock_menu());
            a_out.println( "cache_menu                      : " + cache_menu());
            a_out.println( "textarea_cols                   : " + textarea_cols());
            a_out.println( "textarea_rows                   : " + textarea_rows());
            a_out.println( "username                        : " + username());
            a_out.println( "use_datasource                  : " + use_datasource());
        }
    }

    public class wds_properties_wg_default
    implements wds_properties_interface
    {
        //==========================================================================
        // public  public  public  public  public  public  public  public  public  p
        // public  public  public  public  public  public  public  public  public  p
        // public  public  public  public  public  public  public  public  public  p
        //==========================================================================
        public wds_properties_wg_default ()
        { }

        //==========================================================================
        // Meta Data Information
        //==========================================================================
        public String menu_presentation_id()
        { return "0"; }

        //==========================================================================
        // Application Specific Methods
        //==========================================================================
        public String log_property_file()
        { return "log4j_programs_dos.configuration"; }

        public String upload_dir()
        { return ""; }

        public String asn_upload_dir()
        { return ""; }
        public String asn_upload_url()
        { return ""; }

        public String nomn_upload_dir()
        { return ""; }
        public String nomn_upload_url()
        { return ""; }

        //==========================================================================
        // Database Information
        //==========================================================================
        public String uri()
        { return "jdbc:oracle:thin"; }

        public String driver()
        { return "oracle.jdbc.driver.OracleDriver"; }

        public String sid()
        //{ return "archwg"; }
        { return "egemdev"; }

        public String server()
        { return "158.60.140.97"; }

        public String port()
        { return "1521"; }

        public String username()
        { return "egem_prod"; }

        public String password()
        { return "egem_prod"; }

        public String http_base()
        { return ""; }

        public String http_report_base()
        { return ""; }

        public String http_report_url_checklist()
        { return "HTTP|HTTPS"; }

        //==========================================================================
        // HTML specific
        //==========================================================================
        public int max_text_size()
        { return 40; }

        public int max_int_size()
        { return 12; }

        public int textarea_cols()
        { return 90; }

        public int textarea_rows()
        { return 5; }

        public int max_rows_per_page()
        { return 20; }

        public int change_password_presentation_id()
        { return 282; }

        public int change_password_action_id()
        { return 340; }

        public boolean show_unknown_exceptions()
        { return true; }

        public boolean show_page_screen_id()
        { return true; }

        public boolean use_datasource()
        { return false; }

        public String error_email_to()
        { return "denglish@comspec-intnl.com"; }

        public boolean send_exception_email()
        { return false; }

        public String datasource_name()
        { return "jdbc/egemrem"; }

        public String error_email_from()
        { return "denglish@comspec-intnl.com"; }

        public String exception_email_subject()
        { return "exception_email_subject"; }

        public String smtp_host()
        { return "10.0.0.122"; }

        public int    smtp_port()
        { return 25; }

        public String custom_skins()
        { return "|195|"; }

        public String report_presentation_method()
        { return "popup"; }

        public boolean lock_menu()
        { return false; }

        public boolean cache_menu()
        { return false; }

        public boolean dependency_change_message()
        { return true; }

        public boolean breadcrumb_base_menu()
        { return false; }

        public boolean require_empty_selection()
        { return true; }

        //public  String process_exception_email( Exception a_Exception)
        //throws wds_stream_exception
        //, wds_properties_exception;

        public  String process_exception_email( Exception a_Exception, String a_message)
        throws wds_stream_exception
        , wds_properties_exception
        { return ""; }

        public String default_skin_dir()
        { return ""; }
        public String asn_images_email_to()
        { return ""; }
        public String asn_images_email_subject()
        { return ""; }

        //==========================================================================
        // methods
        //==========================================================================
        public void dump( wds_stream a_out) throws wds_stream_exception
        {
            a_out.println( "change_password_action_id       : " + change_password_action_id());
            a_out.println( "change_password_presentation_id : " + change_password_presentation_id());
            a_out.println( "datasource_name                 : " + datasource_name());
            a_out.println( "dependency_change_message       : " + dependency_change_message());
            a_out.println( "driver                          : " + driver());
            a_out.println( "error_email_from                : " + error_email_from());
            a_out.println( "error_email_to                  : " + error_email_to());
            a_out.println( "send_exception_email            : " + send_exception_email());
            a_out.println( "exception_email_subject         : " + exception_email_subject());
            a_out.println( "http_base                       : " + http_base());
            a_out.println( "log_property_file               : " + log_property_file());
            a_out.println( "max_int_size                    : " + max_int_size());
            a_out.println( "max_rows_per_page               : " + max_rows_per_page());
            a_out.println( "max_text_size                   : " + max_text_size());
            a_out.println( "menu_presentation_id            : " + menu_presentation_id());
            a_out.println( "port                            : " + port());
            a_out.println( "server                          : " + server());
            a_out.println( "show_page_screen_id             : " + show_page_screen_id());
            a_out.println( "show_unknown_exceptions         : " + show_unknown_exceptions());
            a_out.println( "sid                             : " + sid());
            a_out.println( "smtp_host                       : " + smtp_host());
            a_out.println( "smtp_port                       : " + smtp_port());
            a_out.println( "custom_skins                    : " + custom_skins());
            a_out.println( "lock_menu                       : " + lock_menu());
            a_out.println( "cache_menu                      : " + cache_menu());
            a_out.println( "textarea_cols                   : " + textarea_cols());
            a_out.println( "textarea_rows                   : " + textarea_rows());
            a_out.println( "username                        : " + username());
            a_out.println( "use_datasource                  : " + use_datasource());
        }
    }

    public class fileFilter extends Object implements FilenameFilter
    {
        public fileFilter()
        { }

        public boolean accept( File dir, String name)
        {

            if(    (name.toUpperCase().endsWith( ".SQL"))
                && (name.toUpperCase().startsWith( "META_DATA_INSERTS"))
              )
                return true;

            return false;
        }
    }

    public class table_info
    {
        public table_info ( String a_table_name
                          , String a_table_id_name
                          , String a_table_seq_name)
        {
            m_table_name     = a_table_name;
            m_table_id_name  = a_table_id_name;
            m_table_seq_name = a_table_seq_name;
        }

        public String table_name()
        { return m_table_name; }

        public String table_id_name()
        { return m_table_id_name; }

        public String table_seq_name()
        { return m_table_seq_name; }

        private String m_table_name;
        private String m_table_id_name;
        private String m_table_seq_name;
    }

    static public void main( String[] a_args)
    throws SQLException
    {
        System.out.println( "CPA");
        extract_meta_data l_this = new extract_meta_data ();
        System.out.println( "CPB");
        if( a_args.length != 2)
            System.out.println( "Useage:\n\nextract_meta_data directory_name  gm|wg\n\n\n");
        else if(    (a_args[ 1].length() < 2)
                 || (    (!(a_args[ 1].substring( 0, 2).equals( "gm")))
                      && (!(a_args[ 1].substring( 0, 2).equals( "wg")))))
            System.out.println( "Useage:\n\nextract_meta_data directory_name  gm|wg\n\n"
                              + "\t- the second parameter is not gm or wg.  It is \"" + a_args[ 1] + "\"\n\n"
                              + "\n\n");
        else
            l_this.execute( a_args[ 0], a_args[ 1].substring( 0, 2));
        l_this.close();
    }

    public void close()
    throws SQLException
    {
        if( m_exec_sql != null)
        {
            m_exec_sql.closeStmt();
            m_exec_sql = null;
        }
        if( m_sp != null)
        {
            m_sp.closeConnection();
            m_sp = null;
        }
    }

    public void execute( String l_dir, String a_which)
    {
        try
        {
            System.out.println( "CP1");
            wds_properties_interface l_properties = null;
            if( a_which.equals( "gm"))
                l_properties = new wds_properties_gm_default();
            else
                l_properties = new wds_properties_wg_default();
            System.out.println( "CP2");
            wds_logging.set_properties( l_properties);
            System.out.println( "CP3");
            wds_sstream l_tmp_stream = new wds_sstream ();
            System.out.println( "CP4");
            l_properties.dump( l_tmp_stream);
            System.out.println( "CP5");
            System.out.println( l_tmp_stream.str());
            System.out.println( "CP6");

            //m_sp = new wds_oracle_sp ("wg_setup_pkg.call_generate_inserts");
            //System.out.println( "CP7");
            //System.out.println( "Execute Build SQL stored proc\n");
            //m_sp.execute();

            System.out.println( "Clean Files...\n");

            File l_fileDir = new File (l_dir);
            if( l_fileDir == null)
            {
                System.out.println( "The directory " + l_dir + " does not exist");
                return;
            }
            System.out.println( "Existing Files\n");
            String [] l_files = l_fileDir.list( new fileFilter());
            boolean l_bCleanFiles = false;
            int i = 0;
            if( l_bCleanFiles)
            {
                System.out.println( "Clean Files... 2\n");
                for( i = 0; i < l_files.length; ++i)
                {
                    System.out.println( "Clean Files...\n");
                    String l_file = l_dir + File.separator + l_files[ i];
                    File l_deleteFile = new File (l_file);
                    System.out.print( "Delete File: " + l_file + " ... ");
                    l_deleteFile.delete();
                    System.out.println( "Done");
                }
            }
            else
            {
                System.out.println( "Listing Files...\n");
                for( i = 0; i < l_files.length; ++i)
                {
                    String l_file = l_dir + File.separator + l_files[ i];
                    System.out.println( " + " + l_file);
                }
                System.out.println( "List  Complete\n");
            }

            System.out.println( "Calendar Test...\n");

            SimpleTimeZone    l_est = new SimpleTimeZone( -4 * 60 * 60 * 1000, "EST");
            GregorianCalendar l_ca  = new GregorianCalendar( l_est);
            int l_hour = l_ca.get( Calendar.AM_PM) * 12 + l_ca.get( Calendar.HOUR);

            System.out.println( "Year: " + l_ca.get( Calendar.YEAR));
            System.out.println( "Month: " + l_ca.get( Calendar.MONTH));
            System.out.println( "Date: " + l_ca.get( Calendar.DATE));
            System.out.println( "Hour: " + l_ca.get( Calendar.HOUR));
            System.out.println( "AdjHour: " + l_hour);
            System.out.println( "MINUTE: " + l_ca.get( Calendar.MINUTE));
            System.out.println( "AM/PM: " + l_ca.get( Calendar.AM_PM));
            String l_ts = (new wds_dateobj()).fileTS();
            System.out.println( "date ts: " + l_ts);

            System.out.println( "Getting Inserts...\n");

            m_exec_sql = new wds_oracle_sql();

            //wds_query      l_query    = m_exec_sql.select( "select wg_temp_data_out_id"
            //                                             + ", insert_text "
            //                                             + ", text1 "
            //                                             + ", text2 "
            //                                             + ", text3 "
            //                                             + ", text4 "
            //                                             + "from wg_temp_data_out "
            //                                             + "order by wg_temp_data_out_id");

            String l_out_file = l_dir + File.separator
                              + a_which + "_"
                              + "meta_data_inserts_" + l_ts + ".sql";
            System.out.println( "Writing " + l_out_file);
            FileOutputStream l_fos = new FileOutputStream (l_out_file);
            PrintStream l_p = new PrintStream (l_fos);
            int l_iLineNumber = 0;

            Vector l_tables = new Vector ();
            l_tables.add( new table_info ("WG_MANDATORY_GROUP_FIELD", "WG_MAND_GROUP_FIELD_ID", "WG_MAND_GROUP_FIELD_ID_SEQ"));
            l_tables.add( new table_info ("WG_MANDATORY_GROUP",       "WG_MAND_GROUP_ID",       "WG_MAND_GROUP_ID_SEQ"));
            l_tables.add( new table_info ("WG_MENU",                  "WG_MENU_ID",             "WG_MENU_ID_SEQ"));
            l_tables.add( new table_info ("WG_SCREEN_ACTIONS",        "WG_SCREEN_ACTION_ID",    "WG_SCREEN_ACTION_ID_SEQ"));
            l_tables.add( new table_info ("WG_ERROR_HANDLING",        "WG_ERROR_HANDLING_ID",   "WG_ERROR_HANDLING_ID_SEQ"));
            l_tables.add( new table_info ("WG_SCREEN_FIELDS",         "WG_SCREEN_FIELD_ID",     "WG_SCREEN_FIELD_ID_SEQ"));
            l_tables.add( new table_info ("WG_SCREEN_ORDER",          "WG_SCREEN_ORDER_ID",     "WG_SCREEN_ORDER_ID_SEQ"));
            l_tables.add( new table_info ("WG_SCREENS",               "WG_SCREEN_ID",           "WG_SCREEN_ID_SEQ"));
            l_tables.add( new table_info ("WG_PRESENTATIONS",         "WG_PRESENTATION_ID",     "WG_PRESENTATION_ID_SEQ"));
            l_tables.add( new table_info ("WG_SCREEN_TABLES",         "WG_SCREEN_TABLE_ID",     "WG_SCREEN_TABLE_ID_SEQ"));
            l_tables.add( new table_info ("WG_WIDGET_TYPES",          "WG_WIDGET_TYPE_CODE",    ""));
            l_tables.add( new table_info ("WG_ACTIONS",               "WG_ACTION_ID",           "WG_SCREEN_TABLE_ID_SEQ"));

            //l_p.println( "spool insert_results.txt;");
            l_p.println( "set define off;");
            l_p.println( "");
            l_p.println( "alter trigger wgsf_sequence_tab_col_biu_row disable;");
            l_p.println( "");
            l_p.println( "-------------------------------------------------------------------");
            l_p.println( "-- Make the following regular expression exchange to prepare dates.");
            l_p.println( "-- ");
            l_p.println( "-- ^, '([0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] [0-9][0-9]:[0-9][0-9]:[0-9][0-9]).0'");
            l_p.println( "-- ");
            l_p.println( "-- , to_date( '\\1', 'YYYY-MM-DD HH24:MI:SS')");
            l_p.println( "-------------------------------------------------------------------");
            l_p.println( "");
            int l_idx = 0;
            for( l_idx = 0; l_idx < l_tables.size(); ++l_idx)
            {
                table_info l_table_info = (table_info)l_tables.get( l_idx);
                String l_table_name = l_table_info.table_name();
                l_p.println( "delete from " + f_tbl_prepend + l_table_name + ";");
            }

            // Get the table counts...
            int l_iTotalNumRecords = 0;
            for( l_idx = l_tables.size() - 1; l_idx >= 0; --l_idx)
            {
                table_info l_table_info = (table_info)l_tables.get( l_idx);
                String l_table_name = l_table_info.table_name();
                String l_table_id   = l_table_info.table_id_name();
                System.out.println( "Checking Table " + l_table_name);
                String l_sql = "select count(*) from " + l_table_name;
                //System.out.println( "l_count_sql: " + l_sql);
                int l_iNumRecords = m_exec_sql.selectValueInt( l_sql);
                l_iTotalNumRecords += l_iNumRecords;
                System.out.println( "Table " + l_table_name + " has " + l_iNumRecords + " records");
            }
            System.out.println( "Total record count: " + l_iTotalNumRecords + " records.");

            l_p.println( "");

            System.out.println( "Line " + (l_iLineNumber));

            //=================================================================
            // Directo table values method.
            //=================================================================
            for( l_idx = l_tables.size() - 1; l_idx >= 0; --l_idx)
            {

                table_info l_table_info = (table_info)l_tables.get( l_idx);

                //Hashtable l_modules_id_names = null;
                //if( l_pair.first().equals( "WG_MENU"))
                //{
                //    l_modules_id_names = m_exec_sql.selectNameValueHashtable( "select module_id"
                //                                                            + ", module_name "
                //                                                            + "from modules "
                //                                                            + "where module_type='WEB' "
                //                                                            + "and enable_flag='Y' ");
                //}


                String l_table_name      = l_table_info.table_name();
                String l_table_id        = l_table_info.table_id_name();

                String l_whole_table_sql = "select * from "
                                         + l_table_name
                                         + " order by "
                                         + l_table_id
                                         ;
                System.out.println( "sql: " + l_whole_table_sql);
                wds_query l_whole_table  = m_exec_sql.select( l_whole_table_sql);

                //=============================================================
                // The the column values.
                //=============================================================
                wds_stream l_oss = new wds_sstream();
                int l_col_idx = 0;
                for( l_col_idx = 0; l_col_idx < l_whole_table.num_cols(); ++l_col_idx)
                {
                    if( l_col_idx != 0)
                        l_oss.print( "\n, ");
                    l_oss.print( l_whole_table.colName( l_col_idx));
                }
                String l_col_values = l_oss.str();
                for( int l_row_idx = 0; l_row_idx < l_whole_table.num_rows(); ++l_row_idx)
                {
                    l_p.println( "\nprompt Line " + (++l_iLineNumber));
                    wds_stream l_ross = new wds_sstream ();
                    l_ross.print( "insert into " + f_tbl_prepend + l_table_name + "\n( ");
                    l_ross.print( l_col_values);
                    l_ross.print( ")\nvalues\n( ");
                    for( l_col_idx = 0; l_col_idx < l_whole_table.num_cols(); ++l_col_idx)
                    {
                        if( l_col_idx != 0)
                            l_ross.print( "\n, ");
                        if( l_whole_table.col( l_row_idx, l_col_idx).isNull())
                        {
                            l_ross.print( "null");
                        }
                        else
                        {
                            String l_data = l_whole_table.col( l_row_idx, l_col_idx).getString();
                            l_data = wds_utils.replace( l_data, "'", "''");
                            l_data = wds_utils.replace( l_data, "\r\n", "' || chr(13) || chr(10) || '");
                            l_data = wds_utils.replace( l_data, "\n", "' || chr(10) || '");
                            l_ross.print( "'");
                            l_ross.print( l_data);
                            l_ross.print( "'");
                        }
                    }
                    l_ross.print( ");");
                    l_p.println( l_ross.str());
                }
            }

            System.out.println( "Line " + (++l_iLineNumber));
            l_p.println( "");
            l_p.println( "commit;");
            l_p.println( "");

            //=================================================================
            // Now, add the sequence adjustments.
            //=================================================================
            //for( l_idx = l_tables.size() - 1; l_idx >= 0; --l_idx)
            //{
            //    table_info l_table_info = (table_info)l_tables.get( l_idx);
            //    if( !l_table_info.table_name().equals( "WG_WIDGET_TYPES"))
            //    {
            //        l_p.println( "drop sequence " + l_table_info.table_seq_name());
            //        l_p.println( ";");
            //        l_p.println( "");
            //
            //        String l_sql = "select max( " + l_table_info.table_id_name() + ") as val "
            //                     + "from " + l_table_info.table_name();
            //
            //        System.out.println( "sql: " + l_sql);
            //        String l_strMaxValue = m_exec_sql.selectValueString( l_sql);
            //        System.out.println( "executed: " + l_strMaxValue);
            //
            //        l_p.println( "create sequence " + l_table_info.table_seq_name());
            //        l_p.println( "increment by 1");
            //        l_p.println( "start with " + (Integer.parseInt( l_strMaxValue) + 1));
            //        l_p.println( "minvalue 1 nocycle cache 20 noorder");
            //        l_p.println( ";");
            //        l_p.println( "");
            //    }
            //}

            l_p.println( "alter trigger wgsf_sequence_tab_col_biu_row enable;");
            l_p.println( "");
            if( a_which.equals( "wg"))
            {
            l_p.println( "---------------------------------------------------------------");
            l_p.println( "-- This SQL was appended to this meta data file at the request");
            l_p.println( "-- of Michelle Endres on 1/6/2006.");
            l_p.println( "---------------------------------------------------------------");
            l_p.println( "DECLARE");
            l_p.println( "  v_sid varchar2(30);");
            l_p.println( "BEGIN");
            l_p.println( "  SELECT  substr(lower(global_name),1,30)");
            l_p.println( "  INTO    v_sid");
            l_p.println( "  FROM    global_name;");
            l_p.println( "");
            l_p.println( " SAVEPOINT s1;");
            l_p.println( "");
            l_p.println( "  IF    v_sid  = 'egemqa' THEN");
            l_p.println( "        UPDATE wg_screen_actions");
            l_p.println( "        SET URL = REPLACE(URL,'uxdev.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/','uxdev.archway.com/pls/webapp_qa/frmlogin.submit&reportURL=/pls/webapp_qa/')");
            l_p.println( "        WHERE lower(url) like lower('WebGemLink?loginURL=http://uxdev.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/%');");
            l_p.println( "  ELSIF v_sid  = 'egemtst'  THEN");
            l_p.println( "        UPDATE wg_screen_actions");
            l_p.println( "        SET URL = REPLACE(URL,'uxdev.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/','uxdev.archway.com/pls/webapp_tst/frmlogin.submit&reportURL=/pls/webapp_tst/')");
            l_p.println( "        WHERE lower(url) like lower('WebGemLink?loginURL=http://uxdev.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/%');");
            l_p.println( "  ELSIF v_sid  = 'egem'  THEN");
            l_p.println( "        UPDATE wg_screen_actions");
            l_p.println( "        SET URL = REPLACE(URL,'uxdev.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/','webgem.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/')");
            l_p.println( "        WHERE lower(url) like lower('WebGemLink?loginURL=http://uxdev.archway.com/pls/webapp/frmlogin.submit&reportURL=/pls/webapp/%');");
            l_p.println( "  END IF ;");
            l_p.println( "");
            l_p.println( "  COMMIT;");
            l_p.println( "EXCEPTION");
            l_p.println( "   WHEN OTHERS THEN");
            l_p.println( "      ROLLBACK WORK TO SAVEPOINT s1;");
            l_p.println( "      raise_application_error( sqlcode, sqlerrm);");
            l_p.println( "END;");
            l_p.println( "/");
            }

            //l_p.println( "\nspool off;");
            System.out.println( "Closing l_p");
            l_p.close();
            System.out.println( "Closing l_fos");
            l_fos.close();
        }
        catch( Exception e)
        {
            System.out.println( "***** ERROR *******\n");
            e.printStackTrace( System.out);
        }
    }

    private static final String f_tbl_prepend = "";
    private wds_oracle_sp   m_sp       = null;
    private wds_oracle_sql  m_exec_sql = null;

}