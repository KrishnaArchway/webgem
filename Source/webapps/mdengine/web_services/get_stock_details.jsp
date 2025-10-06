<%@ page contentType="text/xml;charset=ISO-8859-1" %>
<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<%
wds_oracle_sp  l_bc = null;
wds_oracle_sql l_db = null;
try
{
    
    if(    (request.getParameter( "STOCK_NUMBER") != null)
        && (request.getParameter( "USER_ID") != null))
    {    
        //=====================================================================
        // Get the base connection
        //=====================================================================
        l_bc = new wds_oracle_sp ("wg_api_pkg.set_context", 1);
        l_bc.setString( request.getParameter( "USER_ID").toUpperCase());
        l_bc.execute();
        
        //=====================================================================
        // Now, get an SQL select object
        //=====================================================================
        l_db = new wds_oracle_sql( l_bc);
        
        wds_query l_query = l_db.select( "select description "
                                       + "from nomenclature "
                                       + "where stock_number = '" + request.getParameter( "STOCK_NUMBER") + "' "
                                       //+ "and client = '1' "
                                       );
        
        if( l_query.num_rows() == 0)
            out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><service_error>STOCK_NUMBER is invalid</service_error>");
        else
            out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><stock_number_description>" + l_query.col( 0, 0).getString() + "</stock_number_description>");
    }
    else
        out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><xml_error>STOCK_NUMBER and / or USER_ID was not passed in URL to get_stock_details</xml_error>");

//    wds_xml_doc      l_doc  = new wds_xml_doc();
//    wds_xml_element  l_elem = new wds_xml_element( l_doc.createElement( "root"));
//    l_elem.appendChild( l_doc.createTextNode( "This is a message from test.jsp"));
//    l_doc.appendChild( l_elem);
//    out.print( l_doc.getString());
}
catch( Exception e)
{
    out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><xml_error>" + e.getMessage() + "</xml_error>");
}
finally
{
    if( l_db != null)
        l_db.close();
    if( l_bc != null)
        l_bc.closeConnection();
}


//wds_oracle_sql l_db = null;
//try
//{
//    
//    //if( request.getParameter( "STOCK_NUMBER") != null)
//    //{    
//    //    l_db = new wds_oracle_sql();
//    //    
//    //    wds_query l_query = l_db.select( "select description "
//    //                                   + "from nomenclature "
//    //                                   + "where stock_number = '" + request.getParameter( "STOCK_NUMBER") + "' "
//    //                                   + "and client = '1' "
//    //                                   );
//    //
//    //    if( l_query.num_rows() == 0)
//    //        out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><service_error>STOCK_NUMBER is invalid</service_error>");
//    //    else
//    //        out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><stock_number_description>" + l_query.col( 0, 0).getString() + "</stock_number_description>");
//    //}
//    //else
//        out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><xml_error>STOCK_NUMBER not passed in URL</xml_error>");
//}
//catch( Exception e)
//{
//    out.println( "<?xml version=\"1.0\" encoding=\"UTF-8\" ?><xml_error>" + e.getMessage() + "</xml_error>");
//}
//finally
//{
//    if( l_db == null)
//        l_db.close();
//}
%>
