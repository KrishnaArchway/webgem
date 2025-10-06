package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import java.util.SimpleTimeZone;
import java.util.GregorianCalendar;
import java.util.Calendar;
import java.util.Vector;
import java.util.Date;
import java.sql.Time;

//=============================================================================
// Main Class
//=============================================================================
public class wds_dateobj extends wds_logging
{
    //==========================================================================
    // Subclass necessary to overcome getTimeInMillis() and setTimeInMillis()
    // protected declaration in previous versions of the code.
    //==========================================================================
    class wds_calendar extends GregorianCalendar
    {
        public wds_calendar ()
        { }

        public wds_calendar( int year, int month, int date, int hour, int minute, int second)
        {
            super( year, month, date, hour, minute, second);
        }

        public wds_calendar( int year, int month, int date)
        {
            super( year, month, date);
        }

        public long getTimeInMillis()
        { return super.getTimeInMillis(); }

        public void setTimeInMillis( long l)
        { super.setTimeInMillis( l); }
    }

    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /*
     * This constructor will gat a log4j logger and use it as the base object
     * where all object will output log information.
     */
    public wds_dateobj()
    {
        super( "com.wds.utils.wds_dateobj()");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca  = new wds_calendar(); // m_est);
        init();
    }

    /*
     * This constructor will gat a log4j logger and use it as the base object
     * where all object will output log information.
     */
    public wds_dateobj( Date d)
    {
        super( "com.wds.utils.wds_dateobj( Date d)");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca  = new wds_calendar(); //m_est);
        m_ca.setTimeInMillis( d.getTime());
        //m_ca.setTime( d);
        init();
    }

    public wds_dateobj( Time t)
    {
        super( "com.wds.utils.wds_dateobj( Time t)");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca  = new wds_calendar(); //m_est);
        m_ca.setTime( t);
        init();
    }

    public wds_dateobj( Date d, Time t)
    {
        super( "com.wds.utils.wds_dateobj( Date d, Time t)");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca  = new wds_calendar(); //m_est);
        m_ca.setTimeInMillis( d.getTime() + t.getTime());
        init();
    }

    public wds_dateobj( wds_calendar a_gc)
    {
        super( "com.wds.utils.wds_dateobj( wds_calendar a_gc)");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca = new wds_calendar ( a_gc.get( Calendar.YEAR)
                                     , a_gc.get( Calendar.MONTH)
                                     , a_gc.get( Calendar.DATE)
                                     , a_gc.get( Calendar.AM_PM) * 12 + a_gc.get( Calendar.HOUR)
                                     , a_gc.get( Calendar.MINUTE)
                                     , a_gc.get( Calendar.SECOND)
                                     );
        //m_ca = new wds_calendar (a_gc);
        init();
    }


    public wds_dateobj( wds_dateobj a_wds_obj)
    {
        super( "com.wds.utils.wds_dateobj( wds_dateobj a_wds_obj)");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca = new wds_calendar ( a_wds_obj.m_ca.get( Calendar.YEAR)
                                     , a_wds_obj.m_ca.get( Calendar.MONTH)
                                     , a_wds_obj.m_ca.get( Calendar.DATE)
                                     , a_wds_obj.m_ca.get( Calendar.AM_PM) * 12 + a_wds_obj.m_ca.get( Calendar.HOUR)
                                     , a_wds_obj.m_ca.get( Calendar.MINUTE)
                                     , a_wds_obj.m_ca.get( Calendar.SECOND)
                                     );
        //m_ca = new wds_calendar (a_wds_obj.m_ca);
        init();
    }

    public void set( wds_dateobj a_wds_obj)
    {
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca = new wds_calendar ( a_wds_obj.m_ca.get( Calendar.YEAR)
                                     , a_wds_obj.m_ca.get( Calendar.MONTH)
                                     , a_wds_obj.m_ca.get( Calendar.DATE)
                                     , a_wds_obj.m_ca.get( Calendar.AM_PM) * 12 + a_wds_obj.m_ca.get( Calendar.HOUR)
                                     , a_wds_obj.m_ca.get( Calendar.MINUTE)
                                     , a_wds_obj.m_ca.get( Calendar.SECOND)
                                     );
        //m_ca = new wds_calendar (a_wds_obj.m_ca);
    }

    public wds_dateobj( int year, int month, int date)
    {
        super( "com.wds.utils.wds_dateobj");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        m_ca  = new wds_calendar( year, month - 1, date, 0, 0, 0);
        init();
        zeroTime();
    }

    public wds_dateobj( String a_ts)
    { // SUB OPTIMAL
        super( "com.wds.utils.wds_dateobj");

        Vector l_vec = wds_utils.split( a_ts, "/");

        m_ca  = new wds_calendar( Integer.parseInt( (String)l_vec.get( 2))
                                     , Integer.parseInt( (String)l_vec.get( 0)) - 1 // month
                                     , Integer.parseInt( (String)l_vec.get( 1)));   // day

        init();
    }

    public wds_dateobj( String a_ts, boolean a_dummy)
    { // SUB OPTIMAL
        super( "com.wds.utils.wds_dateobj");
        //m_est = new SimpleTimeZone( m_est_offset * 60 * 60 * 1000, "EST");
        a_dummy = true;
        Vector l_vec   = wds_utils.split( a_ts, " ");
        m_log.debug( "wds_date_obj::wds_date_obj: " + l_vec.size());
        Vector l_pts   = wds_utils.split( (String)l_vec.get( 0), "-");
        m_log.debug( "wds_date_obj::wds_date_obj: " + l_pts.size());
        Vector l_hmsms = wds_utils.split( (String)l_vec.get( 1), ".");
        m_log.debug( "wds_date_obj::wds_date_obj: " + l_hmsms.size());
        Vector l_hms   = wds_utils.split( (String)l_hmsms.get( 0), ":");
        m_log.debug( "wds_date_obj::wds_date_obj: " + l_hms.size());

        //m_ca  = new wds_calendar( m_est);
        //m_ca.set( Calendar.YEAR,  Integer.parseInt( (String)l_pts.get( 0)));
        //m_ca.set( Calendar.MONTH, Integer.parseInt( (String)l_pts.get( 1)) - 1);
        //m_ca.set( Calendar.DATE,  Integer.parseInt( (String)l_pts.get( 2)));

        m_ca  = new wds_calendar( Integer.parseInt( (String)l_pts.get( 0))
                                     , Integer.parseInt( (String)l_pts.get( 1)) - 1 // month
                                     , Integer.parseInt( (String)l_pts.get( 2))
                                     , Integer.parseInt( (String)l_hms.get( 0))
                                     , Integer.parseInt( (String)l_hms.get( 1))
                                     , Integer.parseInt( (String)l_hms.get( 2))
                                     );   // day

        //m_ca  = new wds_calendar( Integer.parseInt( (String)l_pts.get( 0))     // year
        //                             , Integer.parseInt( (String)l_pts.get( 1)) - 1 // month
        //                             , Integer.parseInt( (String)l_pts.get( 2)));   // day

        init();
    }

    public boolean lt( wds_dateobj a_cmp_date)
    {
        return milliseconds() < a_cmp_date.milliseconds();
    }

    public boolean lte( wds_dateobj a_cmp_date)
    {
        return milliseconds() <= a_cmp_date.milliseconds();
    }

    public boolean gt( wds_dateobj a_cmp_date)
    {
        return milliseconds() > a_cmp_date.milliseconds();
    }

    public boolean gte( wds_dateobj a_cmp_date)
    {
        return milliseconds() >= a_cmp_date.milliseconds();
    }

    //public boolean equals( wds_dateobj a_cmp_date)
    //{
    //    return getTimeInMillis() == a_cmp_date.getTimeInMillis();
    //}

    private void init()
    {
        m_days.add( "Sunday");
        m_days.add( "Monday");
        m_days.add( "Tuesday");
        m_days.add( "Wednesday");
        m_days.add( "Thursday");
        m_days.add( "Friday");
        m_days.add( "Saturday");
    }

    public void zeroTime()
    {
        m_ca.set( Calendar.HOUR,        0);
        m_ca.set( Calendar.MINUTE,      0);
        m_ca.set( Calendar.SECOND,      0);
        m_ca.set( Calendar.MILLISECOND, 0);
        m_ca.set( Calendar.AM_PM,       0);
    }

    public Date getDate()
    {
        return m_ca.getTime();
    }

    public wds_calendar getCalendar()
    {
        return m_ca;
    }

    public void addHours( int a_hours)
    {
        m_ca.add( Calendar.HOUR, a_hours);
    }

    public void addDays( int a_days)
    {
        m_ca.add( Calendar.DATE, a_days);
    }

    public String fileTS()
    {
        return fileTS( "");
    }

    public boolean equals( wds_dateobj a_wdsdo)
    {
        return m_ca.equals( a_wdsdo.m_ca);
    }

    public long milliseconds()
    {
        return m_ca.getTimeInMillis();
    }

    public long elapsed()
    {
        wds_calendar l_ca  = new wds_calendar(); // m_est);
        long l_diff = l_ca.getTimeInMillis() - m_ca.getTimeInMillis();
        m_log.debug( "wds_dateobj::elapsed: " + l_diff);
        return l_diff;
    }

    public String fileTS( String a_sep)
    {
        int l_hour = m_ca.get( Calendar.AM_PM) * 12 + m_ca.get( Calendar.HOUR);
        return m_ca.get( Calendar.YEAR)
             + a_sep
             + ( m_ca.get( Calendar.MONTH) + 1 < 10
               ? "0" + (m_ca.get( Calendar.MONTH) + 1)
               : "" + (m_ca.get( Calendar.MONTH) + 1))
             + a_sep
             + ( (m_ca.get( Calendar.DATE)) < 10
               ? "0" + m_ca.get( Calendar.DATE)
               : "" + m_ca.get( Calendar.DATE))
             + a_sep
             + ( l_hour < 10
               ? "0" + l_hour
               : "" + l_hour)
             + a_sep
             + ( m_ca.get( Calendar.MINUTE) < 10
               ? "0" + m_ca.get( Calendar.MINUTE)
               : "" + m_ca.get( Calendar.MINUTE))
             ;
    }

    public String dateStr()
    {
        return dateStr( "/");
    }

    public String dateStr( String a_sep)
    {
        int l_hour = m_ca.get( Calendar.AM_PM) * 12 + m_ca.get( Calendar.HOUR);
        return ( m_ca.get( Calendar.MONTH) + 1 < 10
               ? "0" + (m_ca.get( Calendar.MONTH) + 1)
               : "" + (m_ca.get( Calendar.MONTH) + 1))
             + a_sep
             + ( (m_ca.get( Calendar.DATE)) < 10
               ? "0" + m_ca.get( Calendar.DATE)
               : "" + m_ca.get( Calendar.DATE))
             + a_sep
             + m_ca.get( Calendar.YEAR)
             ;
    }

    public String dateTimeHrMin()
    {
        return dateTimeHrMin( "/", ":");
    }

    public String dateTimeHrMin( String a_dsep, String a_tsep)
    {
        int l_hour = m_ca.get( Calendar.AM_PM) * 12 + m_ca.get( Calendar.HOUR);
        return ( m_ca.get( Calendar.MONTH) + 1 < 10
               ? "0" + (m_ca.get( Calendar.MONTH) + 1)
               : "" + (m_ca.get( Calendar.MONTH) + 1))
             + a_dsep
             + ( (m_ca.get( Calendar.DATE)) < 10
               ? "0" + m_ca.get( Calendar.DATE)
               : "" + m_ca.get( Calendar.DATE))
             + a_dsep
             + m_ca.get( Calendar.YEAR)
             + ' '
             + ( l_hour < 10
               ? "0" + l_hour
               : "" + l_hour)
             + a_tsep
             + ( m_ca.get( Calendar.MINUTE) < 10
               ? "0" + m_ca.get( Calendar.MINUTE)
               : "" + m_ca.get( Calendar.MINUTE))
             ;
    }

    public String dateTimeStr()
    {
        return dateTimeStr( "/", ":", "-");
    }

    public String dateTimeStr( String a_dsep, String a_tsep, String a_msep)
    {
        int l_hour = m_ca.get( Calendar.AM_PM) * 12 + m_ca.get( Calendar.HOUR);
        return ( m_ca.get( Calendar.MONTH) + 1 < 10
               ? "0" + (m_ca.get( Calendar.MONTH) + 1)
               : "" + (m_ca.get( Calendar.MONTH) + 1))
             + a_dsep
             + ( (m_ca.get( Calendar.DATE)) < 10
               ? "0" + m_ca.get( Calendar.DATE)
               : "" + m_ca.get( Calendar.DATE))
             + a_dsep
             + m_ca.get( Calendar.YEAR)
             + ' '
             + ( l_hour < 10
               ? "0" + l_hour
               : "" + l_hour)
             + a_tsep
             + ( m_ca.get( Calendar.MINUTE) < 10
               ? "0" + m_ca.get( Calendar.MINUTE)
               : "" + m_ca.get( Calendar.MINUTE))
             + a_tsep
             + ( m_ca.get( Calendar.SECOND) < 10
               ? "0" + m_ca.get( Calendar.SECOND)
               : "" + m_ca.get( Calendar.SECOND))
             + a_msep
             + ( m_ca.get( Calendar.MILLISECOND) < 10
               ? "0" + m_ca.get( Calendar.MILLISECOND)
               : "" + m_ca.get( Calendar.MILLISECOND))
             + "["
             + m_ca.get( Calendar.DST_OFFSET)
             + "]"
             ;
    }

    public String dayOfWeek( int a_d)
    {
        return (String)m_days.get( a_d);
    }

    public String dayOfWeek()
    {
        return (String)m_days.get( m_ca.get( Calendar.DAY_OF_WEEK) - 1);
    }

    public String toString()
    {
        return m_days.toString();
    }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    //private SimpleTimeZone    m_est = null;
    private wds_calendar m_ca  = null;
    private Vector            m_days = new Vector ();
    private final int         m_est_offset = 0;
}
