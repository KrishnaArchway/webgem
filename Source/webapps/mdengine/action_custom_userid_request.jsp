<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,java.io.FileInputStream
,java.io.FileOutputStream
,java.io.*" %> 

<%
	wds_xml_properties.initialize(getServletConfig());

	mde_skinstream output = new mde_skinstream (out);
	wds_oracle_sp sp = null;	
	mde_custom_page custPage = null;
		
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");		
		custPage					=		new mde_custom_page (curPage, output);
		//l_db = new mde_custom_page (curPage, output);
		
		response.setContentType ( "text/html" );
		response.setHeader ( "Cache-Control" , "no-cache" );

		int iCount=0;
		String strReturnValue = "";
		String user_id		=	request.getParameter("USER_ID");
		String sqlQuery		=	"SELECT COUNT(u.user_id) FROM user_id u  WHERE upper(u.user_id) = upper('"+user_id+"')";
		System.out.println("SQL : ==== >> " + sqlQuery);

		String strCount		=	custPage.db().selectValueString(sqlQuery);
		System.out.println("strCount : ==== >> " + strCount);
		iCount	=	Integer.parseInt(strCount);
		if(iCount > 0)
		{
			strReturnValue = "TRUE~";
		}
		else
		{
			strReturnValue = "FALSE~";	
		}
		

		System.out.println("strReturnValue : " + strReturnValue);
		out.println(strReturnValue);	
		
		curPage.bottom();
	    output.add_skin(curPage.session());

	} 
	catch(wds_xml_session_exception e) 
	{
	   	e.printStackTrace();			
	} 
	catch(Exception e) 
	{ 
		e.printStackTrace();	    		
	} 
	finally 
	{
	    if(sp != null) 
		{
	        sp.closeStmt();
		}		
	    if(custPage != null) 
		{
	        custPage.close();
		}		
	}
%>
 