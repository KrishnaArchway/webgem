<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream l_out = new mde_skinstream ( out);
wds_oracle_sp  l_sp1 = null;
wds_oracle_sp  l_sp  = null;
wds_oracle_sp  l_spm = null;

if( wds_html_page.isDebug( request, session))
    l_out.println( "<h1>Debug On</h1>");

try
{
    wds_html_page.printParameters( session, request, l_out);

    //l_sp1 = new wds_oracle_sp ("gem_security_logon_pkg.setLoginId", 1);
    l_sp1 = new wds_oracle_sp ("wg_api_pkg.set_context", 1);
    l_sp1.setString( request.getParameter( "LOGON_NAME").toUpperCase());
    if( wds_html_page.isDebug( request, session))
        l_sp1.dump( l_out);
    l_sp1.execute();

    if( wds_html_page.isDebug( request, session))
        l_out.println( "<h1>Sucess setting login id</h1>");

    l_sp = new wds_oracle_sp (l_sp1, "wg_api_pkg.wg_login_validation", 5);
    l_sp.setString( request.getParameter( "LOGON_NAME").toUpperCase());
    l_sp.setString( request.getParameter( "LOGON_PASSWORD"));
    l_sp.setOutString();
    l_sp.setOutString();
    l_sp.setOutString();

    if( wds_html_page.isDebug( request, session))
        l_sp.dump( l_out);
    l_sp.execute();

    String l_result   = l_sp.getOutString( 3);
    String l_client   = l_sp.getOutString( 4);
    String l_username = l_sp.getOutString( 5);
    // This variable is used to connect to the old web gem system (see below)
    String l_password = request.getParameter( "LOGON_PASSWORD");
    String l_skindir  = l_sp.properties().default_skin_dir(); // This is the default skin.  It is used if there is no customization.
    
    if( wds_properties.GetProperties().custom_skins().indexOf( "|" + l_client + "|") != -1)
        l_skindir = l_client;    

    if( wds_html_page.isDebug( request, session))
    {
        l_out.println( "<h1>l_result: "   + l_result   + "</h1>");
        l_out.println( "<h1>l_client: "   + l_client   + "</h1>");
        l_out.println( "<h1>l_username: " + l_username + "</h1>");
        l_out.println( "<h1>l_skindir: "  + l_skindir  + "</h1>");
        l_out.println( "<h1>IS_IE: "  + (String)request.getParameter( "FRM_IS_IE") + "</h1>");
        l_out.println( "<h1>IS_MAC: "  + (String)request.getParameter( "FRM_IS_MAC") + "</h1>");
    }

    if( l_result.equals( "Y"))
    {
        //l_out.println( "<h1>SUCCEEDED</h1>");
        wds_xml_session l_xsession = new wds_xml_session ();
        l_xsession.add( "client",    l_client == null ? "28" : l_client);
        l_xsession.add( "user_id",   ((String)request.getParameter( "LOGON_NAME").toUpperCase()));
        l_xsession.add( "user_name", l_username);
        l_xsession.add( "skin_dir",  l_skindir);
        l_xsession.add( "win_ie",    ( (    (((String)request.getParameter( "FRM_IS_IE")).equals( "true"))
                                         && (((String)request.getParameter( "FRM_IS_MAC")).equals( "false")))
                                     ? "Y"
                                     : "N"
                                     ));

        //=====================================================================
        // Figure out ASN privileges
        //=====================================================================
        wds_oracle_sql l_exec = new wds_oracle_sql (l_sp1);
        wds_query l_results = l_exec.select( "select frmASNInitPage.is_acs_inventory_analyst( '" 
                                           + ((String)request.getParameter( "LOGON_NAME").toUpperCase())
                                           + "') from dual"
                                           );
        l_xsession.add( "is_inv_analyst", l_results.col( 0, 0).getString());

        //=====================================================================
        // This block is used to connect to the old web gem system
        //=====================================================================
        String uid = ((String)request.getParameter( "LOGON_NAME").toUpperCase());
        String pw = request.getParameter( "LOGON_PASSWORD");
        session.putValue("user_id", ((String)request.getParameter( "LOGON_NAME").toUpperCase()));
		session.putValue("user_pw", request.getParameter( "LOGON_PASSWORD"));
       
        l_out.println( "<h4>Session Variables</h4>");
        if( wds_html_page.isDebug( request, session))
            l_xsession.xmlTXHtml( l_out);

        String l_ses_xml = l_xsession.getString();
        session.setAttribute( "setvars", l_xsession.getString());
        
        //=====================================================================
        // Figure out which skin to use...
        //=====================================================================
        //String l_skins_dir = wds_html_page.getBasePath( session);
        //l_skins_dir += File.separator + "skins";
        //
        //File l_SkinsDir = new File (l_skins_dir);
        //String[] l_shrImageFiles = l_SkinsDir.list( new LZBWebImageFilter());

        if( wds_properties.GetProperties().cache_menu())
        {
            //=====================================================================
            // MENU CREATION  MENU CREATION  MENU CREATION  MENU CREATION  MENU CRE
            // MENU CREATION  MENU CREATION  MENU CREATION  MENU CREATION  MENU CRE
            // MENU CREATION  MENU CREATION  MENU CREATION  MENU CREATION  MENU CRE
            // Create the menu once...
            //=====================================================================
            l_spm = new wds_oracle_sp ( l_sp1
                                      , "wg_api_pkg.get_wg_menu"
                                      , 1);
            l_spm.setOutCursor();
            //l_sp.dump( l_out);
            l_spm.execute();
            
            wds_query l_menu = l_spm.getQuery();

            //=========================================================================
            // Encrypt the presentation_id
            //=========================================================================
            for( int i = 0; i < l_menu.num_rows(); ++i)
            {
                wds_col l_col = l_menu.col( i, 8);
                if( !l_col.getString().equals( "0"))
                    l_col.changeValue( wds_utils.encrypt( "WG_PRESENTATION_ID=" + l_col.getString()));
            }

            //=========================================================================
            // Create an HTML document
            //=========================================================================
            wds_xml_query l_xml_menu = new wds_xml_query (l_menu);
            //l_xml_menu.htmlXmlOut( l_out);
        
            //=========================================================================
            // Create an XML document of the menu
            //=========================================================================
            wds_xml_doc l_xml_menu_doc = l_xml_menu.get_wds_xml_doc();
            wds_sstream l_sstream = new wds_sstream ();
            l_xml_menu_doc.transform( wds_properties.GetProperties().http_base() + "/xlt/xml_menu.xlt", l_sstream.getWriter());
            session.setAttribute( "xmenu", l_sstream.str());

            if( wds_html_page.isDebug( request, session))
            {
                wds_htmlstream l_oss = new wds_htmlstream ();
                l_oss.print( l_sstream.str());
                l_out.println( "<h4>The XML Menu</h4>");
                l_out.println( l_oss.str());
            }

            //=========================================================================
            // END MENU CREATION  END MENU CREATION  END MENU CREATION  END MENU CREATI
            // END MENU CREATION  END MENU CREATION  END MENU CREATION  END MENU CREATI
            // END MENU CREATION  END MENU CREATION  END MENU CREATION  END MENU CREATI
            //=========================================================================
        }
        
        wds_html_page.forwardURL( session, request, response, out, "action_menu_request.jsp?PRES_ID=" + wds_properties.GetProperties().menu_presentation_id());
    }
    else
    {
        l_out.println( "<h4>Authorization Failed</h4>");
        l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>");
    }
    l_out.add_skin();
}
catch( Exception e)
{
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h2>System Not Available</h2>");
        l_out.println( "<div class=\"known-exception-text\">");
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    else
    {
        l_out.println( "<h2>System Not Available</h2>");
        l_out.println( "<div class=\"known-exception-text\">");
        l_out.println( "The System is not Currently Available");
        l_out.println( "</div>");
    }
    l_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "logon_p");
}
finally
{
    if( l_spm != null)
        l_spm.closeStmt();
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_sp1 != null)
    {
        l_sp1.closeStmt();
        l_sp1.closeConnection();
    }
}
%>
