var strLabel = '';
function loadIframe(requestedURL) {
	parent.document.getElementById("mainframe").src = requestedURL; 
}


function checkRequiredValues()
{
	var count = 0;
	var intRowCount = document.pstf2.NUMBEROFROWS.value;		
	for (var i = 0; i < intRowCount; i++)
	{
		var allType 	=  	eval('document.f1.BP_CAT_'+i).value;
		var allBpCat 	= 	eval('document.f1.H_BP_CAT_VALUE_'+i).value;
		var tranQty 	= 	eval('document.f1.TRANSFERALLOCATEDQTY_'+i).value;
		
		if(allType != '-null-' && allBpCat != '-null-' && tranQty == '')
		{
			alert('Transfer Quantity not entered ');
			eval('document.f1.TRANSFERALLOCATEDQTY_'+i).focus();
			return false;
		}
		else if(allType != '-null-' && allBpCat == '-null-')
		{
			alert('Business Partner/Business Partner Category not selected');
			eval('document.f1.H_BP_CAT_VALUE_'+i).focus();
			return false;
		}
		else if(allType == '-null-')
		{
			count++;
		}		
	}		
	if(count == intRowCount)
	{
		alert('Please select at least one Allocation Type, Business Partner/Business Partner Category and enter Transfer Quantity to Transfer.');
		return false;
	}
	else
	{
		 var qty 		= 	document.pstf2.QTYNETALLOCATED.value;
		 var netQty 	= 	doTotal();
		 if(netQty > qty)
		 {
			alert('Total Transfer quantity cannot be greater then From Allocation quantity.'); 
			return false;
		 }
	}
	return true;  	
}



function doTotal()
{
	var totalVal = '0'; 
	var inputArr = document.getElementsByTagName("input");
	for (var i = 0; i < inputArr.length; i++)
	{
		if(inputArr[i].name.indexOf("TRANSFERALLOCATEDQTY_") != -1)
		{						
			if(inputArr[i].value !=null && inputArr[i].value != '')
			{
				totalVal = parseInt(totalVal) + parseInt(inputArr[i].value);
			}
		}
	}	
	
	return 	totalVal;
}

function setTotalTransfer(lstrValue)
{
	document.getElementById('idTotal').innerHTML = doTotal();
}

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


function getBPorCategory(lstrValue,intPos)
{ 
	xmlHttp=GetXmlHttpObject();
	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	

	strLabel = intPos;
	strFormName = lstrValue.form.name;
	
	document.getElementById('ALLOCATEDQTY_'+strLabel).innerHTML='';			
	document.getElementById('SHIPPEDQTY_'+strLabel).innerHTML='';
	document.getElementById('UNSHIPPEDQTY_'+strLabel).innerHTML='';
	document.getElementById('NETALLOCATEDQTY_'+strLabel).innerHTML='';		

	var url="action_custom_invAllocation_Gen_AjaxRequest.jsp?action=BPVALUE&type="+lstrValue.value+"&client="+document.pstf2.CLIENT_LOV.value;	
	xmlHttp.onreadystatechange	=	populateBPorCategoryValues;	
	xmlHttp.open("GET",url,true);	
	xmlHttp.send(null);

}

function populateBPorCategoryValues() 
{ 
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
	 { 
		  var showdata = xmlHttp.responseText; 
		  var record = showdata.split("~");
		
		 if(record[0] == 'XX' && record[1] == 'XX')
		 {
			 alert("Records not found");
			 return;
		 }
		 else 
		 {				
			var optionDisplay = '';
			var dropDownValue = record[0].split("|");
			var strElementId = "H_BP_CAT_VALUE_"+strLabel;
			var strSelect = "";			
					
			strSelect = "<select name=\""+strElementId+"\" onChange=\"getBPorCategoryDetails(this,'"+strLabel+"');\">";
			strSelect += "<option value=\"-null-\"></option>";
		
			for(var i=0; i< dropDownValue.length;i++)
			{
				var optionValue =  dropDownValue[i].split("^");
				strSelect += "<option value='"+optionValue[0]+"'>"+optionValue[1]+"</option>";				
			}
			strSelect	+=	"</select>";
			
			document.getElementById("DIV_BP_CAT_VALUE_"+strLabel).innerHTML = strSelect; //xmlHttp.responseText;	
		 }
	} //xmlHttp
}//stateChanged



function getBPorCategoryDetails(lstrValue,intPos)
{ 
	xmlHttp=GetXmlHttpObject();
	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	

	strLabel = intPos;
	var l_FROM_BPCATID	=	document.pstf2.FROM_BPCATID.value;
	if(l_FROM_BPCATID == lstrValue.value)
	{
		alert('Cannot transfer because From Allocation Value is the same as To Allocation Value');
		
		var strElementId = "H_BP_CAT_VALUE_"+strLabel;
		var strSelect = "";
		strSelect = "<select disabled name=\""+strElementId+"\" onChange=\"getBPorCategoryDetails(this,'"+strLabel+"');\">";
		strSelect += "<option value=\"-null-\"></option>";
		strSelect	+=	"</select>";
		document.getElementById("DIV_BP_CAT_VALUE_"+strLabel).innerHTML = strSelect;
		eval('document.f1.BP_CAT_'+strLabel).value = "-null-";
		eval('document.f1.BP_CAT_'+strLabel).focus();
			
		return false;
	}
	else
	{
		//var type = eval('document.f2.BP_CAT_'+strLabel).value;
		var type = eval('document.f1.BP_CAT_'+strLabel).value;
		eval('document.pstf1.BP_CAT_VALUE_'+strLabel).value=lstrValue.value;
		strFormName = lstrValue.form.name;
		var url="action_custom_invAllocation_Gen_AjaxRequest.jsp?action=BPDETAILS&type="+type+"&catValue="+lstrValue.value+"&client="+document.pstf2.CLIENT_LOV.value+"&invId="+document.pstf2.INVID.value;			
		
		xmlHttp.onreadystatechange	=	populateBPorCategoryDetails;	
		xmlHttp.open("GET",url,true);	
		xmlHttp.send(null);
	}
}

function populateBPorCategoryDetails() 
{ 
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
	 { 
		  var showdata = xmlHttp.responseText; 
		  var record = showdata.split("~");
		
		 if(record[0] == 'XX' && record[1] == 'XX')
		 {
			 alert("Records not found");
			 return;
		 }
		 else 
		 {	
			var detailValue = record[0].split("^");			
			document.getElementById('ALLOCATEDQTY_'+strLabel).innerHTML=detailValue[1];			
			document.getElementById('SHIPPEDQTY_'+strLabel).innerHTML=detailValue[4];
			document.getElementById('UNSHIPPEDQTY_'+strLabel).innerHTML=detailValue[6];
			document.getElementById('NETALLOCATEDQTY_'+strLabel).innerHTML=detailValue[7];		
			
			eval('document.pstf1.ALLOCATEDQTY_'+strLabel).value=detailValue[1];
			eval('document.pstf1.SHIPPEDQTY_'+strLabel).value=detailValue[4];
			eval('document.pstf1.UNSHIPPEDQTY_'+strLabel).value=detailValue[6];
			eval('document.pstf1.NETALLOCATEDQTY_'+strLabel).value=detailValue[7];
			eval('document.pstf1.INVALLOCATIONID_'+strLabel).value=detailValue[2];
			eval('document.pstf1.VALID_FLAG_'+strLabel).value=detailValue[5];
			
		 }
	} //xmlHttp
}//stateChanged















