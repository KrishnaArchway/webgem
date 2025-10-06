//=============================================================================
// function copyHiddenElements( p_src, p_dst)
//=============================================================================
function copyHiddenElements( p_src, p_dst, p_offset)
{
	//dalert( "copyHiddenElements: ENTER");
	//dalert( "copyHiddenElements: num_source_elements: " + p_src.length);
	//dalert( "copyHiddenElements: num_dest_elements: " + p_dst.length);
    var i = 0;
    var l_offset = p_offset;
	for( i = 0; i < p_src.length; ++i)
    {
	    var l_src_type = p_src.elements[ i].type;
        //if( p_src.elements[ i].type != "hidden")
    	//    dalert( "copyHiddenElements: elem[" + i + "].type: " + p_src.elements[ i].type);
        if( l_src_type == "hidden")
        {
	        //dalert( "copyHiddenElements: elem[" + i + "].type is hidden");
            //var l_name = p_src.elements[ i].name;
	        //dalert( "copyHiddenElements: elem[" + i + "].name: " + l_name);
            var l_value = p_src.elements[ i].value;
	        dalert( "copyHiddenElements: elem[" + i + "].value: " + l_value);
	        ////dalert( "copyHiddenElements: p_dst: " + p_dst);
	        ////dalert( "copyHiddenElements: p_dst[ l_name]: " + p_dst[ l_name]);
	        ////dalert( "copyHiddenElements: p_dst[ l_name].value: " + p_dst[ l_name].value);
            p_dst.elements[ l_offset].value = l_value;
        }
        else if (l_src_type == "file")
        {
            //var l_name = p_src.elements[ i].name;
            p_dst.elements[ l_offset].value = p_src.elements[ i].value;
        }
        ++l_offset;
    }
	//dalert( "copyHiddenElements: END");
}
