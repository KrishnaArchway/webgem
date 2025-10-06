<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,java.io.FileInputStream
,java.io.FileOutputStream
,java.io.InputStreamReader
,java.io.OutputStreamWriter
,java.net.URL
,java.net.URLConnection
,java.net.URLEncoder
,org.w3c.dom.*
,org.apache.log4j.*" 
%> 

<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out);
	
	wds_oracle_sp sp = null;		
	mde_custom_page custPage = null;
	
	
	try 
	{
	
		wds_html_page.printParameters( session, request, output);
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");		
		custPage	=		new mde_custom_page (curPage, output);		

		String	strURL		=		"";	
		String	strURL1		=	"";	
		
		

		String	strClient	=	request.getParameter("clientId");
		String	strCatId	=	request.getParameter("catId");
		String	strEmail	=	request.getParameter("email");
		String	strBPId		=	request.getParameter("bpid");
		String	user_id		=	curPage.session().getValue("USER_ID");

		String	strCatDesc	=	"";
		String	strKey		=	"c1a7583f8a0b6f9ca0846ab6e37945e6e05904ddf2b55a04268dac5f312bd96c5636c08941e008b3044d230d2996423a";

		wds_query   l_sp1_query1     = custPage.db().select( "select description from category where client = '"+strClient+"' and category_id = '"+strCatId+"' ");		
      	strCatDesc = l_sp1_query1.col( 0, 0).getString();
		
		wds_query   l_sp1_query2     = custPage.db().select( "select d.directory_path from all_directories d where d.directory_name='EXCEL_URL'");
		strURL = l_sp1_query2.col( 0, 0).getString();
		
		//strURL = "http://rsi-333.indussoft.rsystems.com:7778/temp1/receiveParameters.do?"
		strURL = strURL.substring(0,strURL.indexOf("jsp"))+"pdf/receiveParameters.do?"		
															+"client="+strClient
															+"&userId="+user_id
															+"&catalogId="+strCatId
															+"&emailAddress="+strEmail														
															+"&bpid="+strBPId
															+"&catalogDesc="+URLEncoder.encode(strCatDesc)
															+"&key="+strKey
															+"&t="+URLEncoder.encode(String.valueOf(Math.random()));
															

		

		URL url = new URL(strURL);
	    URLConnection con = url.openConnection();
		con.setDoInput(true);
		con.setDoOutput(true);

		con.setUseCaches (false);
		con.setDefaultUseCaches (false);
		
		con.setRequestProperty ( "Content-Type", "text/xml" );
		
		OutputStreamWriter writer = new OutputStreamWriter( con.getOutputStream() );
		writer.flush();
		writer.close();
		
		// reading the response
		InputStreamReader reader = new InputStreamReader( con.getInputStream() );

		StringBuffer buf = new StringBuffer();
		char[] cbuf = new char[ 2048 ];
		int num;
		String returnResult="";

		while ( -1 != (num=reader.read( cbuf )))
		{
			buf.append( cbuf, 0, num );
		}

		String result = buf.toString();		
		
		if(result.length() == 0 || result.equals("S1000-SUCCESS"))
		{
			returnResult = "Submitted";
		}
		else
		{
			returnResult = "Error";		
		}
		
		
		out.println(returnResult+"~"+"NO");

	} 	
	catch(Exception e) 
	{ 
		e.printStackTrace();	    		
	} 
	finally 
	{
	   if(custPage != null) 
		{
	       custPage.close();
		}		
	}
%>
