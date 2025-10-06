package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import java.util.*;

/*
 * This will kee the list sorted...
 */
public class wds_sort_vector extends wds_logging
{ // SUB OPTIMAL
    public wds_sort_vector()
    {
        super( "com.wds.utils.wds_sort_vector");
    }
    public void add( int a_idx, int a_val)
    {
        int l_pos = 0;
        while(    (l_pos < m_list.size())
                  && (((Integer)m_checklist.get( l_pos)).intValue() < a_val))
            l_pos++;
        m_list.add( l_pos, new Integer (a_idx));
        m_checklist.add( l_pos, new Integer (a_val));
        //debugDump( "wds_sort_vector::add");
    }
    public void debugDump( String a_name)
    {
        m_log.debug( "List so far: " + a_name);
        for( int i = 0; i < m_list.size(); ++i)
            m_log.debug( "idx: " + ((Integer)m_list.get( i)).intValue()
                 + " val: " + ((Integer)m_checklist.get( i)).intValue());
    }
    public Vector get_vector()
    {
        m_log.debug( "mde_screen::get_vector");
        Vector l_vec = new Vector ();
        m_log.debug( "mde_screen::get_vector: list size:" + m_list.size());
        for( int i = 0; i < m_list.size(); ++i)
        {
            //m_log.debug( "mde_screen::get_vector: i=" + i);
            l_vec.add( m_list.get( i));
        }
        return l_vec;
    }
    private LinkedList m_list = new LinkedList ();
    private LinkedList m_checklist = new LinkedList ();
}
