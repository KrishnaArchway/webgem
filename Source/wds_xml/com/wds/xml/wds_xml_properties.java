package com.wds.xml;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import com.wds.html.*;
import java.io.*;
import java.util.*;
import org.w3c.dom.*;
import org.xml.sax.*;
import javax.xml.parsers.ParserConfigurationException;
import java.lang.ClassNotFoundException;

import javax.mail.internet.AddressException;
import javax.mail.MessagingException;
import javax.servlet.ServletConfig;

/*
 * This class uses the ServletConfig object to initialize the properties
 * that the application will use.  The "xml" part of the name comes from
 * a prior way that we had implemented the proerties, but seemed relevant
 * becuase the application paramters are set in the application container
 * XML configuration files.  (Example: web.xml in Tomcat)
 */
public class wds_xml_properties implements wds_properties_interface // extends wds_logging
{
    public static void initialize( ServletConfig a_ServletConfig)
    {
        if( !wds_logging.isPropertiesSet())
        {
            wds_properties_interface l_properties = null;
            l_properties = new wds_xml_properties( a_ServletConfig);
            wds_logging.set_properties( l_properties);
        }
    }

    public void debug( String s)
    { } // Do nothing on purpose...

    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    /**
     * The constructor get's the properties from the applciations ServletConfig
     * objects and loads them to member variables.  There is a one-to-one
     * relationship between member variables and the accessor functions created
     * for access to them.
     */
    public wds_xml_properties ( ServletConfig  a_ServletConfig)
    {
        //super( "com.wds.xml.wds_xml_properties");
        debug( "wds_xml_properties::wds_xml_properties");
        get_properties( a_ServletConfig);
        //wds_xml_properties.get_properties( this);
    }

    /**
     * This is this objects copy contructor.  It copies the member varaibles
     * and does not "load" them as the other constructor does.
     */
    public wds_xml_properties( wds_xml_properties a_properties)
    {
        //super( "com.wds.xml.wds_xml_properties");
        m_http_base                       = a_properties.m_http_base;
        m_http_report_base                = a_properties.m_http_report_base;
        m_http_report_url_checklist       = a_properties.m_http_report_url_checklist;
        m_menu_presentation_id            = a_properties.m_menu_presentation_id;
        m_log_property_file               = a_properties.m_log_property_file;
        m_uri                             = a_properties.m_uri;
        m_driver                          = a_properties.m_driver;
        m_sid                             = a_properties.m_sid;
        m_server                          = a_properties.m_server;
        m_port                            = a_properties.m_port;
        m_username                        = a_properties.m_username;
        m_password                        = a_properties.m_password;
        m_max_text_size                   = a_properties.m_max_text_size;
        m_max_int_size                    = a_properties.m_max_int_size;
        m_textarea_cols                   = a_properties.m_textarea_cols;
        m_textarea_rows                   = a_properties.m_textarea_rows;
        m_change_password_presentation_id = a_properties.m_change_password_presentation_id;
        m_change_password_action_id       = a_properties.m_change_password_action_id;
        m_max_rows_per_page               = a_properties.m_max_rows_per_page;
        m_show_unknown_exceptions         = a_properties.m_show_unknown_exceptions;
        m_show_page_screen_id             = a_properties.m_show_page_screen_id;
        m_error_email_to                  = a_properties.m_error_email_to;
        m_default_skin_dir                = a_properties.m_default_skin_dir;
        m_asn_images_email_to             = a_properties.m_asn_images_email_to;
        m_asn_images_email_subject        = a_properties.m_asn_images_email_subject;
        m_send_exception_email            = a_properties.m_send_exception_email;
        m_error_email_from                = a_properties.m_error_email_from;
        m_smtp_host                       = a_properties.m_smtp_host;
        m_smtp_port                       = a_properties.m_smtp_port;
        m_custom_skins                    = a_properties.m_custom_skins;
        m_report_presentation_method      = a_properties.m_report_presentation_method;
        m_lock_menu                       = a_properties.m_lock_menu;
        m_cache_menu                      = a_properties.m_cache_menu;
        m_breadcrumb_base_menu            = a_properties.m_breadcrumb_base_menu;
        m_require_empty_selection         = a_properties.m_require_empty_selection;
        m_dependency_change_message       = a_properties.m_dependency_change_message;
        m_exception_email_subject         = a_properties.m_exception_email_subject;
        m_use_datasource                  = a_properties.m_use_datasource;
        m_datasource_name                 = a_properties.m_datasource_name;
        m_upload_dir                      = a_properties.m_upload_dir;
        m_asn_upload_dir                  = a_properties.m_asn_upload_dir;
        m_asn_upload_url                  = a_properties.m_asn_upload_url;
        m_nomn_upload_dir                 = a_properties.m_nomn_upload_dir;
        m_nomn_upload_url                 = a_properties.m_nomn_upload_url;
        m_approved_image_dir              = a_properties.m_approved_image_dir;
        m_approved_docs_dir               = a_properties.m_approved_docs_dir;
    	m_robo_image_email_from			  = a_properties.m_robo_image_email_from;	
    	m_robo_image_email_to             = a_properties.m_robo_image_email_to;  
    	m_robo_image_email_subject        = a_properties.m_robo_image_email_subject;
    }
    
    /**
     * Returns the applications datasource_name application property.
     */
    public String upload_dir()
    { return m_upload_dir; }
    
    /**
     * Returns the applications datasource_name application property.
     */
    public String asn_upload_dir()
    { return m_asn_upload_dir; }
    public String asn_upload_url()
    { return m_asn_upload_url; }
    
    /**
     * Returns the applications datasource_name application property.
     */
    public String nomn_upload_dir()
    { return m_nomn_upload_dir; }
    public String nomn_upload_url()
    { return m_nomn_upload_url; }
    
    /**
     * Returns the applications datasource_name application property.
     */
    public String approved_image_dir()
    { return m_approved_image_dir; }    
    public String approved_docs_dir()
    { return m_approved_docs_dir; }        
    
    /**
     * Returns the applications datasource_name application property.
     */
    public String datasource_name()
    { return m_datasource_name; }
    
    /**
     * Returns the applications use_datasource application property.
     */
    public boolean use_datasource()
    { return m_use_datasource; }
    
    /**
     * Returns the applications error_email_to application property.
     */
    public String error_email_to()
    { return m_error_email_to; }

    /**
     * Returns the applications default_skin_dir application property.
     */
    public String default_skin_dir()
    { return m_default_skin_dir; }

    /**
     * Returns the applications asn_images_email_to application property.
     */
    public String asn_images_email_to()
    { return m_asn_images_email_to; }

    /**
     * Returns the applications asn_images_email_subject application property.
     */
    public String asn_images_email_subject()
    { return m_asn_images_email_subject; }

    /**
     * This should be set to true if you want emails sent in the case of an
     * exception.
     */
    public boolean send_exception_email()
    { return m_send_exception_email; }

    /**
     * Returns the applications error_email_from application property.
     */
    public String error_email_from()
    { return m_error_email_from; }
    
    /**
     * Returns the applications exception_email_subject application property.
     */
    public String exception_email_subject()
    { return m_exception_email_subject; }
    
    /**
     * Returns the applications ROBO_IMAGE_EMAIL_FROM application property.
     */
    public String robo_image_email_from()
    { return m_robo_image_email_from; }
    
    /**
     * Returns the applications ROBO_IMAGE_EMAIL_TO application property.
     */
    public String robo_image_email_to()
    { return m_robo_image_email_to; }    
    
    /**
     * Returns the applications ROBO_IMAGE_EMAIL_SUBJECT application property.
     */
    public String robo_image_email_subject()
    { return m_robo_image_email_subject; }
    
    
    /**
     * Returns the applications smtp_host application property.
     */
    public String smtp_host()
    { return m_smtp_host; }
    
    /**
     * Returns the applications smtp_port application property.
     */
    public int smtp_port()
    { return m_smtp_port; }

    /**
     * Gives a bar delimited list of client custom skins.  Example |195|244|
     * means that both 195 and 244 have custom skins.  That means that there
     * is a directory in skins called 195 or 244 and that it has a file called
     * index.html in it which is the skin.
     */
    public String custom_skins()
    { return m_custom_skins; }

    /**
     * This is used to select one of the three methods of presenting pop-ups
     * 
     * 1) popup          : This uses the popup.  The advantage, is there are no
     *                     back button issues, the disadvantage is it conflicts with
     *                     a popup blocker.
     * 
     * 2) client_forward : This uses the client side method of URL forwarding.
     *                     The advantage is it doesn't get intercepted by by
     *                     the security window as the server_forward method.
     *                     The disadvantage is the 'double back problems'.
     * 
     * 3) server_forward : This uses the server forwarding solution which utilizes
     *                     the javax.servlet.http.HttpServletResponse.redirect to
     *                     accomplish the task.  It does not work at all.
     */
    public String report_presentation_method()
    { return m_report_presentation_method; }

    /**
     * This will lock the menu so it uses the original Archway menu and does
     * not allow access to our internal menus.
     */
    public boolean lock_menu()
    { return m_lock_menu; }

    /**
     * This will make it so the main archway menu is retrieved on logon
     * otherwise it is refreshed on every visit to the menu.
     */
    public boolean cache_menu()
    { return m_cache_menu; }

    /**
      * Should we include the base menu in breadcrumbs?
      */  
    public boolean breadcrumb_base_menu()
    { return m_breadcrumb_base_menu; }

    /**
      * Should a required empty list have a null selection?
      */  
    public boolean require_empty_selection()
    { return m_require_empty_selection; }

    /**
     * This will make it so the main archway menu is retrieved on logon
     * otherwise it is refreshed on every visit to the menu.
     */
    public boolean dependency_change_message()
    { return m_dependency_change_message; }
    
    //==========================================================================
    // Meta Data Information
    //==========================================================================
    /**
     * Returns the applications menu_presentation_id application property.
     */
    public String menu_presentation_id()
    { return m_menu_presentation_id; }

    //==========================================================================
    // Application Specific Methods
    //==========================================================================
    /**
     * Returns the applications log_property_file application property.
     */
    public String log_property_file()
    { return m_log_property_file; }

    //==========================================================================
    // Database Information
    //==========================================================================
    /**
     * Returns the applications http_base application property.
     */
    public String http_base()
    { return m_http_base; }

    /**
     * Returns the applications http_base application property.
     */
    public String http_report_base()
    { return m_http_report_base; }

    /**
     * Returns the applications http_base application property.
     */
    public String http_report_url_checklist()
    { return m_http_report_url_checklist; }

    /**
     * Returns the applications uri application property.
     */
    public String uri()
    { return m_uri; }

    /**
     * Returns the applications driver application property.
     */
    public String driver()
    { return m_driver; }

    /**
     * Returns the applications sid application property.
     */
    public String sid()
    { return m_sid; }

    /**
     * Returns the applications server application property.
     */
    public String server()
    { return m_server; }

    /**
     * Returns the applications port application property.
     */
    public String port()
    { return m_port; }

    /**
     * Returns the applications username application property.
     */
    public String username()
    { return m_username; }

    /**
     * Returns the applications password application property.
     */
    public String password()
    { return m_password; }

    //==========================================================================
    // HTML specific
    //==========================================================================
    /**
     * Returns the applications max_text_size application property.
     */
    public int max_text_size()
    { return m_max_text_size; }

    /**
     * Returns the applications max_int_size application property.
     */
    public int max_int_size()
    { return m_max_int_size; }

    /**
     * Returns the applications textarea_cols application property.
     */
    public int textarea_cols()
    { return m_textarea_cols; }

    /**
     * Returns the applications textarea_rows application property.
     */
    public int textarea_rows()
    { return m_textarea_rows; }
    
    /**
     * Returns the applications change_password_presentation_id application property.
     */
    public int change_password_presentation_id()
    { return m_change_password_presentation_id; }

    /**
     * Returns the applications change_password_action_id application property.
     */
    public int change_password_action_id()
    { return m_change_password_action_id; }

    /**
     * Returns the applications max_rows_per_page application property.
     */
    public int max_rows_per_page()
    { return m_max_rows_per_page; }

    /**
     * Returns the applications show_unknown_exceptions application property.
     */
    public boolean show_unknown_exceptions()
    { return m_show_unknown_exceptions; }

    /**
     * Returns the applications show_page_screen_id application property.
     */
    public boolean show_page_screen_id()
    { return m_show_page_screen_id; }

    //==========================================================================
    // methods
    //==========================================================================
    /**
     * This meber function was provided as a way to do a text dump of the
     * properties vs. the usual dump target of an HTML grid.
     */ 
    public void dumpText( wds_stream a_out)
    throws wds_stream_exception
    {
        a_out.println( "change_password_action_id       : " + change_password_action_id());
        a_out.println( "change_password_presentation_id : " + change_password_presentation_id());
        a_out.println( "datasource_name                 : " + datasource_name());
        a_out.println( "upload_dir                      : " + upload_dir());
        a_out.println( "asn_upload_dir                  : " + asn_upload_dir());
        a_out.println( "asn_upload_url                  : " + asn_upload_url());
        a_out.println( "nomn_upload_dir                 : " + nomn_upload_dir());
        a_out.println( "nomn_upload_url                 : " + nomn_upload_url());
        a_out.println( "approved_image_dir              : " + approved_image_dir());
        a_out.println( "approved_docs_dir               : " + approved_docs_dir());
        a_out.println( "dependency_change_message       : " + dependency_change_message());
        a_out.println( "driver                          : " + driver());
        a_out.println( "send_exception_email            : " + send_exception_email());
        a_out.println( "error_email_from                : " + error_email_from());
        a_out.println( "error_email_to                  : " + error_email_to());
        a_out.println( "default_skin_dir                : " + default_skin_dir());
        a_out.println( "asn_images_email_to             : " + asn_images_email_to());
        a_out.println( "asn_images_email_subject        : " + asn_images_email_subject());
        a_out.println( "exception_email_subject         : " + exception_email_subject());
        a_out.println( "http_base                       : " + http_base());
        a_out.println( "http_report_base                : " + http_report_base());
        a_out.println( "http_report_url_checklist       : " + http_report_url_checklist());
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
        a_out.println( "report_presentation_method      : " + report_presentation_method());
        a_out.println( "lock_menu                       : " + lock_menu());
        a_out.println( "cache_menu                      : " + cache_menu());
        a_out.println( "breadcrumb_base_menu            : " + breadcrumb_base_menu());
        a_out.println( "require_empty_selection         : " + require_empty_selection());
        a_out.println( "textarea_cols                   : " + textarea_cols());
        a_out.println( "textarea_rows                   : " + textarea_rows());
        a_out.println( "username                        : " + username());
        a_out.println( "use_datasource                  : " + use_datasource());
        a_out.println( "robo_image_email_from			: " + robo_image_email_from());
        a_out.println( "robo_image_email_to             : " + robo_image_email_to());  
        a_out.println( "robo_image_email_subject        : " + robo_image_email_subject());

      //a_out.println( "password                        : " + assword());
    }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        a_out.println( "<p>Search this page to see if the phrase <b>-null-</b> exists anywhere on this page "
                     + "other than in this paragraph.  If it does, then the Oracle10g instance "
                     + "hosting this application does not have the correcsponding parameter in the "
                     + "<b>web.xml</b> file.  Please continue checking this until there "
                     + "are no <b>-null-</b> left as parameter values.  Then the deployment initialization "
                     + "parameters are correct for deployment.  Otherwise, they are not. "
                     + "</p>"
                     );
        a_out.println( "<table border=\"1\">");
        a_out.println( "<tr><th colspan=\"2\">");
        a_out.println( "wds_oracle_sql parameters:");
        a_out.println( "</th></tr>");
        a_out.println( "<tr><td>http_base</td><td>"                 + http_base()                 + "</td></tr>");
        a_out.println( "<tr><td>http_report_base</td><td>"          + http_report_base()          + "</td></tr>");
        a_out.println( "<tr><td>http_report_url_checklist</td><td>" + http_report_url_checklist() + "</td></tr>");
        
        a_out.println( "<tr><td>menu_presentation_id</td><td>"    + menu_presentation_id() + "</td></tr>");
        a_out.println( "<tr><td>log_property_file</td><td>"       + log_property_file()    + "</td></tr>");

        a_out.println( "<tr><td>driver</td><td>"                          + driver()            + "</td></tr>");
        a_out.println( "<tr><td>sid</td><td>"                             + sid()               + "</td></tr>");
        a_out.println( "<tr><td>server</td><td>"                          + server()            + "</td></tr>");
        a_out.println( "<tr><td>port</td><td>"                            + port()              + "</td></tr>");
        a_out.println( "<tr><td>username</td><td>"                        + username()          + "</td></tr>");
      //a_out.println( "<tr><td>password</td><td>"                        + password()          + "</td></tr>");

        a_out.println( "<tr><td>max_text_size</td><td>"                   + max_text_size()           + "</td></tr>");
        a_out.println( "<tr><td>max_int_size</td><td>"                    + max_int_size()            + "</td></tr>");
        a_out.println( "<tr><td>textarea_cols</td><td>"                   + textarea_cols()           + "</td></tr>");
        a_out.println( "<tr><td>textarea_rows</td><td>"                   + textarea_rows()           + "</td></tr>");
        a_out.println( "<tr><td>change_password_presentation_id</td><td>" + change_password_presentation_id() + "</td></tr>");
        a_out.println( "<tr><td>change_password_action_id</td><td>"       + change_password_action_id() + "</td></tr>");
        a_out.println( "<tr><td>max_rows_per_page</td><td>"               + max_rows_per_page()         + "</td></tr>");
        a_out.println( "<tr><td>show_unknown_exceptions</td><td>"         + show_unknown_exceptions()   + "</td></tr>");
        a_out.println( "<tr><td>show_page_screen_id</td><td>"             + show_page_screen_id()       + "</td></tr>");
        a_out.println( "<tr><td>dependency_change_message</td><td>"       + dependency_change_message() + "</td></tr>");
        a_out.println( "<tr><td>send_exception_email</td><td>"            + send_exception_email()      + "</td></tr>");
        a_out.println( "<tr><td>error_email_to</td><td>"                  + error_email_to()            + "</td></tr>");
        a_out.println( "<tr><td>default_skin_dir</td><td>"                + default_skin_dir()          + "</td></tr>");
        a_out.println( "<tr><td>asn_images_email_to</td><td>"             + asn_images_email_to()       + "</td></tr>");
        a_out.println( "<tr><td>asn_images_email_subject</td><td>"        + asn_images_email_subject()  + "</td></tr>");
        a_out.println( "<tr><td>error_email_from</td><td>"                + error_email_from()          + "</td></tr>");

        a_out.println( "<tr><td>exception_email_subject</td><td>"         + exception_email_subject()    + "</td></tr>");
        a_out.println( "<tr><td>smtp_host</td><td>"                       + smtp_host()                  + "</td></tr>");
        a_out.println( "<tr><td>smtp_port</td><td>"                       + smtp_port()                  + "</td></tr>");
        a_out.println( "<tr><td>custom_skins</td><td>"                    + custom_skins()               + "</td></tr>");
        a_out.println( "<tr><td>report_presentation_method</td><td>"      + report_presentation_method() + "</td></tr>");
        a_out.println( "<tr><td>lock_menu</td><td>"                       + lock_menu()                  + "</td></tr>");
        a_out.println( "<tr><td>cache_menu</td><td>"                      + cache_menu()                 + "</td></tr>");
        a_out.println( "<tr><td>breadcrumb_base_menu</td><td>"            + breadcrumb_base_menu()       + "</td></tr>");
        a_out.println( "<tr><td>require_empty_selection</td><td>"         + require_empty_selection()    + "</td></tr>");

        a_out.println( "<tr><td>use_datasource</td><td>"                  + use_datasource()          + "</td></tr>");
        a_out.println( "<tr><td>datasource_name</td><td>"                 + datasource_name()         + "</td></tr>");
        a_out.println( "<tr><td>upload_dir</td><td>"                      + upload_dir()              + "</td></tr>");
        a_out.println( "<tr><td>asn_upload_dir</td><td>"                  + asn_upload_dir()          + "</td></tr>");
        a_out.println( "<tr><td>asn_upload_url</td><td>"                  + asn_upload_url()          + "</td></tr>");
        a_out.println( "<tr><td>nomn_upload_dir</td><td>"                 + nomn_upload_dir()         + "</td></tr>");
        a_out.println( "<tr><td>nomn_upload_url</td><td>"                 + nomn_upload_url()         + "</td></tr>");
        a_out.println( "<tr><td>approved_image_dir</td><td>"              + approved_image_dir()      + "</td></tr>");
        a_out.println( "<tr><td>approved_docs_dir</td><td>"               + approved_docs_dir()       + "</td></tr>");
        a_out.println( "<tr><td>robo_image_email_from</td><td>"   		  +	robo_image_email_from()   + "</td></tr>"); 
        a_out.println( "<tr><td>robo_image_email_to</td><td>"             + robo_image_email_to()     + "</td></tr>");
        a_out.println( "<tr><td>robo_image_email_subject</td><td>"        + robo_image_email_subject()+ "</td></tr>");
                          
        a_out.println( "</table>");
    }       
            
    public String process_exception_email( Exception a_Exception, String a_message)
    throws wds_stream_exception
    , wds_properties_exception
    {
        wds_stream l_out = new wds_sstream ();
        // Here we need to send out exception emails...
        l_out.println( "+----------------------------------------------------------");
        l_out.println( "| Exception Message: " + a_message);
        // Here, send a_out.str() as the body of the exception
        
        return process_exception_email( l_out, a_Exception);
    }

    public String process_exception_email( wds_stream a_out, Exception a_Exception)
    throws wds_stream_exception
    , wds_properties_exception
    {
        if( send_exception_email() == false)
        {
            String l_msg = "** ERROR EMAIL REPRESSED";
            //m_log.debug( l_msg);
            return l_msg;
        }

        // error_email_to()   - Who To
        // error_email_from() - Who From
        // a_out.str()        - Add String Message
        // a_oout....
        try
        {
            a_out.println( "+----------------------------------------------------------");
            a_out.println( "| Application Exception: " + (a_Exception.getMessage() == null ? "** NONE PROVIDED ** " : a_Exception.getMessage()));
            a_out.println( "| Message Generated On : " + (new wds_dateobj ()).dateTimeStr());
            a_out.println( "+----------------------------------------------------------");
            a_out.println( "| Application Parameters:");
            a_out.println( "+----------------------------------------------------------");
            dumpText( a_out);
            a_out.println( "+----------------------------------------------------------");
            a_out.println( "| Stack Trace:");
            a_out.println( "+----------------------------------------------------------");
            a_out.dumpStackTrace( a_Exception);
            a_out.println( "+----------------------------------------------------------");
        
            wds_mail l_mail = new wds_mail ();
            try
            {
                l_mail.send( smtp_host()
                           , smtp_port()
                           , error_email_from()
                           , error_email_to()
                           , exception_email_subject()
                           , a_out.str()
                           );
            }
            catch( Exception e)
            {
                a_out.println( "+------------------------------------------------------");
                a_out.println( "| *** COULD NOT SEND EMAIL  COULD NOT SEND EMAIL  COULD NOT");
                a_out.println( "+------------------------------------------------------");
                a_out.println( "| Message: " + e.getMessage());
                a_out.println( "+------------------------------------------------------");
                a_out.println( "| *** COULD NOT SEND EMAIL  COULD NOT SEND EMAIL  COULD NOT");
                a_out.println( "+------------------------------------------------------");
            }
        }
        catch( Exception e)
        {
            throw new wds_properties_exception( e.getMessage());
        }
        
        return a_out.str();
    }
    
    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================
    private synchronized void get_properties( ServletConfig a_ServletConfig)
    {
        debug( "wds_xml_properties::get_properties");
        
        Enumeration params = a_ServletConfig.getInitParameterNames();
        while (params.hasMoreElements()) 
        {
            String l_attr_name  = (String) params.nextElement();
            String l_attr_value = a_ServletConfig.getInitParameter( l_attr_name);
            m_hash.put( l_attr_name, l_attr_value);
        }
        load();
    }

    private String get_property_string( String a_name)
    {
        debug( "wds_xml_properties::get_property_string: " + a_name);
        debug( "wds_xml_properties::get_property_string: " + (m_hash.get( a_name) == null ? wds_form.f_null_option : (String)m_hash.get( a_name)));
        if( m_hash.get( a_name) == null)
            return wds_form.f_null_option;
        return (String)m_hash.get( a_name);
    }

    private int get_property_int( String a_name)
    {
        debug( "wds_xml_properties::get_property_int: " + a_name);
        debug( "wds_xml_properties::get_property_int: " + (m_hash.get( a_name) == null ? wds_form.f_null_option : (String)m_hash.get( a_name)));
        if( m_hash.get( a_name) == null)
            return -1;
        return Integer.parseInt( (String)m_hash.get( a_name));
    }

    private boolean get_property_boolean( String a_name)
    {
        debug( "wds_xml_properties::get_property_boolean: " + a_name);
        debug( "wds_xml_properties::get_property_boolean: " + (m_hash.get( a_name) == null ? wds_form.f_null_option : (String)m_hash.get( a_name)));
        if( m_hash.get( a_name) == null)
            return false;
        return ((String)m_hash.get( a_name)).toUpperCase().equals( "TRUE");
    }

    private void load()
    {
        m_http_base                       = get_property_string( "http_base");
        m_http_report_base                = get_property_string( "http_report_base");
        m_http_report_url_checklist       = get_property_string( "http_report_url_checklist");
        m_menu_presentation_id            = get_property_string( "menu_presentation_id");
        m_log_property_file               = get_property_string( "log_property_file");
        m_uri                             = get_property_string( "uri");
        m_driver                          = get_property_string( "driver");
        m_sid                             = get_property_string( "sid");
        m_server                          = get_property_string( "server");
        m_port                            = get_property_string( "port");
        m_username                        = get_property_string( "username");
        m_password                        = get_property_string( "password");
        m_max_text_size                   = get_property_int( "max_text_size");
        m_max_int_size                    = get_property_int( "max_int_size");
        m_textarea_cols                   = get_property_int( "textarea_cols");
        m_textarea_rows                   = get_property_int( "textarea_rows");
        m_change_password_presentation_id = get_property_int( "change_password_presentation_id");
        m_change_password_action_id       = get_property_int( "change_password_action_id");
        
        m_max_rows_per_page               = get_property_int( "max_rows_per_page");
        m_show_unknown_exceptions         = get_property_boolean( "show_unknown_exceptions");
        m_show_page_screen_id             = get_property_boolean( "show_page_screen_id");

        m_send_exception_email            = get_property_boolean( "send_exception_email");
        m_error_email_to                  = get_property_string( "error_email_to");
        m_default_skin_dir                = get_property_string( "default_skin_dir");
        m_asn_images_email_to             = get_property_string( "asn_images_email_to");
        m_asn_images_email_subject        = get_property_string( "asn_images_email_subject");
        m_error_email_from                = get_property_string( "error_email_from");

        m_exception_email_subject         = get_property_string( "exception_email_subject");
        m_smtp_host                       = get_property_string( "smtp_host");
        m_smtp_port                       = get_property_int( "smtp_port");
        m_custom_skins                    = get_property_string( "custom_skins");
        m_report_presentation_method      = get_property_string( "report_presentation_method");
        m_lock_menu                       = get_property_boolean( "lock_menu");
        m_cache_menu                      = get_property_boolean( "cache_menu");
        m_breadcrumb_base_menu            = get_property_boolean( "breadcrumb_base_menu");
        m_require_empty_selection         = get_property_boolean( "require_empty_selection");
        m_dependency_change_message       = get_property_boolean( "dependency_change_message");
        
        m_datasource_name                 = get_property_string( "datasource_name");
        m_upload_dir                      = get_property_string( "upload_dir");
        m_asn_upload_dir                  = get_property_string( "asn_upload_dir");
        m_asn_upload_url                  = get_property_string( "asn_upload_url");
        m_nomn_upload_dir                 = get_property_string( "nomn_upload_dir");
        m_nomn_upload_url                 = get_property_string( "nomn_upload_url");
        m_use_datasource                  = get_property_boolean( "use_datasource");
        
        m_approved_image_dir              = get_property_string( "approved_image_dir");
        m_approved_docs_dir               = get_property_string( "approved_docs_dir");
		
		m_robo_image_email_from           = get_property_string( "robo_image_email_from");   
		m_robo_image_email_to             = get_property_string( "robo_image_email_to");     
		m_robo_image_email_subject        = get_property_string( "robo_image_email_subject");
		
    }

    private String     m_http_base;
    private String     m_http_report_url_checklist;
    private String     m_http_report_base;
    private String     m_menu_presentation_id;
    private String     m_log_property_file;
    private String     m_uri;
    private String     m_driver;
    private String     m_sid;
    private String     m_server;
    private String     m_port;
    private String     m_username;
    private String     m_password;
    private String     m_upload_dir;
    private String     m_asn_upload_dir;
    private String     m_asn_upload_url;
    private String     m_nomn_upload_dir;
    private String     m_nomn_upload_url;
    private String     m_approved_image_dir;
    private String     m_approved_docs_dir;
    private String     m_datasource_name;
    private int        m_max_text_size;
    private int        m_max_int_size;
    private int        m_textarea_cols;
    private int        m_textarea_rows;
    private int        m_max_rows_per_page;
    private int        m_change_password_presentation_id;
    private int        m_change_password_action_id;
    private boolean    m_show_unknown_exceptions;
    private boolean    m_show_page_screen_id;
    private boolean    m_use_datasource;

    private boolean    m_send_exception_email;
    private String     m_error_email_to;
    private String     m_default_skin_dir;
    private String     m_asn_images_email_to;
    private String     m_asn_images_email_subject;
    private String     m_error_email_from;

    private String     m_exception_email_subject;
    private String     m_smtp_host;
    private int        m_smtp_port;
    private String     m_custom_skins;
    private String     m_report_presentation_method;
    private boolean    m_lock_menu;
    private boolean    m_cache_menu;
    private boolean    m_breadcrumb_base_menu;
    private boolean    m_require_empty_selection;
    private boolean    m_dependency_change_message;

    private Hashtable  m_hash = new Hashtable ();
    
    private String     m_robo_image_email_from;   
    private String     m_robo_image_email_to;     
    private String     m_robo_image_email_subject;
}
