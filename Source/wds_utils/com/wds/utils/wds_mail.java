package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import java.io.*;
import java.net.*;
import java.util.Vector;

import javax.mail.*;
import javax.mail.Authenticator;
import javax.mail.PasswordAuthentication;
import javax.mail.internet.*;
import javax.activation.*;


//=============================================================================
// Main Class
//=============================================================================
/**
 * This is a simple mail calling interface that is intended to be the sole
 * object providing mail services to the wds_utils.jar application.
 */
public class wds_mail extends wds_logging
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    
    //==========================================================================
    // Single constructor
    //==========================================================================
    public wds_mail()
    {
        super( "com.wds.utils.wds_mail");
    }    
    
    /**
     * This is the primary mail interface function to send email.  At the
     * moment, that is the only service this object supplies.
     */
    public void send( String smtpHost
                    , int smtpPort
                    , String from
                    , String to
                    , String subject
                    , String content)
    throws AddressException
    , MessagingException
    , AddressException
    {
        //=====================================================================
        // Create a mail session
        //=====================================================================
        java.util.Properties props = new java.util.Properties();

        final String username = "javawebapps@archway.com";
        final String passwd = "Password@12$";
        props.put("mail.smtp.host", smtpHost);
        props.put("mail.smtp.port", smtpPort);
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, passwd);
            }
        });
    
        //=====================================================================
        // Construct the message
        //=====================================================================
        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(from));
        msg.setRecipient(Message.RecipientType.TO, new InternetAddress(to));
        msg.setSubject(subject);
        msg.setText(content);
    
        //=====================================================================
        // Send the message
        //=====================================================================
        Transport.send(msg);
    }
    
    public static String enumeratedPrintableMimeTypeList( String a_list)
    throws wds_stream_exception
    {
        Vector l_vec = wds_utils.split( a_list, "|");

        if( l_vec.size() == 0)
            return "Extension List Empty";

        if( l_vec.size() == 1)
            return "*." + (String)l_vec.get( 0);

        if( l_vec.size() == 2)
            return "*." + ((String)l_vec.get( 0) + " or *." + (String)l_vec.get( 1));

        wds_stream l_oss = new wds_sstream ();            
        for( int i = 0; i < l_vec.size() - 1; ++i)
            l_oss.print( "*."
                       + ((String)l_vec.get( i)).toLowerCase()
                       + ", "
                       );
        l_oss.print( " or *."
                   + ((String)l_vec.get( l_vec.size() - 1)).toLowerCase()
                   );

        return l_oss.str();
    }

    public static boolean isInMimeTypeList( String a_file, String a_list)
    {
        String l_fn = wds_utils.rightMost( a_file, "/");
        if( a_file.indexOf( ".") == -1)
            return false;
        
        String l_list = "|" + a_list.toLowerCase() + "|";
        String l_ext  = wds_utils.rightMost( a_file, ".").toLowerCase();

        return l_list.indexOf( "|" + l_ext + "|") != -1;
    }
    
    public void sendAttachements( String smtpHost
                                , int smtpPort
                                , String from
                                , String fromUserName
                                , String to
                                , String subject
                                , String content
                                , Vector a_attachements
                                )
    throws wds_mail_exception
    {
        try
        {
            //=====================================================================
            // Create a mail session
            //=====================================================================
            java.util.Properties props = new java.util.Properties();

            final String username = "javawebapps@archway.com";
            final String passwd = "Password@12$";
            props.put("mail.smtp.host", smtpHost);
            props.put("mail.smtp.port", smtpPort);
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(username, passwd);
                }
            });
           
        
            //=====================================================================
            // Define message
            //=====================================================================
            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
            message.setSubject( subject);

            //=====================================================================
            // Create the multi-part
            //=====================================================================
            Multipart multipart = new MimeMultipart();

            //=====================================================================
            // Create part one
            //=====================================================================
            BodyPart messageBodyPart = new MimeBodyPart();

            //=====================================================================
            // Fill the message
            //=====================================================================
            messageBodyPart.setText( content);

            //=====================================================================
            // Add the first part
            //=====================================================================
            multipart.addBodyPart(messageBodyPart);

            for( int i = 0; i < a_attachements.size(); ++i)
            {
                String l_fileName = (String)a_attachements.get( i);
                //wds_mail_attachment l_mailAttachement = (wds_mail_attachment)a_attachements.get( i);
                
                //=================================================================
                // Part two is attachment
                //=================================================================
                messageBodyPart = new MimeBodyPart();
                DataSource source = new FileDataSource( l_fileName);
                messageBodyPart.setDataHandler(new DataHandler(source));
                messageBodyPart.setFileName( wds_utils.rightMost( l_fileName, "/"));

                //=================================================================
                // Add the second part
                //=================================================================
                multipart.addBodyPart(messageBodyPart);
            }
            
            //=====================================================================
            // Put parts in message
            //=====================================================================
            message.setContent(multipart);

            //=====================================================================
            // Send message
            //=====================================================================
            Transport.send(message);
        }
        catch( Exception e)
        {
            throw new wds_mail_exception (e.getMessage());
        }
    }
    
}
