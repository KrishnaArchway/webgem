function GetXmlHttpObject() 
{
	var xmlHttp=null;
	
	if (window.ActiveXObject) 
	{ 
		xmlHttp = new ActiveXObject("Microsoft.XMLHTTP"); 
	} 
	else if (window.XMLHttpRequest) 
	{ 
		xmlHttp = new XMLHttpRequest(); 
	} 
	return xmlHttp;
}

function getBusinesUnit(stackeHolderValue)
{
	/*alert(stackeHolderValue);*/
	xmlHttp=GetXmlHttpObject();

	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	
	
	var url="action_custom_push_order_page_ajax.jsp?mode=bus_unit&stakholderId="+stackeHolderValue;
	
	
	xmlHttp.open("GET",url,true);	 
	xmlHttp.onreadystatechange	=	function() {getBusinesUnitProcess();};		
	xmlHttp.send(null);
}

function getBusinesUnitProcess()
{
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
	 { 
		if(xmlHttp.status == 200) 
        { 
			var showdata = xmlHttp.responseText; 
			var record = showdata.split("~"); 

			if(record.length==1)
			{
				  alert("Records not found");
				  return;
			}
			else if(record.length > 1)
			{	

				var id = record[1].split("|");
				var desc = record[2].split("|");
				var strSelect = "";
				/*alert("|"+id+"|");
				alert("|"+desc+"|");
				*/
				if(id.length > 1)
				 {
					strSelect = "<select class=\"required-input\" id=\"owner_businessunit1\" name=\"owner_businessunit1\" onChange=\"setSelectedBusinessUnit(this.value)\">";
					strSelect += "<option value=\"-null-\"></option>";
					for ( var i=0; i<id.length-1; i++ )
					{
						strSelect += "<option value=\""+id[i]+"\">"+desc[i]+"</option>";
						
					}
					strSelect	+=	"</select>";
				 }

				 document.getElementById("OWNER_BUSINESSUNIT_HIDDEN").innerHTML = strSelect; //xmlHttp.responseText;		
			}	

		}
	} //xmlHttp
}

function setSelectedBusinessUnit(strValue)
{
	document.pstf1.OWNER_BUSINESSUNIT.value=strValue;
}

function setWeekNumber(strValue)
{	
	document.pstf1.WEEK_NUMBER.value=strValue;
}

function getWeek(strYearValue,strPushId)
{
	xmlHttpWeek = GetXmlHttpObject();
	

	if (xmlHttpWeek==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	




	if(strYearValue=="-null-")
	{
		var strSelect = "<select id=\"WEEK_NUMBER_1\" name=\"WEEK_NUMBER_1\" onChange=\"setWeekNumber(this.value)\">";
			strSelect += "<option value=\"-null-\"></option>";
			strSelect	+=	"</select>";
			document.getElementById("WEEK_NUMBER_HIDDEN").innerHTML = strSelect; //xmlHttp.responseText;	
	}
	else
	{
		var url="action_custom_push_order_page_ajax.jsp?mode=cons_week&year="+strYearValue+"&pushId="+strPushId;
		
		
		xmlHttpWeek.open("GET",url,true);	 
		xmlHttpWeek.onreadystatechange	=	function() {getWeekProcess();};		
		xmlHttpWeek.send(null);
	}
	
}

function getWeekProcess()
{
	if (xmlHttpWeek.readyState==4 || xmlHttpWeek.readyState=="complete")
	 { 
		if(xmlHttpWeek.status == 200) 
        { 
			var showdata = xmlHttpWeek.responseText; 
			var record = showdata.split("~"); 

			if(record.length==1)
			{
				  alert("Records not found");
				  return;
			}
			else if(record.length > 1)
			{	

				var id = record[1].split("|");
				var desc = record[2].split("|");
				var strSelect = "";
				/*alert("|"+id+"|");
				alert("|"+desc+"|");
				*/
				if(id.length > 1)
				 {
					strSelect = "<select id=\"WEEK_NUMBER_1\" name=\"WEEK_NUMBER_1\" onChange=\"setWeekNumber(this.value)\">";
					strSelect += "<option value=\"-null-\"></option>";
					/*for ( var i=0; i<id.length-1; i++ )
					{
						strSelect += "<option value=\""+id[i]+"\">"+desc[i]+"</option>";
						
					}
					strSelect	+=	"</select>";*/
					
					for ( var i=0; i<id.length; i++ )					
					{
						if(i!=0)
							strSelect += "<option value=\""+id[i]+"\">"+desc[i]+"</option>";
						
					}
					strSelect	+=	"</select>";	

				 }

				 document.getElementById("WEEK_NUMBER_HIDDEN").innerHTML = strSelect; //xmlHttp.responseText;		
			}	

		}
	} //xmlHttp
}
