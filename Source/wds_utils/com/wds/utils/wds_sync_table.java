package com.wds.utils;


import java.util.Hashtable;
import javax.sql.DataSource;


/**
 * This provides synchronized access to a hashtable singleton
 * used for the class
 */
public class wds_sync_table
{
    /* This is a private static singleton used */
    private static Hashtable  m_table = null;

    /**
     * This helps in case a datasource is never called.
     * Otherwise it would constructed in the static declaration.
     */
    private Hashtable getInstance()
    {
        if( m_table == null)
            m_table = new Hashtable();
        return m_table;
    }

    /**
     * The constuctor does nothing.  The class esentially is an
     * interface to a static (singleton) resource.
     */
    public wds_sync_table()
    { }

    /**
     * This is the put of the get and put map interface.  Although
     * the hashtable is synchronized, our access to getInstance is
     * not.  Therefore the method is synchronized.
     */
    public synchronized void put( String a_name, DataSource a_ds)
    { getInstance().put( (Object)a_name, (Object)a_ds); }

    /**
     * This is the gut of the get and put map interface.  Although
     * the hashtable is synchronized, our access to getInstance is
     * not.  Therefore the method is synchronized.
     */
    public synchronized DataSource get( String a_name)
    { return (DataSource)getInstance().get( (Object)a_name); }
}
    
