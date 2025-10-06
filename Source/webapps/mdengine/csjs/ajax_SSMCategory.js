
var strCatIdRequiredFlag;
var strLabel;
var strFormName;
var strRequiredFlagValue;
var strDisplayFlag;

function loadIframe(requestedURL) {
	parent.document.getElementById("mainframe").src = requestedURL; 
}

function getCategoryValues(lstrValue)
{ 
	xmlHttp=GetXmlHttpObject();
	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	

	strLabel = (lstrValue.name).split("_");
	strFormName = lstrValue.form.name;

	var url="action_custom_ssm_cat_request.jsp?catId="+lstrValue.value+"&elName="+lstrValue.name;
	
	xmlHttp.onreadystatechange	=	populateCategoryValues;	
	xmlHttp.open("GET",url,true);	
	xmlHttp.send(null);

}

function populateCategoryValues() 
{ 
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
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
			
			var id = record[0].split("|");
			var desc = record[1].split("|");
			var strSelect = "";
			
			var strElementId = "CAT_VAL_"+strLabel[2]+"_"+strLabel[3];
			
			document.getElementById(strElementId).disabled=false;
			document.getElementById(strElementId).value="";
			
			if(id.length > 1)
			 {
				strSelect = "<select name=\""+strElementId+"\" onChange=\"setSelectedValue(this)\">";
				strSelect += "<option value=\"-null-\"></option>";
				for ( var i=0; i<id.length-1; i++ )
				{
					strSelect += "<option value=\""+id[i]+"\">"+desc[i]+"</option>";
					
				}
				strSelect	+=	"</select>";
				
				
			 }
			 else
			 {
				strSelect = "<input type=\"text\" name=\""+strElementId+"\" value=\"\" onblur=\"setChangedTextValue(this)\">";
			 }

			 document.getElementById("DIV_CAT_VAL_"+strLabel[2]+"_"+strLabel[3]).innerHTML = strSelect; //xmlHttp.responseText;		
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

