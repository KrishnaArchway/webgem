package com.wds.utils;


import javax.mail.internet.AddressException;
import javax.mail.MessagingException;


public interface wds_properties_interface
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // Meta Data Information
    //==========================================================================
    public String menu_presentation_id();

    //==========================================================================
    // Application Specific Methods
    //==========================================================================
    public String log_property_file();

    //==========================================================================
    // Database Information
    //==========================================================================
    public String uri();

    public String driver();

    public String sid();

    public String server();

    public String port();

    public String username();

    public String password();

    public String http_base();

    public String upload_dir();
    public String asn_upload_dir();
    public String asn_upload_url();
    public String nomn_upload_dir();
    public String nomn_upload_url();
    public String approved_docs_dir();
    public String approved_image_dir();
    public String robo_image_email_from();   
    public String robo_image_email_to();     
    public String robo_image_email_subject();

    //==========================================================================
    // HTML specific
    //==========================================================================
    public int max_text_size();

    public int max_int_size();

    public int textarea_cols();

    public int textarea_rows();

    public int max_rows_per_page();

    public int change_password_presentation_id();

    public int change_password_action_id();

    public boolean show_unknown_exceptions();

    public boolean show_page_screen_id();
 
    public boolean use_datasource();
    
    public String error_email_to();
    public boolean send_exception_email();

    public String datasource_name();

    public String http_report_base();
    public String http_report_url_checklist();
    
    public String error_email_from();
    public String exception_email_subject();
    public String smtp_host();
    public int    smtp_port();
    
    public String custom_skins();
    public boolean lock_menu();
    public boolean cache_menu();
    
    public boolean dependency_change_message();
    public boolean breadcrumb_base_menu();
    public boolean require_empty_selection();

    public String report_presentation_method();

    public String default_skin_dir();
    public String asn_images_email_to();
    public String asn_images_email_subject();

 
    //public  String process_exception_email( Exception a_Exception)
    //throws wds_stream_exception
    //, wds_properties_exception;
    
    public  String process_exception_email( Exception a_Exception, String a_message)
    throws wds_stream_exception
    , wds_properties_exception;

    //==========================================================================
    // methods
    //==========================================================================
    public void dump( wds_stream a_out) throws wds_stream_exception;
}