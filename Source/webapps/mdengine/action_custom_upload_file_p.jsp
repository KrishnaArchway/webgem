<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,org.apache.commons.fileupload.*
,oracle.sql.CLOB
,java.sql.*
,oracle.jdbc.OracleTypes" 
%>

<%
	
	String action			=	"";
	String strUrl			=	"";
	Connection con			=	null;
	CallableStatement cstmt = 	null;
	
	if(request.getParameter("action")!= null)
		action=request.getParameter("action");
	
	
	if(action.equalsIgnoreCase(""))
	{
		wds_xml_properties.initialize( getServletConfig());
		
		mde_skinstream  l_out  		= 	new mde_skinstream (out);
		mde_custom_page l_cust_page = 	null;
		wds_oracle_sp 	sp1			= 	null;
		wds_oracle_sp 	sp2			= 	null;
		wds_oracle_sql 	l_db 		= 	null;
		
		CLOB clob 					= 	null;
		CLOB outclob				= 	null;
		ByteArrayOutputStream ous 	= 	null;
		String errorFileName		=	null;
		String sql 					= 	"";
		
		char[] buffer;
		int count = 0;
	    int length = 0;
	    String data = null;
	    String[] type;
	    StringBuffer sb;
		
		try
		{
		    //=============================================================================
		    // Page Header
		    //=============================================================================
		    wds_xml_vect_page l_page 	= 	new wds_xml_vect_page (session, request, l_out, "Show Data");
		    l_cust_page              	= 	new mde_custom_page (l_page, l_out);
		    
		    Hashtable l_table 			= 	l_page.getUploadedFileData(request, "csv");		 
		    errorFileName 				=	(String)l_table.get("CSV_FILE_NAME");
		    
		    String fileData 			= 	((String)l_table.get("FILE_DATA"));		
		   
		    sp1 	= 	new wds_oracle_sp(l_cust_page.get_base_connection());
		    con 	=  	sp1.getConnection();
		    
		    clob = CLOB.createTemporary ( con, true , CLOB.DURATION_SESSION );
		    if(!clob.isOpen())
		    	clob.open ( CLOB.MODE_READWRITE );			
			
		    Writer tempClobWriter = clob.getCharacterOutputStream ();			
			tempClobWriter.write (fileData);
			tempClobWriter.write ( "\n" );			
			tempClobWriter.flush ();
			tempClobWriter.close ();
			clob.close ();
			
			sql = "begin MCSFT_GHOST_INVENTORY_PKG.MCSFT_GHOST_INV_UPLOAD(?,?,?,?,?); end;";
			
			cstmt = con.prepareCall ( sql );
			cstmt.setString ( 1 , (String)l_table.get("CLIENT") ); 		//Client
			cstmt.setClob(2 , clob );								//Clob
			//cstmt.setObject(2 , clob );								//Clob
			cstmt.registerOutParameter ( 3 , OracleTypes.CLOB );		//get Clob
			cstmt.registerOutParameter ( 4 , OracleTypes.VARCHAR );		//Error Msg	
			cstmt.registerOutParameter ( 5 , OracleTypes.INTEGER );		//Error Code	
			cstmt.execute ();
						
			outclob 			= 	(CLOB)cstmt.getClob(3);
			String 	errorMsg 	= 	cstmt.getString(4);
			int 	errorCode	=	cstmt.getInt(5);
			
			if(errorCode == 0)
			{
				strUrl = "action_custom_upload_file.jsp?msg=Y&errorMsg="+errorMsg;				
			}
			else
			{
				errorMsg = "Error";
				if (outclob != null && outclob.length() > 0) 
				{
					errorFileName = l_page.saveClobToFile(errorFileName,l_page.properties().upload_dir()+"out",outclob);
			    }
				strUrl = "action_custom_upload_file.jsp?msg=N&errorFileName="+errorFileName+"&errorMsg="+errorMsg;
			}
%>
	<jsp:forward page="<%=strUrl %>"/>
		    
 <%
			l_page.bottom();
			l_out.add_skin( l_page.session());
		}
		catch( wds_xml_session_exception e)
		{
		    l_out.println( "<h2>Session Terminated</h2>");
		    wds_html_page.clientSideTimedRedirect( l_out, mde_action_base.m_logon_page, 2);
		    if( wds_properties.GetProperties().show_unknown_exceptions())
		    {
		        l_out.println( "<h2>wds_xml_session_exception</h2>");
		        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
		        l_out.println( "<pre>");
		        l_out.dumpStackTrace( e);
		        l_out.println( "</pre>");
		    }
		    l_out.add_skin();
		}
		catch( Exception e)
		{
			e.printStackTrace();
			l_out.println( "<h2>System Error----------------- </h2>"+e);
		    l_out.println( "<div class=\"known-exception-text\">"
		                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
		                 + "</div>");
		    if( wds_properties.GetProperties().show_unknown_exceptions())
		    {
		        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
		        l_out.println( "<pre>");
		        l_out.dumpStackTrace( e);
		        l_out.println( "</pre>");
		    }
		    l_out.add_skin();
		    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
		}
		finally
		{
		  if (clob != null)
		  {
		    try
		    {
		    	clob.freeTemporary();
		    }
		    catch (SQLException lEx)
		    {
		      // ignore exception
		    }
		  }
		}
	}
	else
	{
		mde_skinstream  l_out  = new mde_skinstream (out);
		wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "");
		String filename		=	request.getParameter("fn");
		String filepath 	= 	l_page.properties().upload_dir()+"out/";
		
		File file = new File(filepath, filename);
		if (file.exists()) 
		{
			ServletOutputStream os = response.getOutputStream();
	        FileInputStream in = new FileInputStream(filepath+filename);

	        //response.setContentType("application/vnd.ms-excel");
	        response.setContentType("text/csv");
	        response.addHeader("content-disposition","attachment; filename=" + filename);

	        int octet;
	        while((octet = in.read()) != -1)
	            os.write(octet);

	        in.close();
	        os.close();
			
		}
		else
		{
			l_out.println("filepath : ======== " +filepath);
		}
	}
	
	
	
	
	
%>
