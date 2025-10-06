
var strCatIdRequiredFlag;
var strLabel;
var strFormName;
var strRequiredFlagValue;
var strDisplayFlag;

function loadIframe(requestedURL) {
	parent.document.getElementById("mainframe").src = requestedURL; 
}

function getStateList(lstrValue)
{ 
	xmlHttp=GetXmlHttpObject();
	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	

	strLabel = (lstrValue.name).split("_");
	strFormName = lstrValue.form.name;

	var url="action_custom_ssm_dropship_ajax_request.jsp?country="+lstrValue.value+"&elName="+lstrValue.name;	
	xmlHttp.onreadystatechange	=	populateStateList;	
	xmlHttp.open("GET",url,true);	
	xmlHttp.send(null);

}

function populateStateList() 
{ 
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
	 { 
		 var showdata = xmlHttp.responseText; 
		 var record = showdata.split("~");
		 if(record[1].length==1)
		 {
				  alert("Records not found");
				  return;
		 }
		 else if(record[1].length > 1)
		 {	
			
			var stateList = record[1].split("|");
			var strSelect = "";
			
			
			var strElementId = "SSM_ST_"+strLabel[2];
			
			//document.getElementById(strElementId).disabled=false;
			document.getElementById(strElementId).value="";
			
			/*if(stateList.length > 1)
			 {*/
				strSelect = "<select name=\""+strElementId+"\" onChange=\"setSelectedStateValue(this)\">";
				strSelect += "<option value=\"-null-\"></option>";
				for(var i=0; i<stateList.length; i++)
				{
					var stateList1 = stateList[i].split("_");
					strSelect += "<option value=\""+stateList1[0]+"\">"+stateList1[1]+"</option>";
					
				}
				strSelect	+=	"</select>";
				
				
			 //}			 			 
			 document.getElementById("DIV_STATE_"+strLabel[2]).innerHTML = strSelect; //xmlHttp.responseText;		
		 }
		
		
 } //xmlHttp
}//stateChanged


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

