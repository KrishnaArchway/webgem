function manageQuestionGrid( p_num_elements_per_question, p_num_elements_per_profile)
{
    //=========================================================================
    // There are 9 input elments per row in the matrix.  They are:
    //
    // 0 OPEN_DATE_X         1st visible
    // 1 OLD_OPEN_DATE_X     save original value
    // 2 CLOSE_DATE_X        2nd visible
    // 3 OLD_CLOSE_DATE_X    save original value
    // 4 GEN_ORD_X           3rd visible
    // 5 OLD_GEN_ORD_X       save original value
    // 6 PRF_BTN_X           button
    // 7 JOB_ID_X            id to update with
    // 8 QUES_NUM_X          id to update with
    //
    //=========================================================================
    
    this.m_num_elements_per_question = p_num_elements_per_question;
    this.m_num_elements_per_profile  = p_num_elements_per_profile;
    this.m_drop_down_null            = "-null-";


    manageQuestionGrid.prototype.profileButtonPressed = function (p_next_page, p_main_form, p_query_arg)
    {
        dalert( 'In profileButtonPressed');
        
        if(    (this.hasQuestionInfoChanged( p_main_form) == false)
            || (confirm( 'Ignore Changes?')))
        {
            //=====================================================================
            // Now either they OK'd ignoring the changes or they havn't made
            // any.
            //=====================================================================
            var l_url = p_next_page + '?I=' + p_query_arg;
            dalert( 'l_url: ' + l_url);
            return l_url;
        }
    
        return '';
    }
    
    
    manageQuestionGrid.prototype.hasQuestionInfoChanged = function (p_main_form)
    {
        dalert( 'In hasQuestionInfoChanged');
        var l_iNumQuestionFields = parseInt( p_main_form.NUM_QUESTIONS.value) * this.m_num_elements_per_question;
        dalert( 'In hasQuestionInfoChanged: Question Fields: ' + l_iNumQuestionFields);
        var i = 0;
        //for( i = 0; i < 2 * this.m_num_elements_per_question; i += this.m_num_elements_per_question)
        for( i = 0; i < l_iNumQuestionFields; i += this.m_num_elements_per_question)
        {
            dalert( 'Offset 0s name: ' + p_main_form.elements[ i + 0].name);
            if(    (p_main_form.elements[ i + 0].value != p_main_form.elements[ i + 1].value)
                || (p_main_form.elements[ i + 2].value != p_main_form.elements[ i + 3].value))
            {
                dalert( 'In hasQuestionInfoChanged: returning true (2)');
                return true;
            }
    
            if(    (    (p_main_form.elements[ i + 4].value == this.m_drop_down_null)
                     && (p_main_form.elements[ i + 5].value != ''))
                || (    (p_main_form.elements[ i + 4].value != this.m_drop_down_null)
                     && (p_main_form.elements[ i + 5].value == ''))
                || (p_main_form.elements[ i + 4].value != p_main_form.elements[ i + 5].value))
            {
                dalert( 'In hasQuestionInfoChanged: returning true (3)');
                return true;
            }
        }
    
        dalert( 'Checking Profiles');
        if( p_main_form.NUM_PROFILES != null)
        {
                                           //                                     || 
                                           // On second thought, don't check the  \/  new item at the end of the list
    
            var l_iNumProfileFields = (parseInt( p_main_form.NUM_PROFILES.value) - 1) * this.m_num_elements_per_profile;
            dalert( 'In hasQuestionInfoChanged: p_main_form.NUM_PROFILES.value: ' + p_main_form.NUM_PROFILES.value);
            dalert( 'In hasQuestionInfoChanged: Profile Fields: ' + l_iNumProfileFields);
            for( i = l_iNumQuestionFields; i < l_iNumQuestionFields + l_iNumProfileFields; i += this.m_num_elements_per_profile)
            {
                dalert( 'Profile Offset: ' + p_main_form.elements[ i + 0].name);
                if(    (    (p_main_form.elements[ i + 0].value == this.m_drop_down_null)
                         && (p_main_form.elements[ i + 1].value != '')
                       )
                    || (    (p_main_form.elements[ i + 0].value != this.m_drop_down_null)
                         && (p_main_form.elements[ i + 1].value == '')
                       )
                    || (p_main_form.elements[ i + 0].value != p_main_form.elements[ i + 1].value)
                  )
                {
                    dalert( 'In hasQuestionInfoChanged: returning true (4)');
                    dalert( 'this.m_drop_down_null: ' + this.m_drop_down_null + '\r\n'
                          + 'p_main_form.elements[ i + 0].value: ' + p_main_form.elements[ i + 0].value + '\r\n'
                          + 'p_main_form.elements[ i + 1].value: ' + p_main_form.elements[ i + 1].value);
                    return true;
                }
    
                if( p_main_form.elements[ i + 3].value != p_main_form.elements[ i + 4].value)
                {
                    dalert( 'In hasQuestionInfoChanged: returning true (5)');
                    return true;
                }
            }
        }
    
        dalert( 'In hasQuestionInfoChanged: returning false');
        return false;
    }
    
    
    manageQuestionGrid.prototype.verifyDates = function (p_main_form)
    {
        dalert( 'In verifyDates');

        var i = 0;
        var l_iNumQuestionFields = parseInt( p_main_form.NUM_QUESTIONS.value) * this.m_num_elements_per_question;
        dalert( 'In verifyDates: Question Fields: ' + l_iNumQuestionFields);
        for( i = 0; i < l_iNumQuestionFields; i += this.m_num_elements_per_question)
        //for( i = 0; i < this.m_num_elements_per_question; i += this.m_num_elements_per_question)
        {
            var l_row_open_date  = p_main_form.elements[ i + 0];
            var l_row_close_date = p_main_form.elements[ i + 2];
    
            //=====================================================================
            // Validate the open date
            //=====================================================================
            dalert( 'Check l_row_open_date');
            if( !isValidDateStr( l_row_open_date.value, "Open Date"))
            {
                l_row_open_date.select();
                l_row_open_date.focus();
                alert( 'Please Correct and Resubmit');
                return false;
            }
            if( l_row_open_date.value.length == 0)
            {
                l_row_open_date.select();
                l_row_open_date.focus();
                alert( 'Open Date cannot be empty\r\n\r\nPlease Correct and Resubmit');
                return false;
            }
    
            //=====================================================================
            // Validate the close date
            //=====================================================================
            dalert( 'Check l_row_close_date');
            if( !isValidDateStr( l_row_close_date.value, "Close Date"))
            {
                l_row_close_date.select();
                l_row_close_date.focus();
                alert( 'Please Correct and Resubmit');
                return false;
            }
            if( l_row_close_date.value.length == 0)
            {
                l_row_close_date.select();
                l_row_close_date.focus();
                alert( 'Close Date cannot be empty\r\n\r\nPlease Correct and Resubmit');
                return false;
            }
    
            //=====================================================================
            // Make sure that the openning date is before the closing date.
            //=====================================================================
            dalert( 'Check l_date_comparison');
            if(    (l_row_open_date.value.length > 0)
                && (l_row_close_date.value.length > 0)
                && (dateCompare( l_row_open_date.value, l_row_close_date.value) != -1)
              )
            {
                alert( 'The Open Date must be earlier then the Close Date\r\n\r\n'
                     );
                l_row_open_date.select();
                l_row_open_date.focus();
                alert( 'Please Correct and Resubmit');
                return false;
            }
        }
    
        dalert( 'In verifyDates: returning true');
        return true;
    }
    
    
    //=============================================================================
    // function makeChangeToAll( p_chg_form, p_main_form)
    //
    // This function is used to implement the "Apply Changes To All" button
    // on the form grid created in
    // \archwg\Source\webapps\mdengine\xlt\action_custom_question_maintenance.xlt
    //
    // It will move the non null changed values to their respective locations
    // in the grid.
    //=============================================================================
    manageQuestionGrid.prototype.makeChangeToAll = function (p_chg_form, p_main_form)
    {
        dalert( 'In makeChangeToAll js file');
    
        var l_gen_ord    = p_chg_form.GEN_ORD.value;
        dalert( 'l_gen_ord: ' + l_gen_ord);
        var l_open_date  = p_chg_form.OPEN_DATE.value;
        dalert( 'l_open_date: ' + l_open_date);
        var l_close_date = p_chg_form.CLOSE_DATE.value;
        dalert( 'l_close_date: ' + l_close_date);
    
        if(    (isValidDateStr( l_open_date, "Open Date"))
            && (isValidDateStr( l_close_date, "Close Date")))
        {
            dalert( 'Open and Close is either null or valid');
            //=====================================================================
            // Make sure that at least one of the items in the form has been filled
            // 
            //=====================================================================
            if(    (l_gen_ord != this.m_drop_down_null)
                || (l_open_date.length > 0)
                || (l_close_date.length > 0))
            {
                //=================================================================
                // Check to make SURE that the Open Date is earlier then the
                // Close Date
                //=================================================================
                if(    (l_open_date.length > 0)
                    && (l_close_date.length > 0)
                    && (dateCompare( l_open_date, l_close_date) != -1)
                  )
                {
                    alert( 'The Open Date must be earlier then the Close Date\r\n\r\n'
                         + 'Now, how can the Close Date be before the Open Date?'
                         );
                    return;
                }
    
                var l_bDateNotChanged = false;
                var i = 0;
                var l_iNumQuestionFields = parseInt( p_main_form.NUM_QUESTIONS.value) * this.m_num_elements_per_question;
                dalert( 'In makeChangeToAll: Question Fields: ' + l_iNumQuestionFields);
                for( i = 0; i < l_iNumQuestionFields - 1; i += this.m_num_elements_per_question) // Thus the 9 here...
                {
                    var l_row_open_date  = p_main_form.elements[ i + 0];
                    var l_row_close_date = p_main_form.elements[ i + 2];
                    var l_row_gen_ord    = p_main_form.elements[ i + 4];
    
                    dalert( 'cp1');
                    if( l_gen_ord != this.m_drop_down_null)
                        l_row_gen_ord.value = l_gen_ord;
                        
                    dalert( 'cp2');
                    if( l_open_date.length > 0)
                    {
                        var l_dateOpenDate = makeDate( l_row_open_date.value);
                        var l_dateTodaysDate = new Date();
                        if( l_dateOpenDate > l_dateTodaysDate)
                            l_row_open_date.value = l_open_date;
                        else
                            l_bDateNotChanged = true;
                    }

                    dalert( 'cp3');
                    if( l_close_date.length > 0)
                        l_row_close_date.value = l_close_date;
                }

                if( l_bDateNotChanged)
                    alert( 'Please note: Open Dates less then or equal\r\n'
                         + 'to todays date cannot be modified.');
            }
            else
                alert( 'Nothing Entered to Apply Changes To');
        }
    }
}