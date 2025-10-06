package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================


//=============================================================================
// Main Class
//=============================================================================
/*
 * This interface serves as a baisis for all streams.  That way we can write
 * rendering routines without regard to what the actual stream is.
 */
public interface wds_stream
{
    /*
     * this will print the string into the data stream.  Additionally,
     * at will add a newline character to the stream.
     */
    public void println( String str) throws wds_stream_exception;

    /*
     * this will print an int value to the string into the data stream.
     */
    public void print( int i) throws wds_stream_exception;

    /*
     * this will print the string into the data stream.
     */
    public void print( String str) throws wds_stream_exception;

    /*
     * This is used to dump a Throwable exception base to the stream.
     */
    public void dumpStackTrace( Throwable th) throws wds_stream_exception;

    /*
     * This will return a string value for the stream.  It may not make
     * sense with all types of streams (such as the wds_jspstream) becuase
     * that stream is a direct output stream, and not a continer stream.
     */
    public String str();
}
