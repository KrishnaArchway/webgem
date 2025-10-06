import java.io.*;
import java.util.*;
import java.sql.*;
import com.wds.utils.*;


public class test_calculations
{
    private int m_cale_job_id = 0;

    public class tc_exception extends Exception
    {
        public tc_exception ( String a_msg)
        {
    	    super( a_msg);
        }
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

        public wds_dateobj task_start_date()
        {
            return m_old_start_date;
        }

        public wds_dateobj task_end_date()
        {
            return m_old_end_date;
        }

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
            System.out.println( "m_end_date   (b)  : " + (m_start_date      == null ? wds_form.f_null_option : m_start_date.dateTimeHrMin()));
        }

        private wds_dateobj m_start_date      = null;
        private wds_dateobj m_end_date        = null;

        private wds_dateobj m_old_start_date  = null;
        private wds_dateobj m_old_end_date    = null;

        private wds_dateobj m_plan_start_date = null;
        private wds_dateobj m_plan_end_date   = null;

        private int         m_job_task_id     = 0;
    }

    public class tc_pair extends Object
    {
        public tc_pair ()
        { }
        public void set( ro_date_pair a_dp)
        {
            set( a_dp.l_task_boundry.plan_start_date()
               , a_dp.l_task_boundry.plan_end_date());
        }
        public void set( wds_dateobj a_start_date
                       , wds_dateobj a_end_date)
        {
            if( m_bDateSet == true)
            {
                m_start_date.set( a_start_date);
                m_end_date.set(   a_end_date);
            }
            else
            {
                m_bDateSet   = true;
                m_start_date = new wds_dateobj( a_start_date);
                m_end_date   = new wds_dateobj( a_end_date);
            }
        }
        private m_bDatesSet  = false;
        private m_start_date = null; // new wds_dateobj ();
        private m_end_date   = null; // new wds_dateobj ();
    }

    public test_calculations ()
    throws SQLException
    {
    }

    public void calculate_times (int a_cale_job_id)
    throws SQLException
    , tc_exception
    , wds_stream_exception
    {
        wds_oracle_sp l_sp1 = new wds_oracle_sp ("gem_security_logon_pkg.setLoginId", 1);
        l_sp1.setString( "AOL_ADM");
        l_sp1.execute();

        m_exec = new wds_oracle_sql (l_sp1);

        m_cale_job_id = a_cale_job_id;
        String l_sql = "select cale_job_id"
                     + ", description"
                     + ", name"
                     + ", job_number_id"
                     + ", status_ind "
                     + "from cale_jobs "
                     + "where cale_job_id=" + m_cale_job_id;
        wds_query l_rs = new wds_query( m_exec.select( l_sql));

        if( l_rs.num_rows() != 1)
            throw new tc_exception ("Could not find exactly one job where cale_job_id = " + m_cale_job_id + "\n"
                                   + l_sql);

        //m_exec.execute( "update cale_job_tasks "
        //              + "set plan_end_date = null "
        //              + ", plan_start_date = null "
        //              + ", post_hours = 0 "
        //              + "where anchor_job_task_flag='N'");
        //
        //m_exec.execute( "update cale_job_tasks "
        //              + "set plan_start_date = null "
        //              + ", post_hours = 0 "
        //              + "where anchor_job_task_flag='Y'");

        System.out.println( "cale_job_id: " + l_rs.col( 0, 1).getString());
        l_sql = "select job_task_id "
              + ", plan_end_date "
              + ", day_start_time "
              + ", hours_per_day "
              + ", process_hours "
              + ", weekend_process_flag "
              + "from cale_job_tasks "
              + "where cale_job_id = " + m_cale_job_id + " "
              + "and anchor_job_task_flag='Y' "
              ;
        wds_query l_anchor_task = new wds_query( m_exec.select( l_sql));
        if( l_anchor_task.num_rows() != 1)
            throw new tc_exception ("Could not find exactly one anchor task for cale_job_id = " + m_cale_job_id + "\n"
                                   + l_sql);

        recursive_process_job_task( l_anchor_task.col( 0, 0).getInt(), null, null, 0, true);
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
        if( !m_hash.containsKey( "" + a_job_task_id))
            m_hash.put( "" + a_job_task_id, new tc_pair());

        if (a_job_task_id == m_anchor_task)
            System.out.println( "**** CANNOT RECALCULATE THE ANCHOR TASK");
        else
        {
            if( m_anchor_task == 0)
            {
                System.out.println( "**** SETTING THE ANCHOR TASK TO " + a_job_task_id);
                m_anchor_task = a_job_task_id;
            }

            System.out.println( "a_from_job_task_id            : " + a_from_job_task_id);
            System.out.println( "a_job_task_id                 : " + a_job_task_id);
            System.out.println( "a_bFromParent                 : " + a_bFromParent);
            if( (a_start_task != null) && (a_end_task != null))
                throw new tc_exception ("recursive_process_job_task cannot have both times set");

            System.out.println( "enter start time              : " + (a_start_task == null ? wds_form.f_null_option : a_start_task.dateTimeHrMin()));
            System.out.println( "enter end time                : " + (a_end_task   == null ? wds_form.f_null_option : a_end_task.dateTimeHrMin()));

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
                System.out.println( "Old Start Date is set.  Checking to see if we recalculate " + a_from_job_task_id + " -> " + a_job_task_id);
                l_bOKToProcess = false;
                if(    (a_bFromParent == true)
                    && (l_task_boundry.start_date().gt( l_task_boundry.old_start_date())))
                {
                    System.out.println( "Start date is less then old start date");
                    l_bOKToProcess = true;
                }
                else if(    (a_bFromParent == false)
                         && (l_task_boundry.start_date().lt( l_task_boundry.old_start_date())))
                {
                    System.out.println( "Start date is less then old start date");
                    l_bOKToProcess = true;
                }
                else
                {
                    System.out.println( "** NOT OK TO PROCESS " + a_from_job_task_id + " -> " + a_job_task_id);
                }
            }
            System.out.println( "OK To Process :" + l_bOKToProcess);
            if( l_bOKToProcess == true)
            {
                System.out.println( "------------ Saving Values from calculations... --------------");

                //m_exec.execute( "update cale_job_tasks "
                //              + "set plan_start_date = to_date( '" + l_task_boundry.plan_start_date().dateTimeHrMin() + "', 'mm/dd/rr hh24:mi') "
                //              + ", plan_end_date = to_date( '"     + l_task_boundry.plan_end_date().dateTimeHrMin()   + "', 'mm/dd/rr hh24:mi') "
                //              + "where job_task_id = " + a_job_task_id);
                tc_pair l_tc_pair = (tc_pair)m_hash.get( "" + a_job_task_id);
                l_tc_pair.set( l_task_boundry);

                wds_dateobj l_start_task = null;
                wds_dateobj l_end_task   = null;

                //=====================================================================
                // Go Forward in Calculations...
                //
                // to check the Children, you have to pass in the end of the processes
                // task as the start of the
                //=====================================================================
                l_start_task = new wds_dateobj (l_task_boundry.end_date());

                //System.out.println( "child start time: (" + a_job_task_id + ") :" + (l_start_task == null ? wds_form.f_null_option : l_start_task.dateTimeHrMin()));
                //System.out.println( "child end   time: (" + a_job_task_id + ") :" + (l_end_task   == null ? wds_form.f_null_option : l_end_task.dateTimeHrMin()));


                String l_sql = "select child_job_task_id "
                             + "from cale_job_task_dependents "
                             + "where parent_job_task_id = " + a_job_task_id;
                //System.out.println( "recursive_process_job_task: l_sql : " + l_sql);

                System.out.println( "----------------------- Check Job Task Children -------------------------------");
                wds_query l_child_tasks = new wds_query( m_exec.select( l_sql));
                for( int i = 0; i < l_child_tasks.num_rows(); ++i)
                {
                    int l_job_task_id = l_child_tasks.col( i, 0).getInt();
                    if( a_from_job_task_id != l_job_task_id)
                    {
                        System.out.println( "recursing : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                          + ( l_start_task == null
                                            ? "end_task "
                                            : "start_task ")
                                          + ( l_start_task == null
                                            ? l_end_task.dateTimeHrMin()
                                            : l_start_task.dateTimeHrMin())
                                          );
                        m_child_recursions.add( m_child_recursions.size(), (Object)(new Integer (a_job_task_id)));
                        System.out.println( "rcsize: " + m_child_recursions.size());
                        recursive_process_job_task( l_job_task_id
                                                  , l_start_task
                                                  , l_end_task
                                                  , a_job_task_id
                                                  , true
                                                  );
                        m_child_recursions.removeElementAt( m_child_recursions.size() - 1);
                        System.out.println( "recursed  : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                          + ( l_start_task == null
                                            ? "end_task "
                                            : "start_task ")
                                          + ( l_start_task == null
                                            ? l_end_task.dateTimeHrMin()
                                            : l_start_task.dateTimeHrMin())
                                          );
                    }
                    else
                    System.out.println( " ** (C) NOT CALLING JOB NODE " + a_from_job_task_id + ", thats where I came from!");
                }

                //=====================================================================
                // Go Backwards in Calculations...
                //=====================================================================
                l_end_task   = new wds_dateobj (l_task_boundry.start_date());
                l_start_task = null;

                //System.out.println( "parent start time: (" + a_job_task_id + ") :" + (l_start_task == null ? wds_form.f_null_option : l_start_task.dateTimeHrMin()));
                //System.out.println( "parent end   time: (" + a_job_task_id + ") :" + (l_end_task   == null ? wds_form.f_null_option : l_end_task.dateTimeHrMin()));

                l_sql = "select parent_job_task_id "
                      + "from cale_job_task_dependents "
                      + "where child_job_task_id = " + a_job_task_id;
                //System.out.println( "recursive_process_job_task: l_sql : " + l_sql);

                System.out.println( "----------------------- Check Job Task Parents -------------------------------");
                wds_query l_parent_tasks = new wds_query( m_exec.select( l_sql));
                for( int i = 0; i < l_parent_tasks.num_rows(); ++i)
                {
                    int l_job_task_id = l_parent_tasks.col( i, 0).getInt();
                    if( a_from_job_task_id != l_job_task_id)
                    {
                        System.out.println( "recursing : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                          + ( l_start_task == null
                                            ? "end_task "
                                            : "start_task ")
                                          + ( l_start_task == null
                                            ? l_end_task.dateTimeHrMin()
                                            : l_start_task.dateTimeHrMin())
                                          );
                        m_parent_recursions.add( m_parent_recursions.size(), new Integer (a_job_task_id));
                        System.out.println( "rpsize: " + m_child_recursions.size());
                        recursive_process_job_task( l_job_task_id
                                                  , l_start_task
                                                  , l_end_task
                                                  , a_job_task_id
                                                  , false
                                                  );
                        m_parent_recursions.removeElementAt( m_parent_recursions.size() - 1);
                        System.out.println( "recursed  : (" + m_child_recursions.size() + "+" + m_parent_recursions.size() + ":" + l_job_task_id + ") :"
                                          + ( l_start_task == null
                                            ? "end_task "
                                            : "start_task ")
                                          + ( l_start_task == null
                                            ? l_end_task.dateTimeHrMin()
                                            : l_start_task.dateTimeHrMin())
                                          );
                    }
                    else
                    System.out.println( " ** (P) NOT CALLING JOB NODE " + a_from_job_task_id + ", thats where I came from!");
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
        //System.out.println( "process_job_task: a_daily_start_date: (" + a_job_task_id + ") :" + (a_daily_start_date == null ? wds_form.f_null_option : a_daily_start_date.dateTimeHrMin()));
        //System.out.println( "process_job_task: a_daily_end_date  : (" + a_job_task_id + ") :" + (a_daily_end_date == null   ? wds_form.f_null_option : a_daily_end_date.dateTimeHrMin()));

        String l_sql = "select job_task_id "      // 00
              + ", plan_end_date "                // 01
              + ", day_start_time "               // 02
              + ", hours_per_day "                // 03
              + ", (process_hours + lead_hours) " // 04
              + ", weekend_process_flag "         // 05
              + ", description "                  // 06
              + ", hours_per_day "                // 07
              + ", plan_start_date "              // 08
              + ", post_hours "                   // 09
              + "from cale_job_tasks "
              + "where job_task_id = " + a_job_task_id + " "
              ;
        wds_query l_job_task = new wds_query( m_exec.select( l_sql));
        if( l_job_task.num_rows() != 1)
            throw new tc_exception( "Could not get task for job_task_id = " + a_job_task_id + "\n"
                                  + l_sql);

        System.out.println( "Job Task job_task_id          : " + l_job_task.col( 0, 0).getString());
        System.out.println( "Job Task Description          : " + l_job_task.col( 0, 6).getString());
        System.out.println( "Process Hours                 : " + l_job_task.col( 0, 4).getString());
        System.out.println( "Hours Per Day                 : " + l_job_task.col( 0, 7).getString());
        System.out.println( "Day Start Time                : " + l_job_task.col( 0, 2).getString());
        //System.out.println( "Job Task plan_end_date (str) : " + l_job_task.col( 0, 1).getString());
        //System.out.println( "CP 1");
        wds_dateobj l_daily_end_date   = null;
        //System.out.println( "CP 2");
        wds_dateobj l_daily_start_date = null;
        //System.out.println( "CP 3");
        if(    (a_daily_end_date == null)
            && (a_daily_start_date == null))
        {
        //System.out.println( "CP 4");
            //=================================================================
            // If both parameters are passed, then then this is the anchor task.
            // use plan_end_date as the ending time of the task worked today.
            //=================================================================
            l_daily_end_date = new wds_dateobj( l_job_task.col( 0, 1).getString(), true); // plan_end_date
        //System.out.println( "CP 5");
            System.out.println( "Job Task Boundry End (A)      : " + l_daily_end_date.dateTimeHrMin());
        //System.out.println( "CP 6");
        }
        else if( a_daily_start_date == null)
        {
        //System.out.println( "CP 7");
            l_daily_end_date = new wds_dateobj( a_daily_end_date);
        //System.out.println( "CP 8");
            System.out.println( "Job Task Boundry End          : " + l_daily_end_date.dateTimeHrMin());
        //System.out.println( "CP 9");
        }
        else if( a_daily_end_date == null)
        {
        //System.out.println( "CP 10");
            l_daily_start_date = new wds_dateobj( a_daily_start_date);
        //System.out.println( "CP 11");
            System.out.println( "Job Task Boundry Start        : " + l_daily_start_date.dateTimeHrMin());
        //System.out.println( "CP 12");
        }
        else
            throw new tc_exception ("** Both a_daily_start_date and a_daily_end_date cannot be set");

        //System.out.println( "process job task: l_daily_start_date: (" + a_job_task_id + ") :" + (l_daily_start_date == null ? wds_form.f_null_option : l_daily_start_date.dateTimeHrMin()));
        //System.out.println( "process job task: l_daily_end_date:   (" + a_job_task_id + ") :" + (l_daily_end_date == null   ? wds_form.f_null_option : l_daily_end_date.dateTimeHrMin()));

        //System.out.println( "CP 13");
        wds_dateobj l_today          = null;
        wds_dateobj l_work_day_start = null;
        wds_dateobj l_work_day_end   = null;

        //System.out.println( "CP 14");
        //=====================================================================
        // Get today from either time we where give as an input to this
        // functions.
        //=====================================================================
        if( l_daily_end_date == null)
        {
            //System.out.println( "CP 15");
            l_today = new wds_dateobj( l_daily_start_date);
        }
        else if (l_daily_start_date == null)
        {
            //System.out.println( "CP 16");
            l_today = new wds_dateobj( l_daily_end_date);
        }
        else
            throw new tc_exception( "** l_daily_start_date or l_daily_end_date are both null");
        //System.out.println( "process job task: l_today: (" + a_job_task_id + ") :" + (l_today == null ? wds_form.f_null_option : l_today.dateTimeHrMin()));
        //System.out.println( "CP 17");
        l_today.zeroTime();

        //=====================================================================
        // Both are today with no hours initially...
        //=====================================================================
        //System.out.println( "CP 18");
        l_work_day_start = new wds_dateobj( l_today);
        //System.out.println( "CP 19");
        l_work_day_end   = new wds_dateobj( l_today);
        //System.out.println( "CP 20");
        //System.out.println( "l_work_day_start        : " + l_work_day_start.dateTimeHrMin());
        //System.out.println( "l_work_day_end          : " + l_work_day_end.dateTimeHrMin());

        //=====================================================================
        // Add the hours to determing the work day start and end times....
        //=====================================================================
        l_work_day_start.addHours( l_job_task.col( 0, 2).getInt()); // day_start_time
        System.out.println( "Day starts                    : " + l_work_day_start.dateTimeHrMin());
        l_work_day_end.addHours( l_job_task.col( 0, 2).getInt()   // day_start_time
                               + l_job_task.col( 0, 3).getInt()); // hours_per_day
        System.out.println( "Day Ends                      : " + l_work_day_end.dateTimeHrMin());

        String l_weekend_process_flag = l_job_task.col( 0, 5).getString(); // weekend_process_flag
        System.out.println( "Weekend Process               : " + ( l_weekend_process_flag.equals( "Y")
                                                             ? "Yes"
                                                             : "No"));

        //=====================================================================
        // Make sure the data isn't bogus
        //=====================================================================
        //if( l_daily_end_date.lte( l_work_day_start))
        //    throw new tc_exception( "plan_end_date is not less then day_start_time");

        //System.out.println( "CP 1");
        if( l_job_task.col( 0, 4).getInt() <= 0)
            throw new tc_exception( "process_hours needs to be a positive value");

        //System.out.println( "calling eat_hours: l_daily_start_date: " + (l_daily_start_date == null ? wds_form.f_null_option : l_daily_start_date.dateTimeHrMin()));
        //System.out.println( "calling eat_hours: l_daily_end_date  : " + (l_daily_end_date   == null ? wds_form.f_null_option : l_daily_end_date.dateTimeHrMin()));
        //System.out.println( "calling eat_hours: l_work_day_start  : " + (l_work_day_start   == null ? wds_form.f_null_option : l_work_day_start.dateTimeHrMin()));
        //System.out.println( "calling eat_hours: l_work_day_end    : " + (l_work_day_end     == null ? wds_form.f_null_option : l_work_day_end.dateTimeHrMin()));

        //=============================================================
        // Eat the hours for this task
        //=============================================================
        //System.out.println( "CP 2");
        ro_date_pair l_task_boundry =
        eat_hours( l_job_task.col( 0, 4).getInt()
                 , l_work_day_start
                 , l_work_day_end
                 , l_daily_start_date
                 , l_daily_end_date
                 , l_weekend_process_flag);
        //System.out.println( "CP 3");

        System.out.println( "final boundry start time of task: " + l_task_boundry.start_date().dateTimeHrMin());
        System.out.println( "final boundry end   time of task: " + l_task_boundry.end_date().dateTimeHrMin());

        System.out.println ("PLAN STAT_DATE: " + l_job_task.col( 0, 8).getString());
        System.out.println ("PLAN STAT_DATE: " + l_job_task.col( 0, 8).isNull());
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
        //System.out.println( "CP 1");
        if( (a_daily_start_date == null) && (a_daily_end_date == null))
            throw new tc_exception( "test_calculations::eat_hours: Cannot have plans start and end dates both null");

        if( (a_daily_start_date != null) && (a_daily_end_date != null))
            throw new tc_exception( "test_calculations::eat_hours: Cannot have both plans start and end dates both not null");

        //System.out.println( "CP 2");
        //=============================================================
        // This is the grand poobah of dates: l_daily_end_date.
        //=============================================================
        //System.out.println( "CP 3");
        long l_iProcessHoursUsed     = 0;
        //System.out.println( "CP 4");
        long l_iProcessHours         = a_iProcessHours;
        //System.out.println( "CP 5");

        wds_dateobj l_work_day_start   = new wds_dateobj( a_work_day_start);
        //System.out.println( "CP 6");
        wds_dateobj l_work_day_end     = new wds_dateobj( a_work_day_end);
        //System.out.println( "CP 7");

        wds_dateobj l_daily_end_date   = a_daily_end_date   == null
                                         ? new wds_dateobj ()
                                         : new wds_dateobj( a_daily_end_date);
        //System.out.println( "CP 8");
        wds_dateobj l_daily_start_date = a_daily_start_date == null
                                         ? new wds_dateobj ()
                                         : new wds_dateobj( a_daily_start_date);
        //System.out.println( "CP 9");

        //System.out.println( "CP 10");
        if( a_daily_end_date != null)
        {
            // Do some checks...
        //System.out.println( "CP 11");
            if( l_work_day_end.lt( l_daily_end_date))
            {
        //System.out.println( "CP 12");
                l_daily_end_date.set( l_work_day_end);
                System.out.println( " ** Adjusting daily end time: " + l_daily_end_date.dateTimeHrMin());
            }
            l_daily_start_date.set( l_work_day_start);
        }
        else if (a_daily_start_date != null)
        {
            // Do some checks
            //System.out.println( "CP 13");
            if( l_daily_start_date.lt( l_work_day_start))
            {
                //System.out.println( "CP 14");
                l_daily_start_date.set( l_work_day_start);
                System.out.println( " ** Adjusting daily start time: " + l_daily_start_date.dateTimeHrMin());
            }
            l_daily_end_date.set( l_work_day_end);
        }
        else
            throw new tc_exception ("eat_hours: Either a_daily_start_date or a_daily_end_date must be null");
        //System.out.println( "CP 15");

        //System.out.println( "before: l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        //System.out.println( "before: l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());
        //System.out.println( "before: l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        //System.out.println( "before: l_work_day_end    : " + l_work_day_end.dateTimeHrMin());

        if (    (a_daily_start_date != null)
             && (a_daily_start_date.gte( l_work_day_end)))
        {
            System.out.println( "Adjusting Start Date to next available time");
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
            System.out.println( "Adjusting End Date to previous available time");
            inc_work_days( a_daily_start_date
                         , l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag);
        }

        //System.out.println( "after: l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        //System.out.println( "after: l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());
        //System.out.println( "after: l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        //System.out.println( "after: l_work_day_end    : " + l_work_day_end.dateTimeHrMin());

        if( !l_daily_start_date.lt( l_daily_end_date))
            throw new tc_exception ("Daily start time is not less then Daily End Time");

        //System.out.println( "CP 16");
        int l_iMaxLoops = 5000;
        while(    (l_iProcessHoursUsed < l_iProcessHours)
               && (--l_iMaxLoops > 0))
        {
            System.out.print( "work times: start: " + l_daily_start_date.dateTimeHrMin()
                            + " end: " + l_daily_end_date.dateTimeHrMin()
                            );
            long l_iSpanMilliseconds = l_daily_end_date.milliseconds() - l_daily_start_date.milliseconds();
            //System.out.println( "debug: time to use: " + l_iSpanMilliseconds);
            l_iSpanMilliseconds = l_iSpanMilliseconds / 3600000;
            //System.out.println( "debug: hours to use: " + l_iSpanMilliseconds);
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
            //    //System.out.println( "debug: dec new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
            //
            //    boolean l_bProcessLoop = l_weekend_process_flag.equals( "N");
            //    while( l_bProcessLoop)
            //    {
            //        String l_chk_sql = "select count(*) "
            //                         + "from weekends_holidays "
            //                         + "where date$ = to_date( '" + l_work_day_start.dateStr() + "', 'mm/dd/rrrr')";
            //        //System.out.println( l_chk_sql);
            //        wds_query l_wh_check = new wds_query( m_exec.select( l_chk_sql));
            //        if( l_wh_check.num_rows() != 1)
            //            System.out.println( "** UNEXPECTED: Could not get exactly one weekend holiday check:");
            //        //System.out.println( l_chk_sql + " returns " + l_wh_check.col( 0, 0).getInt());
            //        if( l_wh_check.col( 0, 0).getInt() > 0)
            //        {
            //            l_work_day_start.addDays(   a_daily_start_date == null ? -1 : 1);
            //            l_work_day_end.addDays(     a_daily_start_date == null ? -1 : 1);
            //            l_daily_start_date.addDays( a_daily_start_date == null ? -1 : 1);
            //            l_daily_end_date.addDays(   a_daily_start_date == null ? -1 : 1);
            //            //System.out.println( "debug: skipping wknd: new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
            //        }
            //        else
            //            l_bProcessLoop = false;
            //    }
            //}
            else if( l_iProcessHoursUsed > l_iProcessHours)
            {
                System.out.println( " hrs: " + l_iProcessHours
                                  + " used: " + l_iProcessHoursUsed
                                  );
                //System.out.println( "Adjusting the date 2 hrs: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
                if( a_daily_start_date == null)
                    l_daily_start_date.addHours( (int)(l_iProcessHoursUsed - l_iProcessHours));
                else if( a_daily_end_date == null)
                    l_daily_end_date.addHours(   (int)(l_iProcessHours - l_iProcessHoursUsed));
                else
                    throw new tc_exception( "When adjusting, either a_daily_start_date or a_daily_end_date is null");
                l_iProcessHoursUsed -= (l_iProcessHoursUsed - l_iProcessHours);
                //System.out.println( "final start task time: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
                System.out.print( "work times: adjst: " + l_daily_start_date.dateTimeHrMin()
                                + " end: " + l_daily_end_date.dateTimeHrMin()
                                );
            }
            System.out.println( " hrs: " + l_iProcessHours
                              + " used: " + l_iProcessHoursUsed
                              );
        }

        //System.out.println( "debug: time to use: "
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
        System.out.println( "a_start_hour   : " + a_start_hour);
        System.out.println( "a_hours_in_day : " + a_hours_in_day);
        System.out.println( "a_start_date   : " + a_start_date.dateTimeHrMin());
        System.out.println( "a_end_date     : " + a_end_date.dateTimeHrMin());
        //System.out.println( "CP 1");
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

        System.out.println( "l_work_day_start: " + l_work_day_start.dateTimeHrMin());
        System.out.println( "l_work_day_end  : " + l_work_day_end.dateTimeHrMin());

        //=============================================================
        // This is the grand poobah of dates: l_daily_end_date.
        //=============================================================
        System.out.println( "CP 3");
        long l_iProcessHours  = 0;

        wds_dateobj l_daily_start_date = new wds_dateobj (a_start_date);
        wds_dateobj l_daily_end_date   = new wds_dateobj (l_work_day_end);

        System.out.println( "CP 11");
        System.out.println( "l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        System.out.println( "l_work_day_end    : " + l_work_day_end.dateTimeHrMin());
        System.out.println( "l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        System.out.println( "l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());

        if(    (l_daily_start_date.gte( l_work_day_end))
            || (l_daily_end_date.gte( l_work_day_start)))
        {
            //System.out.println( "CP: 101");
            inc_work_days( l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag
                         , a_end_date);
        }

        System.out.println( "CP 12");
        System.out.println( "l_work_day_start  : " + l_work_day_start.dateTimeHrMin());
        System.out.println( "l_work_day_end    : " + l_work_day_end.dateTimeHrMin());
        System.out.println( "l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
        System.out.println( "l_daily_end_date  : " + l_daily_end_date.dateTimeHrMin());

        System.out.println( "CP 16");
        int l_iMaxLoops = 5000;
        long l_iProcessHoursUsed = 0;

        while( --l_iMaxLoops > 0)
        {
            if( l_daily_start_date.gt( a_end_date))
            {
                System.out.println( "tcond: " + l_daily_start_date.dateStr() + " and " + a_end_date.dateStr());
                break;
            }

            System.out.print( "work hours: start: " + l_daily_start_date.dateTimeHrMin()
                            + " end: "              + l_daily_end_date.dateTimeHrMin()
                            );
            long l_iSpanMilliseconds = l_daily_end_date.milliseconds() - l_daily_start_date.milliseconds();
            l_iSpanMilliseconds = l_iSpanMilliseconds / 3600000;
            l_iProcessHoursUsed += l_iSpanMilliseconds;

            //System.out.println( "CP: 101");
            inc_work_days( l_work_day_start
                         , l_work_day_end
                         , l_daily_start_date
                         , l_daily_end_date
                         , l_weekend_process_flag
                         , a_end_date // Just has to be non null (to add days...)
                         );

            System.out.println( " hrs: " + l_iProcessHours
                              + " used: " + l_iProcessHoursUsed
                              );

            //if( l_daily_start_date.gt( l_next_day))
            //    throw new tc_exception( "calculate_post_hours: l_daily_start_date ("
            //                          + l_daily_start_date
            //                          + ") should never exceed a_end_date ("
            //                          + a_end_date
            //                          + ")");

            //System.out.println( "l_daily_start_date: " + l_daily_start_date.dateTimeHrMin());
            //System.out.println( "a_end_date        : " + a_end_date.dateTimeHrMin());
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

        //System.out.println( "debug: dec new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());

        boolean l_bProcessLoop = l_weekend_process_flag.equals( "N");
        while( l_bProcessLoop)
        {
            String l_chk_sql = "select count(*) "
                             + "from weekends_holidays "
                             + "where date$ = to_date( '" + l_work_day_start.dateStr() + "', 'mm/dd/rrrr')";
            //System.out.println( l_chk_sql);
            wds_query l_wh_check = new wds_query( m_exec.select( l_chk_sql));
            if( l_wh_check.num_rows() != 1)
                System.out.println( "** UNEXPECTED: Could not get exactly one weekend holiday check:");
            //System.out.println( l_chk_sql + " returns " + l_wh_check.col( 0, 0).getInt());
            if( l_wh_check.col( 0, 0).getInt() > 0)
            {
                l_work_day_start.addDays(   a_daily_start_date == null ? -1 : 1);
                l_work_day_end.addDays(     a_daily_start_date == null ? -1 : 1);
                l_daily_start_date.addDays( a_daily_start_date == null ? -1 : 1);
                l_daily_end_date.addDays(   a_daily_start_date == null ? -1 : 1);
                //System.out.println( "debug: skipping wknd: new_work_day: " + l_work_day.dateTimeHrMin() + ":" + l_work_day.dayOfWeek());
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
        //System.out.println( " inc_work_days (2): " + l_daily_end_date.dateTimeHrMin() + " : " + a_end_date.dateTimeHrMin());
        if( l_daily_end_date.gt( a_end_date))
        {
            l_daily_end_date.set( a_end_date);
            //System.out.println( "\n  resent l_daily_end_date: " + l_daily_end_date.dateTimeHrMin());
        }
    }

    static public void main( String[] a_args)
    {
        try
        {
            test_calculations l_calc = new test_calculations ();

            l_calc.calculate_times( 95);

            //l_calc.calculate_post_hours( 8
            //                           , 8
            //                           , new wds_dateobj ("2005-6-13 16:00:00.0", true)
            //                           , new wds_dateobj ("2005-6-22 11:00:00.0", true)
            //                           , "N");

            //wds_dateobj l_start_date = new wds_dateobj ("2005-6-22 11:00:00.0", true);
            //System.out.println( "+------------------------------------------------------------------");
            //System.out.println( "| Node 164 " + l_start_date.dateTimeHrMin());
            //System.out.println( "+------------------------------------------------------------------");
            //l_calc.recursive_process_job_task( 164
            //                                 , null
            //                                 , l_start_date
            //                                 );
            //
            //l_calc.clear();
            //System.out.println( "+------------------------------------------------------------------");
            //System.out.println( "| Node 160 " + l_start_date.dateTimeHrMin());
            //System.out.println( "+------------------------------------------------------------------");
            //l_calc.recursive_process_job_task( 160
            //                                 , null
            //                                 , l_start_date
            //                                 , 0
            //                                 , true
            //                                 );
            //
            //l_calc.clear();
            //System.out.println( "+------------------------------------------------------------------");
            //System.out.println( "| Node 159 " + l_start_date.dateTimeHrMin());
            //System.out.println( "+------------------------------------------------------------------");
            //l_calc.recursive_process_job_task( 159
            //                                 , null
            //                                 , l_start_date
            //                                 );
        }
        catch( tc_exception e)
        {
            System.out.println( "+---------------------------------------------------------------");
            System.out.println( "|");
            System.out.println( "| Unexpected Termination:");
            System.out.println( "|");
            System.out.println( "| " + e.getMessage());
            e.printStackTrace( System.out);
            System.out.println( "+---------------------------------------------------------------");
        }
        catch( Exception e)
        {
            e.printStackTrace( System.out);
        }
    }

    //public void clear()
    //{ m_hash.clear(); }

    private wds_oracle_sql m_exec              = null;
    private int            m_anchor_task       = 0;
    private Vector         m_child_recursions  = new Vector ();
    private Vector         m_parent_recursions = new Vector ();
    //private Hashtable      m_hash              = new Hashtable();

    private Hashtable      m_hash              = new Hashtable ();
}
