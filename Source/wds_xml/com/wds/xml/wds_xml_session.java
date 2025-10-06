package com.wds.xml;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.DocumentBuilder;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;
import java.sql.SQLException;
import org.xml.sax.SAXException;
import java.util.*;

import org.w3c.dom.*;

/**
 * The wds_xml_session class is used to keep persistant application data
 * throughout a session.  It packs all of the infomation into one HttpSession
 * data variable whose key is "setvars"
 *
 * The xml document structure is wds_xmnl
 * <pre>
 * &lt;wds_xml_session&gt;
 *     &lt;items count="4"&gt;
 *         &lt;item name="USER_ID" value="GEM_ADM"/&gt;
 *         ...
 *     &lt;/items&gt;
 *     &lt;breadcrumbs count="2"&gt;
 *         &lt;breadcrumb aid="MRQ" title="Main Menu" url="action_menu_request.jsp?x=x&AID=484&I=6c4695e8adfaea63e5bda49c348242658ce3d70247d6f9c4bf77573af280d4a701e77bc221d92680e692ef92e0dae3c9dd2e7f55efafbda1"/&gt;
 *         ...
 *     &lt;/breadcrumbs&gt;
 *     &lt;queries&gt;
 *         &lt;query name="AOL_NOMEN_SKU_DELTA"&gt;
 *             &lt;wds_xml_query total_size="0"&gt;...&lt;/wds_xml_query&gt;
 *         &lt;/query&gt;
 *     &lt;/queries&gt;
 * &lt;/wds_xml_session&gt;
 * <pre>
 */
 public class wds_xml_session extends wds_logging
{
    /**
     * This is a subclass that manages a three tuple: ( action_id, a_title, a_url )
     * that is a breadcrump object.  It is just a read only object with accessors
     * named the same as the data items.
     */
    public class bread_crumb
    {
        public bread_crumb( String a_action_id
                          , String a_title
                          , String a_url)
        {
            m_action_id = a_action_id;
            m_title     = a_title;
            m_url       = a_url;
        }

        public void set_url( String a_url)
        { m_url = a_url; }

        public String url()
        { return m_url; }

        public String title()
        { return m_title; }

        public String action_id()
        { return m_action_id; }

        public String dump()
        {
            return "wds_xml_session::bread_crumb::dump: action_id: "
                 + m_action_id
                 + " url: "
                 + m_url
                 + " title: "
                 + m_title;
        }
        private String m_url;
        private String m_action_id;
        private String m_title;
    }
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    /**
     * Constructor.  No session data will be loaded.
     */
    public wds_xml_session ()
    {
        super( "com.wds.xml.wds_xml_session");
    }

    /**
     * Constructor.  The string argument is an XML document that is the session
     */
    public wds_xml_session (String a_str)
    throws ParserConfigurationException
    , SAXException
    , IOException
    , wds_xml_session_exception
    , wds_xml_exception
    , wds_stream_exception
    , SQLException
    {
        super( "com.wds.xml.wds_xml_session");
        m_log.debug( "wds_xml_session (String)");
        if( a_str == null)
            throw new wds_xml_session_exception ("Session Variable is not Defined");
        m_log.debug( a_str);
        ByteArrayInputStream l_bais   = new ByteArrayInputStream (a_str.getBytes());
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        Document               l_doc  = l_docb.parse( l_bais);

        Element l_wds_xml_session = (Element)l_doc.getDocumentElement();
        m_log.debug( "element name: " + l_wds_xml_session.getNodeName());

        NodeList l_category_nodes = l_wds_xml_session.getChildNodes();

        //=====================================================================
        // We are expecting document with three nodes:
        //
        // 1) items
        // 2) breadcrumbs
        // 3) queries
        //
        //=====================================================================
        if( l_category_nodes.getLength() != 3)
        {
            String l_err = "Illegal formed XML packet..";
            m_log.debug( "** EXCEPTION: wds_xml_session::wds_xml_session: " + l_err);
            throw new wds_xml_session_exception ("Illegal formed XML packet: Expecting items, breadcurmbs and queries");
        }
        
        //=====================================================================
        // Get the Items node
        //=====================================================================
        Element l_items_node = (Element)l_category_nodes.item( 0); // and only child...
        m_log.debug( "element name: " + l_items_node.getNodeName());
        NodeList l_items = l_items_node.getChildNodes();
        m_log.debug( "wds_xml_session (String): len: " + l_items.getLength());
        for( int i = 0; i < l_items.getLength(); ++i)
        {
            Element l_item = (Element)l_items.item( i);
            m_log.debug( "element name: " + l_item.getNodeName());
            String l_name = l_item.getAttribute( "name");
            String l_value = l_item.getAttribute( "value");
            m_log.debug( "name: " + l_name + " value: " + l_value);
            m_tbl.put( l_name, l_value);
        }

        //=====================================================================
        // Get the Bread Crumbs...
        //=====================================================================
        Element l_bcrumbs_node = (Element)l_category_nodes.item( 1); // and only child...
        m_log.debug( "element name (2): " + l_items_node.getNodeName());
        NodeList l_bcrumbs = l_bcrumbs_node.getChildNodes();
        m_log.debug( "wds_xml_session (String): len2: " + l_bcrumbs.getLength());
        for( int j = 0; j < l_bcrumbs.getLength(); ++j)
        {
            Element l_bcrumb = (Element)l_bcrumbs.item( j);
            m_log.debug( "element name: " + l_bcrumb.getNodeName());
            String l_action_id = l_bcrumb.getAttribute( "aid");
            String l_title     = l_bcrumb.getAttribute( "title");
            String l_url       = l_bcrumb.getAttribute( "url");
            m_log.debug( "aid: " + l_action_id + " title: " + l_title + " url: " + l_url);
            m_bc.addLast( (Object)new bread_crumb( l_action_id, l_title, l_url));
        }

        //=====================================================================
        // Load the cached queries into the XML objects.
        //=====================================================================
        Element l_queries_node = (Element)l_category_nodes.item( 2); // and only child...
        m_log.debug( "element name (3): " + l_queries_node.getNodeName());
        NodeList l_queries_list = l_queries_node.getChildNodes();
        m_log.debug( "cp1");
        if( l_queries_list != null)
        {
            m_log.debug( "cp2");
            m_log.debug( "wds_xml_session (String): len3: " + l_queries_list.getLength());
            for( int k = 0; k < l_queries_list.getLength(); ++k)
            {
                m_log.debug( "wds_xml_session (String): queries[ " + k + "]");
                Element l_query = (Element)l_queries_list.item( k);
                m_log.debug( "element name (4): " + l_query.getNodeName());
    
                // Get the actual wds_xml_query node...
                NodeList l_wds_xml_query_list = l_query.getChildNodes();
                Element l_wds_mxl_query_element = (Element)l_wds_xml_query_list.item( 0); // Upcast to Element.
                m_log.debug( "element name (5): " + l_wds_mxl_query_element.getNodeName());
                
                String l_query_name = l_query.getAttribute( "name");
                m_log.debug( "query name: " + l_query_name);
                
                // Create a wds_xml_query object.  That is what the hashtable requires.
                wds_xml_query l_wds_xml_query = new wds_xml_query (l_wds_mxl_query_element);
                
                m_log.debug( "wds_xml_session (String): loading cached query");
                m_cached_query.put( (Object)l_query_name, (Object)l_wds_xml_query);
            }        
        }        
        else
            m_log.debug( "cp3");

        m_log.debug( "wds_xml_session (String): end");
    }
    
    //public String[] get_skin_dirs()
    //{
    //    String l_skins_dir = wds_html_page.getBasePath( session);
    //    l_skins_dir += File.separator + "skins";
    //    
    //    File l_SkinsDir = new File (l_skins_dir);
    //    String[] l_shrImageFiles = l_SkinsDir.list( new LZBWebImageFilter());
    //}

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        try
        {
            xmlTXHtml( a_out);
        }
        catch( Exception e)
        {
            throw new wds_stream_exception (e.getMessage());
        }
        //Enumeration l_enum = m_tbl.keys();
        //a_out.println( "wds_xml_session::dump: size: " + m_tbl.size());
        //while( l_enum.hasMoreElements())
        //{
        //    String l_name = (String)l_enum.nextElement();
        //    a_out.println( "name: " + l_name + " value:" + m_tbl.get( l_name));
        //}
    }

    public String getValue( String a_name)
    throws wds_stream_exception
    {
        m_log.debug( "wds_xml_session::getValue: " + a_name.toUpperCase());
        String l_value = (String)m_tbl.get( a_name.toUpperCase());
        if( l_value == null)
        {
            m_log.debug( "wds_xmnl_session::getValue: *** VALUE NOT FOUND:");
            wds_stream l_oss = new wds_sstream ();
            dump( l_oss);
            m_log.debug( l_oss.str());
        }
        return l_value == null ? "" : l_value;
    }

    //public int breadcrumbExists( String a_action_id)
    //{
    //    m_log.debug( "wds_xml_session::breadcrumbExists( '" + a_action_id + "')");
    //    if( m_bc.size() > 0)
    //    {
    //        ListIterator listItr = m_bc.listIterator();
    //        int l_iCount = 0;
    //        while(listItr.hasNext())
    //        {
    //            bread_crumb l_bc = (bread_crumb)listItr.next();
    //            m_log.debug( "wds_xml_session::addBreadcrumb: iter: " + l_bc.dump());
    //            if( a_action_id.equals( l_bc.action_id()))
    //            {
    //                l_bc.set_url( a_url);
    //                l_bNeedToPush = false;
    //            }
    //            ++l_iCount;
    //        }
    //        m_log.debug( "wds_xml_session::addBreadcrumb: l_bNeedToPush: " + l_bNeedToPush + " count: " + l_iCount + " and " + m_bc.size());
    //        if( l_bNeedToPush == false)
    //        {
    //            popAdjustList( l_iCount);
    //            return l_iCount;
    //        }
    //    }
    //
    //    return 0;
    //}

    public void addBreadcrumb( String a_action_id, String a_title, String a_url)
    {
        m_log.debug( "wds_xml_session::addBreadcrumb( '" + a_action_id + "', '" + a_title + "', '" + a_url + "')");
        boolean l_bNeedToPush = true;
        if( m_bc.size() > 0)
        {
            ListIterator listItr = m_bc.listIterator();
            int l_iCount = 0;
            while(listItr.hasNext())
            {
                bread_crumb l_bc = (bread_crumb)listItr.next();
                m_log.debug( "wds_xml_session::addBreadcrumb: iter: " + l_bc.dump());
                if( a_action_id.equals( l_bc.action_id()))
                {
                    l_bc.set_url( a_url);
                    l_bNeedToPush = false;
                }
                ++l_iCount;
            }
            m_log.debug( "wds_xml_session::addBreadcrumb: l_bNeedToPush: " + l_bNeedToPush + " count: " + l_iCount + " and " + m_bc.size());
            if( l_bNeedToPush == false)
                popAdjustList( l_iCount);
        }

        if( l_bNeedToPush == true)
        {
            m_log.debug( "wds_xml_session::addBreadcrumb: " + m_bc.size()
                 + " aid: "
                 + a_action_id
                 + " title: "
                 + a_title
                 + " url: "
                 + a_url);
            m_bc.addLast( (Object)new bread_crumb( a_action_id, a_title, a_url));
        }
    }

    //public void addBreadcrumb( String a_title, String a_url)
    //{
    //    m_log.debug( "wds_xml_session::addBreadcrumb: " + m_bc.size()
    //         + " title: "
    //         + a_title
    //         + " url: "
    //         + a_url);
    //    m_bc.addLast( (Object)new wds_ro_pair( a_title, a_url));
    //}

    public void clear_bc()
    {
        m_log.debug( "wds_xml_session::clear_bc");
        m_bc.clear();
    }

    public void generate_bc_html( wds_stream a_oss)
    throws wds_stream_exception
    {
        m_log.debug( "wds_xml_session::generate_bc_html: " + m_bc.size());
        if( m_bc.size() > 0)
        {
            ListIterator listItr = m_bc.listIterator();
            a_oss.println( "<table class=\"breadcrumb-table\" cellpadding=\"0\">");
            a_oss.println( "<tr>");
            int l_iCount = 1;
            while(listItr.hasNext())
            {
                bread_crumb l_bc = (bread_crumb)listItr.next();
                a_oss.println( "<td>");
                a_oss.println( "<div class=\"breadcrumb-url-cell\">");
                a_oss.println( "<a href=\"" + l_bc.url()
                                  + "&BCSI=" + l_iCount
                                   + "&txas=" + (new wds_dateobj()).milliseconds()
                                   + "\""
                                   + ( l_bc.title().length() > m_max_bc_size
                                     ? " title=\"" + wds_utils.esqt( l_bc.title()) + "\" "
                                    : "")
                             + ">"
                             + ( l_bc.title().length() > m_max_bc_size
                               ? l_bc.title().substring( 0, m_max_bc_size) + "..."
                               : l_bc.title())
                             + "</a>"
                             );
                a_oss.println( "</div>");
                a_oss.println( "</td>");
                ++l_iCount;
            }
            a_oss.println( "</tr>");
            a_oss.println( "</table>");
        }
    }


    public void popAdjustList()
    { popAdjustListBy( 1); }
    
    public void popAdjustListBy( int a_iNumToPop)
    {
        m_log.debug( "wds_xml_session::popAdjustList");
        if( m_bc.size() > a_iNumToPop)
            for( int i = 0; i < a_iNumToPop; ++i)
                m_bc.removeLast();
    }

    public void popAdjustList( int a_num_allowed)
    {
        m_log.debug( "wds_xml_session::popAdjustList: " + a_num_allowed);
        while( m_bc.size() > a_num_allowed)
        {
            m_log.debug( "wds_xml_session::popAdjustList: removing: " + m_bc.size());
            m_bc.removeLast();
        }
    }

    public void add( String a_name, String a_value)
    {
        m_log.debug( "wds_xml_session::add: " + a_name.toUpperCase() + ", " + a_value);
        m_tbl.put( a_name.toUpperCase(), a_value);
    }

    public void addOrReplace( String a_name, String a_value)
    {
        String l_name = a_name.toUpperCase();
        m_log.debug( "wds_xml_session::add: " + l_name + ", " + a_value);
        if( m_tbl.containsKey( l_name))
            m_tbl.remove( l_name);
        m_tbl.put( l_name, a_value);
    }

    public void remove( String a_name)
    {
        if( m_tbl.containsKey( a_name))
            m_tbl.remove( a_name);
    }
    
    public boolean exists( String a_name)
    {
        return m_tbl.containsKey( a_name);
    }

    /*
     * This will return an XML wds_xml_doc object that represents the
     * hastable.
     */
    public wds_xml_doc getDocument ()
    throws ParserConfigurationException
    , IOException
    , wds_xml_exception
    {
        m_log.debug( "wds_xml_session::getDocument()");
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        Document               l_doc  = l_docb.newDocument();

        wds_xml_doc l_wds_xml_doc = new wds_xml_doc( l_doc);

        //=====================================================================
        // Create the Root node
        //=====================================================================
        Element l_eleRoot    = l_doc.createElement( "wds_xml_session");

        //=====================================================================
        // Create the items
        //=====================================================================
        Element l_eleItems = l_doc.createElement( "items");
        l_eleItems.setAttribute( "count", "" + m_tbl.size());

        Enumeration l_enum = m_tbl.keys();
        while( l_enum.hasMoreElements())
        {
            m_log.debug( "wds_xml_session::getDocument(): iter");
            String l_name = (String)l_enum.nextElement();
            String l_value = (String)m_tbl.get( l_name);
            m_log.debug( "wds_xml_session::getDocument(): name: " + l_name + " value: " + l_value);
            Element l_eleItem  = l_doc.createElement( "item");
            l_eleItem.setAttribute( "name",  l_name);
            l_eleItem.setAttribute( "value", l_value);
            l_eleItems.appendChild( l_eleItem);
        }

        //=====================================================================
        // Create the bread crumbs
        //=====================================================================
        Element l_eleBCrumbs = l_doc.createElement( "breadcrumbs");
        l_eleBCrumbs.setAttribute( "count", "" + m_bc.size());

        ListIterator listItr = m_bc.listIterator();
        while(listItr.hasNext())
        {
            bread_crumb l_bc = (bread_crumb)listItr.next();
            Element l_eleBCrumb = l_doc.createElement( "breadcrumb");
            l_eleBCrumb.setAttribute( "aid",   l_bc.action_id());
            l_eleBCrumb.setAttribute( "title", l_bc.title());
            l_eleBCrumb.setAttribute( "url",   l_bc.url());
            l_eleBCrumbs.appendChild( l_eleBCrumb);
        }

        //=====================================================================
        // Attach the two major nodes...
        //=====================================================================
        l_eleRoot.appendChild( l_eleItems);
        l_eleRoot.appendChild( l_eleBCrumbs);

        //=====================================================================
        // Attach root to document
        //=====================================================================
        l_doc.appendChild( l_eleRoot);
        
        //=====================================================================
        // CACHED QUERIES...
        //=====================================================================
        Element l_queries_element = l_wds_xml_doc.createElement( "queries");
        Element l_root = l_wds_xml_doc.getDocumentElement();

        l_enum = m_cached_query.keys();
        while( l_enum.hasMoreElements())
        {
            String l_query_name = (String)l_enum.nextElement();
            m_log.debug( "wds_xml_session::getDocument: preparing cached query " + l_query_name);
            wds_xml_query l_cached_query = (wds_xml_query)m_cached_query.get( l_query_name);
            m_log.debug( "wds_xml_session::getDocument: CP101");
            wds_xml_doc   l_cached_doc   = l_cached_query.get_wds_xml_doc();
            m_log.debug( "wds_xml_session::getDocument: CP102:" + l_cached_doc);
            Element l_new_root = l_cached_doc.getDocumentElement();
            m_log.debug( "wds_xml_session::getDocument: CP102a: " + (l_new_root == null ? "true" : "false"));
            
            Node l_session_query = l_wds_xml_doc.importNode( (Node)l_cached_doc.getDocumentElement(), true);
            m_log.debug( "wds_xml_session::getDocument: CP103");
            Element l_query_element = l_wds_xml_doc.createElement( "query");
            m_log.debug( "wds_xml_session::getDocument: CP104");
            l_query_element.setAttribute( "name", l_query_name);
            m_log.debug( "wds_xml_session::getDocument: CP105");
            l_query_element.appendChild( l_session_query);
            m_log.debug( "wds_xml_session::getDocument: CP106");
            
            l_queries_element.appendChild( l_query_element);
            m_log.debug( "wds_xml_session::getDocument: CP107");
        }
        l_root.appendChild( l_queries_element);
            
        return l_wds_xml_doc;
    }

    /*
     * This will return the document in a string.  The XML in this string
     * will not contain any whitespace that is not actual text node information.
     * There will be no formatting whitespace in it.
     */
    public String getString ()
    throws ParserConfigurationException
    , IOException
    , wds_xml_exception
    {
        wds_xml_doc l_wds_xml_doc = getDocument();
        String l_docStr = l_wds_xml_doc.getString();
        m_log.debug( "wds_xml_session::getString(): str: " + l_docStr);
        return l_docStr;
    }

    public void xmlTXHtml( wds_stream a_out)
    throws wds_properties_exception
    , ParserConfigurationException
    , wds_stream_exception
    , IOException
    , TransformerConfigurationException
    , TransformerException
    , wds_xml_exception
    {
        m_log.debug( "wds_xml_session::xmlTXHtml: enter");
        wds_xml_doc l_wds_xml_doc = getDocument();
        m_log.debug( "wds_xml_session::xmlTXHtml: enter");
        wds_sstream l_sstream = new wds_sstream ();
        l_wds_xml_doc.transform( wds_properties.GetProperties().http_base() + "/xlt/wds_xml_session.xlt", l_sstream.getWriter());
        a_out.print( l_sstream.str());

        wds_htmlstream l_hstr = new wds_htmlstream();
        l_hstr.print( getString());
        a_out.print( "<p>" + l_hstr.str() + "</p>");
    }

    public void htmlXmlOut( wds_stream a_wos)
    throws ParserConfigurationException
    , wds_stream_exception
    , IOException
    , wds_xml_exception
    {
        wds_htmlstream l_hstr = new wds_htmlstream();
        l_hstr.print( getString());
        a_wos.print( "<p>" + l_hstr.str() + "</p>");
    }

    public String set_session_variables( String a_str)
    throws wds_stream_exception
    {
        Vector l_fragments = wds_utils.split( a_str, "#");
        if( l_fragments.size() > 1)
        {
            for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
                l_fragments.set( a_frag_idx, getValue( (String)l_fragments.get( a_frag_idx)));
            return wds_utils.join( l_fragments);
        }
        return a_str;
    }

    public boolean cachedQueryExists( String a_name)
    { 
        boolean l_bCachedQueryExists = m_cached_query.containsKey( a_name);
        m_log.debug( "wds_xml_sesison::cachedQueryExists( \"" + a_name + "\")");
        
        //Enumeration l_enum = m_cached_query.keys();
        //while( l_enum.hasMoreElements())
        //{
        //    String l_query_name = (String)l_enum.nextElement();
        //    m_log.debug( " + " + l_query_name);
        //}
            
        return l_bCachedQueryExists;
    }
        
    public wds_xml_query removeCachedQuery( String a_name)
    throws wds_xml_exception
    {
        wds_xml_query l_wds_xml_query = getCachedQuery( a_name);
        m_cached_query.remove( a_name);
        return l_wds_xml_query;
    }
    
    public void removeIfCachedQueryExists( String a_name)
    throws wds_xml_exception
    {
        if( cachedQueryExists( a_name))
            removeCachedQuery( a_name);
    }
    
    public wds_xml_query getCachedQuery( String a_name)
    throws wds_xml_exception
    {
        if( !m_cached_query.containsKey( a_name))
        {
            Enumeration l_enum = m_cached_query.keys();
            m_log.debug( "wds_xml_session::getCachedQuery: size: " + m_cached_query.size());
            while( l_enum.hasMoreElements())
            {
                String l_name = (String)l_enum.nextElement();
                m_log.debug( "query name: " + l_name);
            }
            
            throw new wds_xml_exception ("getCachedQuery: Query with name " + a_name + " does not exist");
        }
        wds_xml_query l_wds_xml_query = (wds_xml_query)m_cached_query.get( a_name);

        return l_wds_xml_query;
    }
    
    public void cacheQuery( String a_name, wds_query a_wds_query)
    throws wds_xml_exception
    , ParserConfigurationException
    {
        cacheQuery( a_name, new wds_xml_query( a_wds_query));
    }
    
    public void cacheQuery( String a_name, wds_xml_query a_wds_xml_query)
    throws wds_xml_exception
    , ParserConfigurationException
    {
        if( m_cached_query.containsKey( a_name))
            throw new wds_xml_exception ("You cannot cache a Query that exists.");
                    
        // This will take a "snapshot" of the query.  Any change
        // made to the argument after this will not be present.
        m_cached_query.put( (Object)a_name, (Object)a_wds_xml_query);
    }
    
    public String get_previous_bc_url( int a_iPopNumber)
    {
        if( m_bc.size() > 1 + a_iPopNumber)
        {
            popAdjustListBy( a_iPopNumber);
            bread_crumb l_bc = (bread_crumb)m_bc.getLast();
            return l_bc.url() + "&BCSI=" + m_bc.size()
                              + "&txas=" + (new wds_dateobj()).milliseconds();
        }
        
        return "";
    }
    
    public String get_last_bc_url()
    { return get_previous_bc_url( 0); }
    
    public String get_next_to_last_bc_url()
    { return get_previous_bc_url( 1); }
    
    //==========================================================================
    // memthods
    //==========================================================================

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private Hashtable     m_tbl = new Hashtable ();
    private LinkedList    m_bc  = new LinkedList ();
    
    // This will hold cached wds_queries
    private Hashtable     m_cached_query = new Hashtable();
    
    private final int     m_max_bc_size = 15;
}
