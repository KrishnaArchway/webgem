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
	String returnResult	=	"";
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");		
		custPage					=		new mde_custom_page (curPage, output);
		
		response.setContentType ( "text/html" );
		response.setHeader ( "Cache-Control" , "no-cache" );
		
		
		if(request.getParameter("mode").equalsIgnoreCase("bus_unit"))
		{
			String		stakholderId	=	request.getParameter("stakholderId");
			String		busId			=	"";
			String		busDesc			=	"";

			sp = new wds_oracle_sp(custPage.get_base_connection(), "frmPushOrderPage.get_businessunit_lov",4,false);		
			sp.setInt(Integer.parseInt(stakholderId));			//1    	Category ID
			int l_iIdxCur5 = sp.setOutCursor();					//2    	REF_CURSOR
			sp.setOutString();									//3		ERROR_CODE
			sp.setOutString();									//4		ERROR_MSG
			sp.execute();		

			String errorCode4	= sp.getOutString(3);
			String errorMsg4	= sp.getOutString(4);
					
			wds_query l_sp_query = sp.getQuery();
			sp.closeStmt();

			for( int j = 0; j < l_sp_query.num_rows(); ++j)
			{			
				busId		=	l_sp_query.col( j, 0).getString()+"|"+busId;
				busDesc		=	l_sp_query.col( j, 1).getString()+"|"+busDesc;
			}	
			returnResult = busId+"~"+busDesc;
		}
		else if(request.getParameter("mode").equalsIgnoreCase("cons_week"))
		{
			String		year		=	request.getParameter("year");
			String		pushId		=	request.getParameter("pushId");
			String		weekId		=	"";
			String		weekDesc	=	"";
			
			sp = new wds_oracle_sp(custPage.get_base_connection(), "frmPushOrderPage.week_number_lov",5,false);		
			sp.setInt(Integer.parseInt(year));				//1    	year
			sp.setInt(Integer.parseInt(pushId));			//2    	Push Id
			int l_iIdxCur5 = sp.setOutCursor();				//3    	REF_CURSOR
			sp.setOutString();								//4		ERROR_CODE
			sp.setOutString();								//5		ERROR_MSG
			sp.execute();		

			String errorCode4	= sp.getOutString(4);
			String errorMsg4	= sp.getOutString(5);
					
			wds_query l_sp_query = sp.getQuery();
			sp.closeStmt();

			for( int j = 0; j < l_sp_query.num_rows(); ++j)
			{			
				/*weekId		=	l_sp_query.col( j, 0).getString()+"|"+weekId;
				weekDesc		=	l_sp_query.col( j, 1).getString()+"|"+weekDesc;
				*/

				weekId			=	weekId+"|"+l_sp_query.col( j, 0).getString();
				weekDesc		=	weekDesc+"|"+l_sp_query.col( j, 1).getString();

			}	
			returnResult = weekId+"~"+weekDesc;
		}

		out.println("~"+returnResult+"~");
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