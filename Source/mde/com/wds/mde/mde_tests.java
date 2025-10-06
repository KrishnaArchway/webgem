package com.wds.mde;


import java.io.*;
import java.util.*;
import java.sql.*;
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;


public class mde_tests
{
    private int m_cale_job_id = 0;

    public class tc_exception extends Exception
    {
        public tc_exception ( String a_msg)
        {
    	    super( a_msg);
        }
    }

    public class time_span
    {
        public long milliseconds()
        { return m_lTimeSpan; }

        public time_span( long a_lTimeSpan)
        {
            m_lTimeSpan = a_lTimeSpan;
            m_bNegative = (a_lTimeSpan < 0);
            if( m_bNegative)
                m_lTimeSpan += ( -2 * m_lTimeSpan);

            //System.out.println( "CP 12:ts " + m_lTimeSpan);
            m_lMilliseconds      = m_lTimeSpan % 1000;
            //System.out.println( "CP 12a:ms " + m_lMilliseconds);
            m_lTimeSpan         -= m_lMilliseconds;
            //System.out.println( "CP 12b:ts " + m_lTimeSpan);
            // Now, only the number of seconds
            m_lSeconds           = m_lTimeSpan / 1000;
            //System.out.println( "CP 12c:s " + m_lSeconds);
            m_lMinutes           = m_lTimeSpan / (1000 * 60);
            //System.out.println( "CP 12d:m " + m_lMinutes);
            m_lSeconds          -= (m_lMinutes * 60);
            //System.out.println( "CP 12e:s " + m_lSeconds);
            m_lHours             = m_lTimeSpan / (1000 * 60 * 60);
            //System.out.println( "CP 12f:h " + m_lHours);
            m_lMinutes          -= (m_lHours * 60);
            //System.out.println( "CP 12g:m " + m_lMinutes);
            m_lDays              = m_lHours / 24;
            //System.out.println( "CP 12h:d " + m_lDays);
            m_lHours            -= m_lDays * 24;
            //System.out.println( "CP 12i:h " + m_lHours);
        }

        public boolean isPositive()
        {
            return    (m_bNegative == false)
                   && (m_lTimeSpan > 0)
                 ;
        }

        public boolean isNegative()
        { return m_bNegative; }

        public boolean isZero()
        { return m_lTimeSpan == 0; }

        public String str()
        {
            String l_tspan_str = ( m_bNegative
                                 ? "-"
                                 : "")
                               + ( m_lDays > 0
                                 ? m_lDays + "d "
                                 : "")
                               + ( m_lHours > 0
                                 ? m_lHours + "h "
                                 : "")
                               + ( m_lMinutes > 0
                                 ? m_lMinutes + "m "
                                 : "")
                               + ( m_lSeconds > 0
                                 ? m_lSeconds + "s "
                                 : "")
                               + ( m_lMilliseconds > 0
                                 ? m_lMilliseconds + "ms"
                                 : "")
                               ;
            return l_tspan_str;
        }

        public long lTimeSpan()
        { return m_lTimeSpan; }

        public long lMilliseconds()
        { return m_lMilliseconds; }

        public long lSeconds()
        { return m_lSeconds; }

        public long lMinutes()
        { return m_lMinutes; }

        public long lHours()
        { return m_lHours; }

        public long lDays()
        { return m_lDays; }

        private long    m_lTimeSpan     = 0;
        private long    m_lMilliseconds = 0;
        private long    m_lSeconds      = 0;
        private long    m_lMinutes      = 0;
        private long    m_lHours        = 0;
        private long    m_lDays         = 0;
        private boolean m_bNegative     = false;
    }

    public class ro_date_pair
    {
        public ro_date_pair ( wds_dateobj a_start_date
                            , wds_dateobj a_end_date)
        {
            m_start_date = a_start_date == null ? null : new wds_dateobj (a_start_date);
            m_end_date   = a_end_date   == null ? null : new wds_dateobj (a_end_date);
            //dump( "in ro_date_pair(1)");
        }

        public ro_date_pair ( ro_date_pair a_dp)
        {
            m_job_task_id     = a_dp.m_job_task_id;

            m_start_date      = a_dp.m_start_date;
            m_end_date        = a_dp.m_end_date;

            m_old_start_date  = a_dp.m_old_start_date;
            m_old_end_date    = a_dp.m_old_end_date;

            m_plan_start_date = a_dp.m_plan_start_date;
            m_plan_end_date   = a_dp.m_plan_end_date;
            //dump( "in ro_date_pair(2)");
        }

        public wds_dateobj start_date()
        { return m_start_date; }

        public wds_dateobj end_date()
        { return m_end_date; }

        public void set_old_start_date( wds_dateobj a_do)
        {
            if( a_do == null)
                m_old_start_date = null;
            else
                m_old_start_date = new wds_dateobj( a_do);
        }

        public void set_old_end_date( wds_dateobj a_do)
        {
            if( a_do == null)
                m_old_end_date = null;
            else
                m_old_end_date = new wds_dateobj( a_do);
        }

        public wds_dateobj old_start_date()
        { return m_old_start_date; }

        public wds_dateobj old_end_date()
        { return m_old_end_date; }

        public wds_dateobj plan_start_date()
        throws tc_exception
        {
            if( m_plan_start_date == null)
                throw new tc_exception ("ro_date_pair::plan_start_date() cannot return null value");
            return m_plan_start_date;
        }

        public wds_dateobj plan_end_date()
        throws tc_exception
        {
            if( m_plan_end_date == null)
                throw new tc_exception ("ro_date_pair::plan_end_date() cannot return null value");
            return m_plan_end_date;
        }

        public void give_context( int a_job_task_id, wds_dateobj a_daily_start_date, wds_dateobj a_daily_end_date)
        {
            m_job_task_id = a_job_task_id;
            if( a_daily_start_date != null)
            {
                m_plan_start_date = new wds_dateobj (a_daily_start_date);
                m_plan_end_date   = new wds_dateobj (m_end_date);
            }
            else if (a_daily_end_date != null)
            {
                m_plan_start_date = new wds_dateobj (m_start_date);
                m_plan_end_date   = new wds_dateobj (a_daily_end_date);
            }
        }

        public void dump( String s)
        {
            System.out.println( " -------- " + s + " ----------");
            System.out.println( "m_job_task_id     : " + m_job_task_id);
            System.out.println( "m_plan_start_date : " + (m_plan_start_date == null ? wds_form.f_null_option : m_plan_start_date.dateTimeHrMin()));
            System.out.println( "m_plan_end_date   : " + (m_plan_end_date   == null ? wds_form.f_null_option : m_plan_end_date.dateTimeHrMin()));
            System.out.println( "m_old_start_date  : " + (m_old_start_date  == null ? wds_form.f_null_option : m_old_start_date.dateTimeHrMin()));
            System.out.println( "m_old_end_date    : " + (m_old_start_date  == null ? wds_form.f_null_option : m_old_start_date.dateTimeHrMin()));
            System.out.println( "m_start_date (b)  : " + (m_start_date      == null ? wds_form.f_null_option : m_start_date.dateTimeHrMin()));
            System.out.println( "m_end_date   (b)  : " + (m_end_date        == null ? wds_form.f_null_option : m_end_date.dateTimeHrMin()));
        }

        private wds_dateobj m_start_date      = null;
        private wds_dateobj m_end_date        = null;

        private wds_dateobj m_old_start_date  = null;
        private wds_dateobj m_old_end_date    = null;

        private wds_dateobj m_plan_start_date = null;
        private wds_dateobj m_plan_end_date   = null;

        private int         m_job_task_id     = 0;
    }

    public mde_tests ( wds_stream a_wos)
    {
        m_wos = a_wos;
    }
    
    public void close()
    throws SQLException
    {
        if( m_exec != null)
        {
            m_exec.closeStmt();
            m_exec = null;
        }
        if( m_sp1 != null)
        {
            m_sp1.closeConnection();
            m_sp1 = null;
        }
    }
    
    public void calculate_times (int a_cale_job_id)
    throws SQLException
    , wds_oracle_exception
    , tc_exception
    , wds_stream_exception
    , wds_properties_exception
    {
        m_sp1 = new wds_oracle_sp ("gem_security_logon_pkg.setLoginId", 1);
        m_sp1.setString( "AOL_ADM");
        m_sp1.execute();

        m_exec = new wds_oracle_sql (m_sp1);

        m_cale_job_id = a_cale_job_id;
        String l_sql = "select cale_job_id"
                     + ", description"
                     + ", name"
                     + ", job_number_id"
                     + ", status_ind "
                     + "from cale_jobs "
                     + "where cale_job_id=" + m_cale_job_id;
        wds_query l_rs = m_exec.select( l_sql);

        if( l_rs.num_rows() != 1)
            throw new tc_exception ("Could not find exactly one job where cale_job_id = " + m_cale_job_id + "\n"
                                   + l_sql);

        m_exec.execute( "update cale_job_tasks "
                      + "set plan_end_date = null "
                      + ", plan_start_date = null "
                      //+ ", post_hours = 0 "
                      + "where anchor_job_task_flag='N' "
                      + "and cale_job_id=" + m_cale_job_id);

        m_exec.execute( "update cale_job_tasks "
                      + "set plan_start_date = null "
                      //+ ", post_hours = 0 "
                      + "where anchor_job_task_flag='Y' "
                      + "and cale_job_id=" + m_cale_job_id);

        m_wos.println( "cale_job_id(" + m_cale_job_id + "): " + l_rs.col( 0, 1).getString());
        l_sql = "select a.job_task_id "                                                                           // 00
              + ", a.plan_end_date "                                                                              // 01
              + ", a.day_start_time "                                                                             // 02
              + ", a.hours_per_day "                                                                              // 03
              + ", a.process_hours "                                                                              // 04
              + ", a.weekend_process_flag "                                                                       // 05
              + ", (select count(*) from cale_job_task_dependents b where b.parent_job_task_id = a.job_task_id) " // 06
              + ", (select count(*) from cale_job_task_dependents c where c.child_job_task_id = a.job_task_id) " // 07
              + "from cale_job_tasks a "
              + "where a.cale_job_id = " + m_cale_job_id + " "
              + "and a.anchor_job_task_flag='Y' "
              ;

        wds_query l_anchor_task = m_exec.select( l_sql);
        if( l_anchor_task.num_rows() != 1)
            throw new tc_exception ("Could not find exactly one anchor task for cale_job_id = " + m_cale_job_id + "\n"
                                   + l_sql);

        if(    (l_anchor_task.col( 0, 6).getInt() != 0)
            && (l_anchor_task.col( 0, 7).getInt() != 0))
            throw new tc_exception( "The anchor task must be the first or last task in the list.");

        if( l_anchor_task.col( 0, 6).getInt() == 0)
            // This is not the parent of anything, it must be the last task
            m_bTraverseChildren = false;

        recursive_process_job_task( l_anchor_task.col( 0, 0).getInt(), null, null, 0, true);
        edge_analysis( l_anchor_task.col( 0, 0).getInt());
        m_sp1.closeStmt();
        m_sp1.closeConnection();
    }


    public void edge_analysis( int a_job_task_id)
    throws SQLException
    , wds_oracle_exception
    , tc_exception
    , wds_stream_exception
    , wds_properties_exception
    {
        if( m_exec == null)
        {
            m_sp1 = new wds_oracle_sp ("gem_security_logon_pkg.setLoginId", 1);
            m_sp1.setString( "AOL_ADM");
            m_sp1.execute();

            m_exec = new wds_oracle_sql (m_sp1);

            m_cale_job_id = m_exec.selectValueInt( "select cale_job_id from cale_job_tasks where job_task_id=" + a_job_task_id);
            
            m_sp1.closeStmt();
            m_sp1.closeConnection();
        }

        recursive_process_job_gap( a_job_task_id, 0, false);

        m_wos.println( "Edge Analysis:");

        wds_query l_edges = m_exec.select( "select a.name "            // 00
                                         + ", a.job_task_id "          // 01
                                         + ", a.day_start_time "       // 02
                                         + ", a.hours_per_day "        // 03
                                         + ", a.plan_end_date "        // 04
                                         + ", a.weekend_process_flag " // 05
                                         + ", b.name "                 // 06
                                         + ", b.job_task_id "          // 07
                                         + ", b.plan_start_date "      // 08
                                         + "from cale_job_tasks a "
                                         + ", cale_job_tasks b "
                                         + ", cale_job_task_dependents c "
                                         + "where c.parent_job_task_id = a.job_task_id "
                                         + "and c.child_job_task_id = b.job_task_id "
                                         + "and a.cale_job_id = " + m_cale_job_id + " "
                                         + "and b.cale_job_id = " + m_cale_job_id + " "
                                       //+ "and b.plan_start_date < a.plan_end_date "
                                         );

        long l_iTotalNegativeTimeSpan = 0;
        long l_iTotalPositiveTimeSpan = 0;
        for( int i = 0; i < l_edges.num_rows(); ++i)
        {
            String l_hashKey = l_edges.col( i, 1).getInt()
                             + "|"
                             + l_edges.col( i, 7).getInt()
                             ;
            String l_timespan = (String)m_edgeHash.get( l_hashKey);
            //m_wos.println( "l_timespan: " + l_timespan);
            time_span l_ts = new time_span( Long.parseLong( l_timespan));
            if( l_ts == null)
                throw new tc_exception ("Could not find an edge hash value for: " + l_hashKey);
            if( !l_ts.isZero())
            {
                m_wos.println( "From "
                                  + l_edges.col( i, 0).getString()
                                  + " to "
                                  + l_edges.col( i, 6).getString()
                                  + " the gap is "
                                  + l_ts.str());
                if( l_ts.isNegative())
                {
                    l_iTotalNegativeTimeSpan += l_ts.milliseconds();
                    int l_iPostHours = calculate_post_hours( l_edges.col( i, 2).getInt()
                                                           , l_edges.col( i, 3).getInt()
                                                           , new wds_dateobj( l_edges.col( i, 8).getString(), true)
                                                           , new wds_dateobj( l_edges.col( i, 4).getString(), true)
                                                           , l_edges.col( i, 5).getString()
                                                           );
                    m_wos.println( "l_iPostHours calculated at: " + l_iPostHours);
                }
                else
                {
                    l_iTotalPositiveTimeSpan += l_ts.milliseconds();
                    int l_iPostHours = calculate_post_hours( l_edges.col( i, 2).getInt()
                                                           , l_edges.col( i, 3).getInt()
                                                           , new wds_dateobj( l_edges.col( i, 4).getString(), true)
                                                           , new wds_dateobj( l_edges.col( i, 8).getString(), true)
                                                           , l_edges.col( i, 5).getString()
                                                           );
                    m_wos.println( "l_iPostHours calculated at: " + l_iPostHours);
                }
            }
        }

        m_wos.println( "Total Positive Gaps: " + (new time_span (l_iTotalPositiveTimeSpan)).str());
        m_wos.println( "Total Negative Gaps: " + (new time_span (l_iTotalNegativeTimeSpan)).str());

        // Calculate the gaps between the start times and end times
        String l_sql = "select a.name "            // 00
                     + ", a.job_task_id "          // 01
                     + ", a.day_start_time "       // 02
                     + ", a.hours_per_day "        // 03
                     + ", a.plan_start_date "      // 04
                     + ", a.plan_end_date "        // 05
                     + ", a.weekend_process_flag " // 06
                     + "from cale_job_tasks a "
                     + "where a.cale_job_id = " + m_cale_job_id + " "
                     ;
        m_wos.println( "sql: " + l_sql);
        wds_query l_tasks = m_exec.select( l_sql);

        for( int k = 0; k < l_tasks.num_rows(); ++k)
        {
            int l_iPostHours = calculate_post_hours( l_tasks.col( k, 2).getInt()
                                                   , l_tasks.col( k, 3).getInt()
                                                   , new wds_dateobj( l_tasks.col( k, 4).getString(), true)
                                                   , new wds_dateobj( l_tasks.col( k, 5).getString(), true)
                                                   , l_tasks.col( k, 6).getString()
                                                   );
            m_wos.println( "Project Business Time Calclation for "
                         + l_tasks.col( k, 0).getString()
                         + " ("
                         + l_tasks.col( k, 1).getString()
                         + "): "
                         + l_iPostHours);
        }

        //Enumeration l_enum = m_edgeHash.keys();
        //while( l_enum.hasMoreElements())
        //{
        //    String l_hashKey = (String)l_enum.nextElement();
        //    Vector l_pair = wds_utils.split( l_hashKey, "|");
        //    int l_from_job_task_id = Integer.parseInt( (String)l_pair.get( 0));
        //    int l_to_job_task_id   = Integer.parseInt( (String)l_pair.get( 1));
        //    time_span l_ts = new time_span( Long.parseLong( (String)m_edgeHash.get( l_hashKey)));
        //    m_wos.println( "From " + l_from_job_task_id + " to " + l_to_job_task_id
        //                         + ": " + l_ts.str());
        //}

    }

    public void recursive_process_job_task( int         a_job_task_id
                                          , wds_dateobj a_start_task   // If both of these are null, then it is the anchor task.  The end_task time will be provided
                                          , wds_dateobj a_end_task
                                          , int         a_from_job_task_id
                                          , boolean     a_bFromParent
                                          )
    throws SQLException
    , tc_exception
    , wds_stream_exception
    {
        //if( m_hash.containsKey( "" + a_job_task_id))
        //{
        //    m_wos.println( "------------- ALREADY PROCESSED (" + a_job_task_id + ")-----------------");
        //    return;
        //}
        //
        //m_hash.put( "" + a_job_task_id, "");

        if (a_job_task_id == m_anchor_task)
            m_wos.println( "**** CANNOT RECALCULATE THE ANCHOR TASK");
        else
        {
            if( m_anchor_task == 0)
            {
                m_wos.println( "**** SETTING THE ANCHOR TASK TO " + a_job_task_id);
                m_anchor_task = a_job_task_id;
            }

            m_wos.println( "a_from_job_task_id            : " + a_from_job_task_id);
            m_wos.println( "a_job_task_id                 : " + a_job_task_id);
            m_wos.println( "a_bFromParent                 : " + a_bFromParent);
            if( (a_start_task != null) && (a_end_task != null))
                throw new tc_exception ("recursive_process_job_task cannot have both times set");

            m_wos.println( "enter start time              : " + (a_start_task == null ? wds_form.f_null_option : a_start_task.dateTimeHrMin()));
            m_wos.println( "enter end time                : " + (a_end_task   == null ? wds_form.f_null_option : a_end_task.dateTimeHrMin()));

            ro_date_pair l_task_boundry = new ro_date_pair( process_job_task( a_job_task_id
                                                                            , a_start_task
                                                                            , a_end_task
                                                                            ));
            l_task_boundry.dump( "After process_job_task");

            // See if this
            boolean l_bOKToProcess = true;
            if( l_task_boundry.old_start_date() != null)
            {
                // THis has been calculated before....
                m_wos.println( "Old Start Date is set.  Checking to see if we recalculate " + a_from_job_task_id + " -> " + a_job_task_id);
                l_bOKToProcess = false;
                if(    (a_bFromParent == true)
                    && (l_task_boundry.start_date().gt( l_task_boundry.old_start_date())))
                {
                    m_wos.println( "(FP) Start date is less then old start date");
                    l_bOKToProcess = true;
                }
                else if(    (a_bFromParent == false)
                         && (l_task_boundry.start_date().lt( l_task_boundry.old_start_date())))
                {
                    m_wos.println( "(FC) Start date is less then old start date");
                    l_bOKToProcess = true;
                }
                else
                {
                    m_wos.println( "** NOT OK TO PROCESS " + a_from_job_task_id + " -> " + a_job_task_id);
                }
            }
            m_wos.println( "OK To Process :" + l_bOKToProcess);
            if( l_bOKToProcess == true)
            {
                m_wos.println( "------------ Saving Values from calculations... --------------");
                m_exec.execute( "update cale_job_tasks "
                              + "set plan_start_date = to_date( '" + l_task_boundry.plan_start_date().dateTimeHrMin() + "', 'mm/dd/rr hh24:mi') "
                              + ", plan_end_date = to_date( '"     + l_task_boundry.plan_end_date().dateTimeHrMin()   + "', 'mm/dd/rr hh24:mi') "
                              + "where job_task_id = " + a_job_task_id);

                wds_dateobj l_start_task = null;
                wds_dateobj l_end_task   = null;

                //=====================================================================
                // Go Forward in Calculations...
                //
                // to check the Children, you have to pass in the end of the processes
                // task as the start of the
                //=====================================================================
                String l_sql = "";
                if( m_bTraverseChildren)
                {
                    l_start_task = new wds_dateobj (l_task_boundry.end_date());

                    //m_wos.println( "child start time: (" + a_job_task_id + ") :" + (l_start_task == null ? wds_form.f_null_option : l_start_task.dateTimeHrMin()));
                    //m_wos.println( "child end   time: (" + a_job_task_id + ") :" + (l_end_task   == null ? wds_form.f_null_option : l_end_task.dateTimeHrMin()));


                    l_sql = "select child_job_task_id "
                          + "from cale_job_task_dependents "
                          + "where parent_job_task_id = " + a_job_task_id;
                    //m_wos.println( "recursive_process_job_task: l_sql : " + l_sql);

                    m_wos.println( "----------------------- Check Job Task Children -------------------------------");
                    wds_query l_child_tasks = m_exec.select( l_sql);
                    for( int i = 0; i < l_child_tasks.num_rows(); ++i)
                    {
                        int l_job_task_id = l_child_tasks.col( i, 0).getInt();
                        if( a_from_job_task_id != l_job_task_id)
                        {
                            m_wos.println( "recursing : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                              + ( l_start_task == null
                                                ? "end_task "
                                                : "start_task ")
                                              + ( l_start_task == null
                                                ? l_end_task.dateTimeHrMin()
                                                : l_start_task.dateTimeHrMin())
                                              );
                            m_child_recursions.add( m_child_recursions.size(), (Object)(new Integer (a_job_task_id)));
                            m_wos.println( "rcsize: " + m_child_recursions.size());
                            if(    (a_start_task != null)
                                || (a_end_task   != null))
                            {
                                wds_query l_t1 = m_exec.select( "select plan_start_date "
                                                              + ", plan_end_date "
                                                              + "from cale_job_tasks "
                                                              + "where job_task_id = " + a_job_task_id);
                                if( l_t1.col( 0, 0).isNull())
                                {
                                    // Nothing has been enered yet
                                    m_wos.println( "++> (C) Nothing Entered Recurse");
                                    recursive_process_job_task( l_job_task_id
                                                              , l_start_task
                                                              , l_end_task
                                                              , a_job_task_id
                                                              , true
                                                              );
                                }
                                else
                                {
                                    m_wos.println( "++> (C) Previous Result Adjust Recurse");
                                    recursive_process_job_task( l_job_task_id
                                                              , l_start_task == null ? null : new wds_dateobj (l_t1.col( 0, 1).getString(), true)
                                                              , l_end_task   == null ? null : new wds_dateobj (l_t1.col( 0, 0).getString(), true)
                                                              , a_job_task_id
                                                              , true
                                                              );
                                }
                            }
                            else
                            {
                                m_wos.println( "++> (C) Anchor Recurse");
                                recursive_process_job_task( l_job_task_id
                                                          , l_start_task
                                                          , l_end_task
                                                          , a_job_task_id
                                                          , true
                                                          );
                            }
                            m_child_recursions.removeElementAt( m_child_recursions.size() - 1);
                            m_wos.println( "recursed  : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                              + ( l_start_task == null
                                                ? "end_task "
                                                : "start_task ")
                                              + ( l_start_task == null
                                                ? l_end_task.dateTimeHrMin()
                                                : l_start_task.dateTimeHrMin())
                                              );
                        }
                        else
                        m_wos.println( " ** (C) NOT CALLING JOB NODE " + a_from_job_task_id + ", thats where I came from!");
                    }
                }
                else
                {
                    //=====================================================================
                    // Go Backwards in Calculations...
                    //=====================================================================
                    l_end_task   = new wds_dateobj (l_task_boundry.start_date());
                    l_start_task = null;

                    //m_wos.println( "parent start time: (" + a_job_task_id + ") :" + (l_start_task == null ? wds_form.f_null_option : l_start_task.dateTimeHrMin()));
                    //m_wos.println( "parent end   time: (" + a_job_task_id + ") :" + (l_end_task   == null ? wds_form.f_null_option : l_end_task.dateTimeHrMin()));

                    l_sql = "select parent_job_task_id "
                          + "from cale_job_task_dependents "
                          + "where child_job_task_id = " + a_job_task_id;
                    //m_wos.println( "recursive_process_job_task: l_sql : " + l_sql);

                    m_wos.println( "----------------------- Check Job Task Parents -------------------------------");
                    wds_query l_parent_tasks = m_exec.select( l_sql);
                    for( int i = 0; i < l_parent_tasks.num_rows(); ++i)
                    {
                        int l_job_task_id = l_parent_tasks.col( i, 0).getInt();
                        if( a_from_job_task_id != l_job_task_id)
                        {
                            m_wos.println( "recursing : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                              + ( l_start_task == null
                                                ? "end_task "
                                                : "start_task ")
                                              + ( l_start_task == null
                                                ? l_end_task.dateTimeHrMin()
                                                : l_start_task.dateTimeHrMin())
                                              );
                            m_parent_recursions.add( m_parent_recursions.size(), new Integer (a_job_task_id));
                            m_wos.println( "rpsize: " + m_child_recursions.size());
                            if(    (a_start_task != null)
                                || (a_end_task   != null))
                            {
                                wds_query l_t2 = m_exec.select( "select plan_start_date "
                                                              + ", plan_end_date "
                                                              + "from cale_job_tasks "
                                                              + "where job_task_id = " + a_job_task_id);
                                if( l_t2.col( 0, 0).isNull())
                                {
                                    // Nothing has been enered yet
                                    m_wos.println( "++> (P) Nothing Entered Recurse");
                                    recursive_process_job_task( l_job_task_id
                                                              , l_start_task
                                                              , l_end_task
                                                              , a_job_task_id
                                                              , false
                                                              );
                                }
                                else
                                {
                                    m_wos.println( "++> (P) Previous Result Adjust Recurse");
                                    recursive_process_job_task( l_job_task_id
                                                              , l_start_task == null ? null : new wds_dateobj (l_t2.col( 0, 1).getString(), true)
                                                              , l_end_task   == null ? null : new wds_dateobj (l_t2.col( 0, 0).getString(), true)
                                                              , a_job_task_id
                                                              , false
                                                              );
                                }
                            }
                            else
                            {
                                m_wos.println( "++> (P) Anchor Recurse");
                                recursive_process_job_task( l_job_task_id
                                                          , l_start_task
                                                          , l_end_task
                                                          , a_job_task_id
                                                          , false
                                                          );
                            }
                            m_parent_recursions.removeElementAt( m_parent_recursions.size() - 1);
                            m_wos.println( "recursed  : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                              + ( l_start_task == null
                                                ? "end_task "
                                                : "start_task ")
                                              + ( l_start_task == null
                                                ? l_end_task.dateTimeHrMin()
                                                : l_start_task.dateTimeHrMin())
                                              );
                        }
                        else
                        m_wos.println( " ** (P) NOT CALLING JOB NODE " + a_from_job_task_id + ", thats where I came from!");
                    }
                }
            }
        }
    }
    public ro_date_pair process_job_task( int a_job_task_id
                                        , wds_dateobj a_daily_start_date
                                        , wds_dateobj a_daily_end_date
                                        )
    throws SQLException
    , tc_exception
    , wds_stream_exception
    {
        //m_wos.println( "process_job_task: a_daily_start_date: (" + a_job_task_id + ") :" + (a_daily_start_date == null ? wds_form.f_null_option : a_daily_start_date.dateTimeHrMin()));
        //m_wos.println( "process_job_task: a_daily_end_date  : (" + a_job_task_id + ") :" + (a_daily_end_date == null   ? wds_form.f_null_option : a_daily_end_date.dateTimeHrMin()));

        String l_sql = "select job_task_id "      // 00
              + ", plan_end_date "                // 01
              + ", day_start_time "               // 02
              + ", hours_per_day "                // 03
            //+ ", (process_hours + decode( lead_hours, null, 0, lead_hours) + decode( post_hours, null, 0, post_hours)) " // 04
              + ", (process_hours + decode( lead_hours, null, 0, lead_hours)) " // 04
              + ", weekend_process_flag "         // 05
              + ", description "                  // 06
              + ", hours_per_day "                // 07
              + ", plan_start_date "              // 08
              + ", post_hours "                   // 09
              + "from cale_job_tasks "
              + "where job_task_id = " + a_job_task_id + " "
              ;
        m_wos.println( "sql: " + l_sql);
        wds_query l_job_task = m_exec.select( l_sql);
        if( l_job_task.num_rows() != 1)
            throw new tc_exception( "Could not get task for job_task_id = " + a_job_task_id + "\n"
                                  + l_sql);

        m_wos.println( "Job Task job_task_id          : " + l_job_task.col( 0, 0).getString());
        m_wos.println( "Job Task Description          : " + l_job_task.col( 0, 6).getString());
        m_wos.println( "Process Hours                 : " + l_job_task.col( 0, 4).getString());
        m_wos.println( "Post Hours                    : " + l_job_task.col( 0, 9).getString());
        m_wos.println( "Hours Per Day                 : " + l_job_task.col( 0, 7).getString());
        m_wos.println( "Day Start Time                : " + l_job_task.col( 0, 2).getString());
        //m_wos.println( "Job Task plan_end_date (str) : " + l_job_task.col( 0, 1).getString());
        //m_wos.println( "CP 1");
        wds_dateobj l_daily_end_date   = null;
        //m_wos.println( "CP 2");
        wds_dateobj l_daily_start_date = null;
        //m_wos.println( "CP 3");
        if(    (a_daily_end_date == null)
            && (a_daily_start_date == null))
        {
        //m_wos.println( "CP 4");
            //=================================================================
            // If both parameters are passed, then then this is the anchor task.
            // use plan_end_date as the ending time of the task worked today.
            //=================================================================
            l_daily_end_date = new wds_dateobj( l_job_task.col( 0, 1).getString(), true); // plan_end_date
        //m_wos.println( "CP 5");
            m_wos.println( "Job Task Boundry End (A)      : " + l_daily_end_date.dateTimeHrMin());
        //m_wos.println( "CP 6");
        }
        else if( a_daily_start_date == null)
        {
        //m_wos.println( "CP 7");
            l_daily_end_date = new wds_dateobj( a_daily_end_date);
        //m_wos.println( "CP 8");
            m_wos.println( "Job Task Boundry End          : " + l_daily_end_date.dateTimeHrMin());
        //m_wos.println( "CP 9");
        }
        else if( a_daily_end_date == null)
        {
        //m_wos.println( "CP 10");
            l_daily_start_date = new wds_dateobj( a_daily_start_date);
        //m_wos.println( "CP 11");
            m_wos.println( "Job Task Boundry Start        : " + l_daily_start_date.dateTimeHrMin());
        //m_wos.println( "CP 12");
        }
        else
            throw new tc_exception ("** Both a_daily_start_date and a_daily_end_date cannot be set");

        //m_wos.println( "process job task: l_daily_start_date: (" + a_job_task_id + ") :" + (l_daily_start_date == null ? wds_form.f_null_option : l_daily_start_date.dateTimeHrMin()));
        //m_wos.println( "process job task: l_daily_end_date:   (" + a_job_task_id + ") :" + (l_daily_end_date == null   ? wds_form.f_null_option : l_daily_end_date.dateTimeHrMin()));

        //m_wos.println( "CP 13");
        wds_dateobj l_today          = null;
        wds_dateobj l_work_day_start = null;
        wds_dateobj l_work_day_end   = null;

        //m_wos.println( "CP 14");
        //=====================================================================
        // Get today from either time we where give as an input to this
        // functions.
        //=====================================================================
        if( l_daily_end_date == null)
        {
            //m_wos.println( "CP 15");
            l_today = new wds_dateobj( l_daily_start_date);
        }
        else if (l_daily_start_date == null)
        {
            //m_wos.println( "CP 16");
            l_today = new wds_dateobj( l_daily_end_date);
        }
        else
            throw new tc_exception( "** l_daily_start_date or l_daily_end_date are both null");
        //m_wos.println( "process job task: l_today: (" + a_job_task_id + ") :" + (l_today == null ? wds_form.f_null_option : l_today.dateTimeHrMin()));
        //m_wos.println( "CP 17");
        l_today.zeroTime();

        //=====================================================================
        // Both are today with no hours initially...
        //=====================================================================
        //m_wos.println( "CP 18");
        l_work_day_start = new wds_dateobj( l_today);
        //m_wos.println( "CP 19");
        l_work_day_end   = new wds_dateobj( l_today);
        //m_wos.println( "CP 20");
        //m_wos.println( "l_work_day_start        : " + l_work_day_start.dateTimeHrMin());
        //m_wos.println( "l_work_day_end          : " + l_work_day_end.dateTimeHrMin());

        //=====================================================================
        // Add the hours to determing the work day start and end times....
        //=====================================================================
        //m_wos.println( "CP 21");
        l_work_day_start.addHours( l_job_task.col( 0, 2).getInt()); // day_start_time
        //m_wos.println( "CP 22");
        m_wos.println( "Day starts                    : " + l_work_day_start.dateTimeHrMin());
        //m_wos.println( "CP 23");
        l_work_day_end.addHours( l_job_task.col( 0, 2).getInt()   // day_start_time
                               + l_job_task.col( 0, 3).getInt()); // hours_per_day
        //m_wos.println( "CP 24");
        m_wos.println( "Day Ends                      : " + l_work_day_end.dateTimeHrMin());

        //m_wos.println( "CP 25");
        String l_weekend_process_flag = l_job_task.col( 0, 5).getString(); // weekend_process_flag
        //m_wos.println( "CP 26");
        m_wos.println( "Weekend Process               : " + ( l_weekend_process_flag.equals( "Y")
                                                             ? "Yes"
                                                             : "No"));
        //m_wos.println( "CP 27");

        //=====================================================================
        // Make sure the data isn't bogus
        //=====================================================================
        //if( l_daily_end_date.lte( l_work_day_start))
        //    throw new tc_exception( "plan_end_date is not less then day_start_time");

        //m_wos.println( "CP 1");
        if( l_job_task.col( 0, 4).getInt() <= 0)
            throw new tc_exception( "process_hours needs to be a positive value");

        //m_wos.println( "calling eat_hours: l_daily_start_date: " + (l_daily_start_date == null ? wds_form.f_null_option : l_daily_start_date.dateTimeHrMin()));
        //m_wos.println( "calling eat_hours: l_daily_end_date  : " + (l_daily_end_date   == null ? wds_form.f_null_option : l_daily_end_date.dateTimeHrMin()));
        //m_wos.println( "calling eat_hours: l_work_day_start  : " + (l_work_day_start   == null ? wds_form.f_null_option : l_work_day_start.dateTimeHrMin()));
        //m_wos.println( "calling eat_hours: l_work_day_end    : " + (l_work_day_end     == null ? wds_form.f_null_option : l_work_day_end.dateTimeHrMin()));

        //=============================================================
        // Eat the hours for this task
        //=============================================================
        //m_wos.println( "CP 2");
        ro_date_pair l_task_boundry =
        eat_hours( l_job_task.col( 0, 4).getInt()
                 , l_work_day_start
                 , l_work_day_end
                 , l_daily_start_date
                 , l_daily_end_date
                 , l_weekend_process_flag);
        //m_wos.println( "CP 3");

        m_wos.println( "final boundry start time of task: " + l_task_boundry.start_date().dateTimeHrMin());
        m_wos.println( "final boundry end   time of task: " + l_task_boundry.end_date().dateTimeHrMin());

        m_wos.println ("PLAN STAT_DATE: " + l_job_task.col( 0, 8).getString());
        m_wos.println ("PLAN STAT_DATE: " + l_job_task.col( 0, 8).isNull());
        l_task_boundry.set_old_start_date( l_job_task.col( 0, 8).isNull()
                                         ? null
                                         : new wds_dateobj( l_job_task.col( 0, 8).getString(), true));
        l_task_boundry.set_old_end_date( l_job_task.col( 0, 1).isNull()
                                         ? null
                                         : new wds_dateobj( l_job_task.col( 0, 1).getString(), true));


        l_task_boundry.give_context( a_job_task_id
                                   , a_daily_start_date
                                   , (    (a_daily_start_date == null)
                                       && (a_daily_end_date == null))
                                     ? new wds_dateobj( l_job_task.col( 0, 1).getString(), true)
                                     : a_daily_end_date
                                   );
        //l_task_boundry.dump( "Bottom of job task");
        return l_task_boundry;
    }

    public ro_date_pair eat_hours( long        a_iProcessHours
                                 , wds_dateobj a_work_day_start
                                 , wds_dateobj a_work_day_end
                                 , wds_dateobj a_daily_start_date
                                 , wds_dateobj a_daily_end_date
                                 , String      l_weekend_process_flag
                                 )
    throws SQLException
    , wds_stream_exception
    , tc_exception
    {
        //m_wos.println( "CP 1");
        if( (a_daily_start_date == null) && (a_daily_end_date == null))
            throw new tc_exception( "test_calculations::eat_hours: Cannot have plans start and end dates both null");

        if( (a_daily_start_date != null) && (a_daily_end_date != null))
            throw new tc_exception( "test_calculations::eat_hours: Cannot have both plans start and end dates both not null");

        //m_wos.println( "CP 2");
        //=============================================================
        // This is the grand poobah of dates: l_daily_end_date.
        //=============================================================
        //m_wos.println( "CP 3");
        long l_iProcessHoursUsed     = 0;
        //m_wos.println( "CP 4");
        long l_iProcessHours         = a_iProcessHours;
        //m_wos.println( "CP 5");

        wds_dateobj l_work_day_start   = new wds_dateobj( a_work_day_start);
        //m_wos.println( "CP 6");
        wds_dateobj l_work_day_end     = new wds_dateobj( a_work_day_end);
        //m_wos.println( "CP 7");

        wds_dateobj l_daily_end_date   = a_daily_end_date   == null
                                         ? new wds_dateobj ()
                                         : new wds_dateobj( a_daily_end_date);
        //m_wos.println( "CP 8");
        wds_dateobj l_daily_start_date = a_daily_start_date == null
                                         ? new wds_dateobj ()
                                         : new wds_dateobj( a_daily_start_date);
        //m_wos.println( "CP 9");

        //m_wos.println( "CP 10");
        if( a_daily_end_date != null)
        {
            // Do some checks...
        //m_wos.println( "CP 11");
            if( l_work_day_end.lt( l_daily_end_date))
            {
        //m_wos.println( "CP 12");
                l_daily_end_date.set( l_work_day_end);
                m_wos.println( " ** Adjusting daily end time: " + l_daily_end_date.dateTimeHrMin());
            }
            l_daily_start_date.set( l_work_day_start);
        }
        else if (a_daily_start_date != null)
        {
            // Do some checks
            //m_wos.println( "CP 13");
            if( l_daily_start_date.lt( l_work_day_start))
            {
                //m_wos.println( "CP 14");
                l_daily_start_date.set( l_work_day_start);
                m_wos.println( " ** Adjusting daily start time: " + l_daily_start_date.dateTimeHrMin());
            }
            l_daily_end_date.set( l_work_day_end);
        }
        else
            throw new tc_exception ("eat_hours: Either a_daily_start_date or a_daily_end_date must be null");
        //m_wos.println( "CP 15");

        //m_wos.println( "before: l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        //m_wos.println( "before: l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());
        //m_wos.println( "before: l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        //m_wos.println( "before: l_work_day_end    : " + l_work_day_end.dateTimeHrMin());

        if (    (a_daily_start_date != null)
             && (a_daily_start_date.gte( l_work_day_end)))
        {
            m_wos.println( "Adjusting Start Date to next available time");
            inc_work_days( a_daily_start_date
                         , l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag);
        }
        else if (    (a_daily_end_date != null)
                  && (a_daily_end_date.lte( l_work_day_start)))
        {
            m_wos.println( "Adjusting End Date to previous available time");
            inc_work_days( a_daily_start_date
                         , l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag);
        }

        //m_wos.println( "after: l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        //m_wos.println( "after: l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());
        //m_wos.println( "after: l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        //m_wos.println( "after: l_work_day_end    : " + l_work_day_end.dateTimeHrMin());

        if( !l_daily_start_date.lt( l_daily_end_date))
            throw new tc_exception ("Daily start time is not less then Daily End Time");

        //m_wos.println( "CP 16");
        int l_iMaxLoops = 5000;
        while(    (l_iProcessHoursUsed < l_iProcessHours)
               && (--l_iMaxLoops > 0))
        {
            m_wos.print( "work times: start: " + l_daily_start_date.dateTimeHrMin()
                            + " end: " + l_daily_end_date.dateTimeHrMin()
                            );
            long l_iSpanMilliseconds = l_daily_end_date.milliseconds() - l_daily_start_date.milliseconds();
            //m_wos.println( "debug: time to use: " + l_iSpanMilliseconds);
            l_iSpanMilliseconds = l_iSpanMilliseconds / 3600000;
            //m_wos.println( "debug: hours to use: " + l_iSpanMilliseconds);
            l_iProcessHoursUsed += l_iSpanMilliseconds;

            if( l_iProcessHoursUsed < l_iProcessHours)
                inc_work_days( a_daily_start_date
                             , l_work_day_start
                             , l_work_day_end
                             , l_daily_start_date
                             , l_daily_end_date
                             , l_weekend_process_flag);

            //{
            //    l_work_day_start.addDays( a_daily_start_date == null ? -1 : 1);
            //    l_work_day_end.addDays(   a_daily_start_date == null ? -1 : 1);
            //
            //    l_daily_start_date.set( l_work_day_start);
            //    l_daily_end_date.set( l_work_day_end);
            //
            //    //m_wos.println( "debug: dec new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
            //
            //    boolean l_bProcessLoop = l_weekend_process_flag.equals( "N");
            //    while( l_bProcessLoop)
            //    {
            //        String l_chk_sql = "select count(*) "
            //                         + "from weekends_holidays "
            //                         + "where date$ = to_date( '" + l_work_day_start.dateStr() + "', 'mm/dd/rrrr')";
            //        //m_wos.println( l_chk_sql);
            //        wds_query l_wh_check = new wds_query( m_exec.select( l_chk_sql));
            //        if( l_wh_check.num_rows() != 1)
            //            m_wos.println( "** UNEXPECTED: Could not get exactly one weekend holiday check:");
            //        //m_wos.println( l_chk_sql + " returns " + l_wh_check.col( 0, 0).getInt());
            //        if( l_wh_check.col( 0, 0).getInt() > 0)
            //        {
            //            l_work_day_start.addDays(   a_daily_start_date == null ? -1 : 1);
            //            l_work_day_end.addDays(     a_daily_start_date == null ? -1 : 1);
            //            l_daily_start_date.addDays( a_daily_start_date == null ? -1 : 1);
            //            l_daily_end_date.addDays(   a_daily_start_date == null ? -1 : 1);
            //            //m_wos.println( "debug: skipping wknd: new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
            //        }
            //        else
            //            l_bProcessLoop = false;
            //    }
            //}
            else if( l_iProcessHoursUsed > l_iProcessHours)
            {
                m_wos.println( " hrs: " + l_iProcessHours
                                  + " used: " + l_iProcessHoursUsed
                                  );
                //m_wos.println( "Adjusting the date 2 hrs: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
                if( a_daily_start_date == null)
                    l_daily_start_date.addHours( (int)(l_iProcessHoursUsed - l_iProcessHours));
                else if( a_daily_end_date == null)
                    l_daily_end_date.addHours(   (int)(l_iProcessHours - l_iProcessHoursUsed));
                else
                    throw new tc_exception( "When adjusting, either a_daily_start_date or a_daily_end_date is null");
                l_iProcessHoursUsed -= (l_iProcessHoursUsed - l_iProcessHours);
                //m_wos.println( "final start task time: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
                m_wos.print( "work times: adjst: " + l_daily_start_date.dateTimeHrMin()
                                + " end: " + l_daily_end_date.dateTimeHrMin()
                                );
            }
            m_wos.println( " hrs: " + l_iProcessHours
                              + " used: " + l_iProcessHoursUsed
                              );
        }

        //m_wos.println( "debug: time to use: "
        //                  + l_iProcessHoursUsed
        //                  + ": " + l_iProcessHours + "\n"
        //                  + "curr_date : " + l_work_day.dateTimeHrMin()       + ":" + l_work_day.dayOfWeek()       + "\n"
        //                  + "start_date: " + l_work_day_start.dateTimeHrMin() + ":" + l_work_day_start.dayOfWeek() + "\n"
        //                  + "end_date  : " + l_work_day_end.dateTimeHrMin()   + ":" + l_work_day_end.dayOfWeek()
        //                  );

        return new ro_date_pair ( a_daily_start_date != null ? a_daily_start_date : l_daily_start_date
                                , a_daily_end_date   != null ? a_daily_end_date   : l_daily_end_date);
    }

    public int calculate_post_hours( int         a_start_hour
                                   , int         a_hours_in_day
                                   , wds_dateobj a_start_date
                                   , wds_dateobj a_end_date
                                   , String      l_weekend_process_flag
                                   )
    throws SQLException
    , wds_stream_exception
    , tc_exception
    {
        boolean l_bDebug = false;
        if( l_bDebug) m_wos.println( "a_start_hour   : " + a_start_hour);
        if( l_bDebug) m_wos.println( "a_hours_in_day : " + a_hours_in_day);
        if( l_bDebug) m_wos.println( "a_start_date   : " + a_start_date.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "a_end_date     : " + a_end_date.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "CP 1");
        if(    (a_start_date     == null)
            || (a_end_date       == null))
            throw new tc_exception( "test_calculations::calculate_post_hours: All dates must not be null");

        if(    (a_start_hour <= 0)
            || (a_hours_in_day <= 0))
            throw new tc_exception( "test_calculations::calculate_post_hours: a_start_hour and a_hours_in_day cannot be zero or less");

        wds_dateobj l_work_day_start = new wds_dateobj (a_start_date);
        wds_dateobj l_work_day_end   = new wds_dateobj (a_start_date);

        l_work_day_start.zeroTime();
        l_work_day_end.zeroTime();

        l_work_day_start.addHours( a_start_hour);
        l_work_day_end.addHours(   a_start_hour + a_hours_in_day);

        if( l_bDebug) m_wos.println( "l_work_day_start: " + l_work_day_start.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_work_day_end  : " + l_work_day_end.dateTimeHrMin());

        //=============================================================
        // This is the grand poobah of dates: l_daily_end_date.
        //=============================================================
        if( l_bDebug) m_wos.println( "CP 3");
        long l_iProcessHours  = 0;

        wds_dateobj l_daily_start_date = new wds_dateobj (a_start_date);
        wds_dateobj l_daily_end_date   = new wds_dateobj (l_work_day_end);
        if( a_end_date.lt( l_work_day_end))
            l_daily_end_date = new wds_dateobj( a_end_date);

        if( l_bDebug) m_wos.println( "CP 11");
        if( l_bDebug) m_wos.println( "l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_work_day_end    : " + l_work_day_end.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());

        if(    (l_daily_start_date.gte( l_work_day_end))
            || (l_daily_end_date.lte( l_work_day_start)))
        {
            if( l_bDebug) m_wos.println( "CP: 101");
            inc_work_days( l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag
                         , a_end_date);
        }

        if( l_bDebug) m_wos.println( "CP 12");
        if( l_bDebug) m_wos.println( "l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_work_day_end    : " + l_work_day_end.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        if( l_bDebug) m_wos.println( "l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());

        if( l_bDebug) m_wos.println( "CP 16");
        int l_iMaxLoops = 5000;
        long l_iProcessHoursUsed = 0;

        while( --l_iMaxLoops > 0)
        {
            if( l_daily_start_date.gt( a_end_date))
            {
                if( l_bDebug) m_wos.println( "tcond: " + l_daily_start_date.dateStr() + " and " + a_end_date.dateStr());
                break;
            }

            if( l_bDebug) m_wos.println( "work hours: start: " + l_daily_start_date.dateTimeHrMin()
                         + " end: "              + l_daily_end_date.dateTimeHrMin()
                         );
            long l_iSpanMilliseconds = l_daily_end_date.milliseconds() - l_daily_start_date.milliseconds();
            l_iSpanMilliseconds = l_iSpanMilliseconds / 3600000;
            l_iProcessHoursUsed += l_iSpanMilliseconds;

            if( l_bDebug) m_wos.println( "CP: 101");
            inc_work_days( l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag
                         , a_end_date // Just has to be non null (to add days...)
                         );

            if( l_bDebug) m_wos.println( " hrs: " + l_iProcessHours
                              + " used: " + l_iProcessHoursUsed
                              );

            //if( l_daily_start_date.gt( l_next_day))
            //    throw new tc_exception( "calculate_post_hours: l_daily_start_date ("
            //                          + l_daily_start_date
            //                          + ") should never exceed a_end_date ("
            //                          + a_end_date
            //                          + ")");

            if( l_bDebug) m_wos.println( "l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
            if( l_bDebug) m_wos.println( "a_end_date        : " + a_end_date.dateTimeHrMin());
        }

        return (int)l_iProcessHoursUsed;
    }

    public void inc_work_days( wds_dateobj a_daily_start_date
                             , wds_dateobj l_work_day_start
                             , wds_dateobj l_work_day_end
                             , wds_dateobj l_daily_start_date
                             , wds_dateobj l_daily_end_date
                             , String      l_weekend_process_flag)
                             throws SQLException
                             , wds_stream_exception
    {
        l_work_day_start.addDays( a_daily_start_date == null ? -1 : 1);
        l_work_day_end.addDays(   a_daily_start_date == null ? -1 : 1);

        l_daily_start_date.set( l_work_day_start);
        l_daily_end_date.set( l_work_day_end);

        //m_wos.println( "debug: dec new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());

        boolean l_bProcessLoop = l_weekend_process_flag.equals( "N");
        while( l_bProcessLoop)
        {
            String l_chk_sql = "select count(*) "
                             + "from weekends_holidays "
                             + "where date$ = to_date( '" + l_work_day_start.dateStr() + "', 'mm/dd/rrrr')";
            //m_wos.println( l_chk_sql);
            wds_query l_wh_check = m_exec.select( l_chk_sql);
            if( l_wh_check.num_rows() != 1)
                m_wos.println( "** UNEXPECTED: Could not get exactly one weekend holiday check:");
            //m_wos.println( l_chk_sql + " returns " + l_wh_check.col( 0, 0).getInt());
            if( l_wh_check.col( 0, 0).getInt() > 0)
            {
                l_work_day_start.addDays(   a_daily_start_date == null ? -1 : 1);
                l_work_day_end.addDays(     a_daily_start_date == null ? -1 : 1);
                l_daily_start_date.addDays( a_daily_start_date == null ? -1 : 1);
                l_daily_end_date.addDays(   a_daily_start_date == null ? -1 : 1);
                //m_wos.println( "debug: skipping wknd: new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
            }
            else
                l_bProcessLoop = false;
        }
    }

    public void inc_work_days( wds_dateobj l_work_day_start
                             , wds_dateobj l_work_day_end
                             , wds_dateobj l_daily_start_date
                             , wds_dateobj l_daily_end_date
                             , String      l_weekend_process_flag
                             , wds_dateobj a_end_date)
                             throws SQLException
                             , wds_stream_exception
    {
        inc_work_days( l_work_day_start
                     , l_work_day_start
                     , l_work_day_end
                     , l_daily_start_date
                     , l_daily_end_date
                     , l_weekend_process_flag);
        //m_wos.println( " inc_work_days (2): " + l_daily_end_date.dateTimeHrMin() + " : " + a_end_date.dateTimeHrMin());
        if( l_daily_end_date.gt( a_end_date))
        {
            l_daily_end_date.set( a_end_date);
            //m_wos.println( "\n  resent l_daily_end_date: " + l_daily_end_date.dateTimeHrMin());
        }
    }


    public void recursive_process_job_gap( int         a_job_task_id
                                         , int         a_from_job_task_id
                                         , boolean     a_bFromParent
                                         )
    throws SQLException
    , tc_exception
    , wds_stream_exception
    {
        boolean l_bDebug = false;
        if( l_bDebug) m_wos.println( "CP 1");
        String l_edge_str = a_from_job_task_id
                          + "|"
                          + a_job_task_id
                          ;
        String l_redge_str = a_job_task_id
                           + "|"
                           + a_from_job_task_id
                           ;
        //String l_edge_str = (a_bFromParent ? a_from_job_task_id : a_job_task_id)
        //                  + "|"
        //                  + (a_bFromParent ? a_job_task_id : a_from_job_task_id)
        //                  ;
        if( l_bDebug) m_wos.println( "CP 2");
        if( m_edgeHash.containsKey( l_edge_str))
        {
        if( l_bDebug) m_wos.println( "CP 3");
            if( l_bDebug) m_wos.println( "------------- ALREADY PROCESSED (" + l_edge_str + ")-----------------");
            return;
        }

        if( l_bDebug) m_wos.println( "CP 4");
        if( a_from_job_task_id == 0)
        {
            m_wos.println( "First node entry, not an edge...");
        }
        else
        {
        if( l_bDebug) m_wos.println( "CP 5");
            wds_query l_times = m_exec.select( "select a.plan_start_date "
                                             + ", a.plan_end_date "
                                             + ", a.name "
                                             + ", b.plan_start_date "
                                             + ", b.plan_end_date "
                                             + ", b.name "
                                             + ", (select count(*) "
                                                + "from cale_job_task_dependents "
                                                + "where parent_job_task_id = " + a_job_task_id + " "
                                                + "and child_job_task_id = " + a_from_job_task_id + ") "
                                             + ", (select count(*) "
                                                + "from cale_job_task_dependents "
                                                + "where child_job_task_id = " + a_job_task_id + " "
                                                + "and parent_job_task_id = " + a_from_job_task_id + ") "
                                             + "from cale_job_tasks a "
                                             + ", cale_job_tasks b "
                                             + "where a.job_task_id = " + a_job_task_id + " "
                                             + "and b.job_task_id = " + a_from_job_task_id);
        if( l_bDebug) m_wos.println( "CP 6:" + l_times.num_cols());
            if( l_times.num_rows() != 1)
                throw new tc_exception( "Could not find edge " + a_job_task_id + " and " + a_from_job_task_id);

        if( l_bDebug) m_wos.println( "CP 7");
            boolean l_bParent = false;
            if( l_times.col( 0, 6).getInt() == 1)  // parent_job_task_id = a_job_task_id and child_job_task_id = a_from_job_task_id

            {
        if( l_bDebug) m_wos.println( "CP 8");
                if( l_bDebug) m_wos.println( "This (" + a_job_task_id + ") is the parent node of the child from node: (" + a_from_job_task_id + ")");
                l_bParent = true;
            }
            else if (l_times.col( 0, 7).getInt() == 1) // child_job_task_id = a_job_task_id and parent_job_task_id = a_from_job_task_id
            {
        if( l_bDebug) m_wos.println( "CP 9");
                if( l_bDebug) m_wos.println( "This (" + a_job_task_id + ") is the child node of the parent from node: (" + a_from_job_task_id + ")");
            }
            else
                throw new tc_exception ("Cant identify edge as parent or child.");

        if( l_bDebug) m_wos.println( "CP 10");
            wds_dateobj l_parent_plan_start_date = new wds_dateobj( l_times.col( 0, l_bParent ? 0 : 3).getString(), true);
            wds_dateobj l_parent_plan_end_date   = new wds_dateobj( l_times.col( 0, l_bParent ? 1 : 4).getString(), true);
            wds_dateobj l_child_plan_start_date  = new wds_dateobj( l_times.col( 0, l_bParent ? 3 : 0).getString(), true);
            wds_dateobj l_child_plan_end_date    = new wds_dateobj( l_times.col( 0, l_bParent ? 4 : 1).getString(), true);

            if( l_bDebug) m_wos.println( "Comparing times: psd: " + l_parent_plan_start_date.dateTimeHrMin()
                                              + " ped: " + l_parent_plan_end_date.dateTimeHrMin()
                                              + " csd: " + l_child_plan_start_date.dateTimeHrMin()
                                              + " ced: " + l_child_plan_end_date.dateTimeHrMin());
            long l_lTimeSpan = l_child_plan_start_date.milliseconds()
                             - l_parent_plan_end_date.milliseconds()
                             ;

        if( l_bDebug) m_wos.println( "CP 11");
            if( l_lTimeSpan == 0)
            {
                m_wos.println( "Gap for (P:" + l_times.col( 0, l_bParent ? 2 : 5).getString() + "["
                                   + (l_bParent ? a_job_task_id : a_from_job_task_id)
                                   + "]) -> (C:" + l_times.col( 0, l_bParent ? 5 : 2).getString() + "["
                                   + (l_bParent ? a_from_job_task_id : a_job_task_id)
                                   + "]) is: 0"
                                   );
                //if( !m_edgeHash.containsKey( l_redge_str))
                    m_edgeHash.put( l_edge_str, "0");
            }
            else
            {
                time_span l_ts = new time_span (l_lTimeSpan);

                ////m_wos.println( "CP 12:ts " + l_lTimeSpan);
                //long l_lMilliseconds = l_lTimeSpan % 1000;
                ////m_wos.println( "CP 12a:ms " + l_lMilliseconds);
                //l_lTimeSpan         -= l_lMilliseconds;
                ////m_wos.println( "CP 12b:ts " + l_lTimeSpan);
                //// Now, only the number of seconds
                //long l_lSeconds      = l_lTimeSpan / 1000;
                ////m_wos.println( "CP 12c:s " + l_lSeconds);
                //long l_lMinutes      = l_lTimeSpan / (1000 * 60);
                ////m_wos.println( "CP 12d:m " + l_lMinutes);
                //l_lSeconds          -= l_lMinutes * (1000 * 60);
                ////m_wos.println( "CP 12e:s " + l_lSeconds);
                //long l_lHours        = l_lTimeSpan / (1000 * 60 * 60);
                ////m_wos.println( "CP 12f:h " + l_lHours);
                //l_lMinutes          -= l_lHours * (1000 * 60 * 60);
                ////m_wos.println( "CP 12g:m " + l_lMinutes);
                //long l_lDays         = l_lHours / 24;
                ////m_wos.println( "CP 12h:d " + l_lDays);
                //l_lHours            -= l_lDays * 24;
                //
                ////m_wos.println( "CP 13");
                //String l_tspan_str = ( l_bNegativeTime
                //                     ? "-"
                //                     : "")
                //                   + ( l_lDays > 0
                //                     ? l_lDays + "d "
                //                     : "")
                //                   + ( l_lHours > 0
                //                     ? l_lHours + "h "
                //                     : "")
                //                   + ( l_lMinutes > 0
                //                     ? l_lMinutes + "m "
                //                     : "")
                //                   + ( l_lSeconds > 0
                //                     ? l_lSeconds + "s "
                //                     : "")
                //                   + ( l_lMilliseconds > 0
                //                     ? l_lMilliseconds + "ms"
                //                     : "")
                //                   ;
        //m_wos.println( "CP 14");
                m_wos.println( "Gap for (P:" + l_times.col( 0, l_bParent ? 2 : 5).getString() + "["
                                   + (l_bParent ? a_job_task_id : a_from_job_task_id)
                                   + "]) -> (C:" + l_times.col( 0, l_bParent ? 5 : 2).getString() + "["
                                   + (l_bParent ? a_from_job_task_id : a_job_task_id)
                                   + "]) is: "
                                   + l_ts.str());
        //m_wos.println( "CP 15");
                //if( !m_edgeHash.containsKey( l_redge_str))
                    m_edgeHash.put( l_edge_str, "" + l_lTimeSpan);
            }
        //m_wos.println( "CP 16");
        }

        //=====================================================================
        // Go Forward in Calculations...
        //
        // to check the Children, you have to pass in the end of the processes
        // task as the start of the
        //=====================================================================
        String l_sql = "select child_job_task_id "
                     + "from cale_job_task_dependents "
                     + "where parent_job_task_id = " + a_job_task_id;
        if( l_bDebug) m_wos.println( "recursive_process_job_task: l_sql : " + l_sql);

        if( l_bDebug) m_wos.println( "----------------------- Check Job Task Children -------------------------------");
        if( l_bDebug) m_wos.println( "CP X0");
        wds_query l_child_tasks = m_exec.select( l_sql);
        if( l_bDebug) m_wos.println( "CP X1");
        for( int i = 0; i < l_child_tasks.num_rows(); ++i)
        {
            if( l_bDebug) m_wos.println( "CP X2");
            int l_job_task_id = l_child_tasks.col( i, 0).getInt();
            if( l_bDebug) m_wos.println( "CP X3");
            if( a_from_job_task_id != l_job_task_id)
            {
                if( l_bDebug) m_wos.println( "gap recursing");
                 recursive_process_job_gap( l_job_task_id
                                          , a_job_task_id
                                          , true
                                          );
                if( l_bDebug) m_wos.println( "gap recursed");
            }
            else
            if( l_bDebug) m_wos.println( " ** (C) NOT CALLING JOB NODE " + a_from_job_task_id + ", thats where I came from!");
        }

        //=====================================================================
        // Go Backwards in Calculations...
        //=====================================================================
        l_sql = "select parent_job_task_id "
              + "from cale_job_task_dependents "
              + "where child_job_task_id = " + a_job_task_id;

        if( l_bDebug) m_wos.println( "----------------------- Check Job Task Parents -------------------------------");
        wds_query l_parent_tasks = m_exec.select( l_sql);
        for( int i = 0; i < l_parent_tasks.num_rows(); ++i)
        {
            int l_job_task_id = l_parent_tasks.col( i, 0).getInt();
            if( a_from_job_task_id != l_job_task_id)
            {
                if( l_bDebug) m_wos.println( "gap recursing");
                    recursive_process_job_gap( l_job_task_id
                                             , a_job_task_id
                                             , false
                                             );
                if( l_bDebug) m_wos.println( "gap recursed");
            }
            else
            if( l_bDebug) m_wos.println( " ** (P) NOT CALLING JOB NODE " + a_from_job_task_id + ", thats where I came from!");
        }
    }

    //static public void main( String[] a_args)
    //{
    //    m_wos.println( "Checkpoint 1");
    //    try
    //    {
    //        //m_wos.println( "Checkpoint 2");
    //        //wds_properties_interface l_properties = null;
    //        //m_wos.println( "Checkpoint 3");
    //        //l_properties = new wds_xml_properties( "/home/denglish/Source/webapps/mdengine/WEB-INF/properties.xml");
    //        //m_wos.println( "Checkpoint 4");
    //        //wds_logging.set_properties( l_properties);
    //        //m_wos.println( "Checkpoint 5");
    //        //
    //        ////wds_xml_properties.initialize( "/home/denglish/Source/webapps/mdengine/WEB-INF/properties.xml");
    //        //test_calculations l_calc = new test_calculations ();
    //
    //        // Daves new example: X2
    //
    //        //l_calc.calculate_times( 113);
    //        //l_calc.calculate_times( 113);
    //        //l_calc.edge_analysis( 101);
    //
    //        //l_calc = new test_calculations ();
    //        //// Nicks, joining Development Analysis and Send Materials
    //        //l_calc.calculate_times( 113);
    //
    //        //l_calc = new test_calculations ();
    //        //// Nicks, joining Development Analysis and Send Materials
    //        //l_calc.calculate_times( 109);
    //        //
    //        //l_calc = new test_calculations ();
    //        //// Mine DB Review and Web Development
    //        //l_calc.calculate_times( 110);
    //        //
    //        //l_calc = new test_calculations ();
    //        //// Mine, Nither Joined
    //        //l_calc.calculate_times( 106);
    //
    //        //l_calc.calculate_post_hours( 8
    //        //                           , 8
    //        //                           , new wds_dateobj ("2005-6-13 16:00:00.0", true)
    //        //                           , new wds_dateobj ("2005-6-22 11:00:00.0", true)
    //        //                           , "N");
    //
    //        //wds_dateobj l_start_date = new wds_dateobj ("2005-6-22 11:00:00.0", true);
    //        //m_wos.println( "+------------------------------------------------------------------");
    //        //m_wos.println( "| Node 164 " + l_start_date.dateTimeHrMin());
    //        //m_wos.println( "+------------------------------------------------------------------");
    //        //l_calc.recursive_process_job_task( 164
    //        //                                 , null
    //        //                                 , l_start_date
    //        //                                 );
    //        //
    //        //l_calc.clear();
    //        //m_wos.println( "+------------------------------------------------------------------");
    //        //m_wos.println( "| Node 160 " + l_start_date.dateTimeHrMin());
    //        //m_wos.println( "+------------------------------------------------------------------");
    //        //l_calc.recursive_process_job_task( 160
    //        //                                 , null
    //        //                                 , l_start_date
    //        //                                 , 0
    //        //                                 , true
    //        //                                 );
    //        //
    //        //l_calc.clear();
    //        //m_wos.println( "+------------------------------------------------------------------");
    //        //m_wos.println( "| Node 159 " + l_start_date.dateTimeHrMin());
    //        //m_wos.println( "+------------------------------------------------------------------");
    //        //l_calc.recursive_process_job_task( 159
    //        //                                 , null
    //        //                                 , l_start_date
    //        //                                 );
    //    }
    //    catch( tc_exception e)
    //    {
    //        m_wos.println( "+---------------------------------------------------------------");
    //        m_wos.println( "|");
    //        m_wos.println( "| Unexpected Termination:");
    //        m_wos.println( "|");
    //        m_wos.println( "| " + e.getMessage());
    //        e.printStackTrace( m_wos);
    //        m_wos.println( "+---------------------------------------------------------------");
    //    }
    //    catch( Exception e)
    //    {
    //        e.printStackTrace( m_wos);
    //    }
    //}
    //
    //public void clear()
    //{ m_hash.clear(); }

    private wds_oracle_sql m_exec              = null;
    private int            m_anchor_task       = 0;
    private Vector         m_child_recursions  = new Vector ();
    private Vector         m_parent_recursions = new Vector ();
    private Hashtable      m_edgeHash          = new Hashtable();
    private boolean        m_bTraverseChildren = true;
    private wds_stream     m_wos               = null;
    private wds_oracle_sp  m_sp1               = null;
}
