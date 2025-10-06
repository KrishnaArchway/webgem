package com.wds.xml;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.DocumentBuilder;
import java.io.IOException;
import javax.xml.parsers.ParserConfigurationException;
import java.sql.SQLException;
import java.util.Vector;

import org.w3c.dom.*;


/*
 *
 *
 */
 public class wds_xml_pres_query extends wds_xml_query
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    //public static Vector extra_attributes( int    a_presentation_id
    //                                     , int    a_screen_id)
    //{
    //    Vector l_vec = new Vector ();
    //    l_vec.add( new wds_ro_pair ("pres_id",     "" + a_presentation_id));
    //    l_vec.add( new wds_ro_pair ("scrn_id",     "" + a_screen_id));
    //    return l_vec;
    //}


    public static Vector extra_attributes( int    a_presentation_id
                                         , int    a_screen_id
                                         , int    a_action_id
                                         //, String a_return_page
                                         )
    {
        Vector l_vec = new Vector ();
        l_vec.add( new wds_ro_pair ("pres_id",     "" + a_presentation_id));
        l_vec.add( new wds_ro_pair ("scrn_id",     "" + a_screen_id));
        String l_ret_url = "PRES_ID=" + a_presentation_id
                         + "&SCRN_ID=" + a_screen_id
                         + "&AID="     + a_action_id
                         ;
        //l_vec.add( new wds_ro_pair ("return_page", wds_utils.encrypt( l_ret_url)));
        return l_vec;
    }
    /*
     * This will convert a result set into an XML packet.
     */
    public wds_xml_pres_query ( wds_query a_query, Vector a_attr)
    throws ParserConfigurationException
    {
        super( a_query, a_attr);
    }

    /*
     * This will return the document in a string.  The XML in this string
     * will not contain any whitespace that is not actual text node information.
     * There will be no formatting whitespace in it.
     */
    public String getString()
    throws ParserConfigurationException
    , IOException
    {
        return super.getString();
    }

    public void htmlXmlOut( wds_stream a_wos)
    throws ParserConfigurationException
    , wds_stream_exception
    , IOException
    {
        super.htmlXmlOut( a_wos);
    }

    /*
     * This will dump an XHTML presentable traversal of the document.
     */
    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        super.dump( a_out);
    }
}
