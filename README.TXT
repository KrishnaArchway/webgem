This PVCS project will used to build both the

1) Web GEM Project
2) GM I-Manage Project.

Here are detailed instructions on how to build both of them:

1) To Build the Web GEM PROJECT

    A) Make sure that the archwg project from PVCS is stored locally on your machine
        in C:\CVSDevelopment.  This implies a directory C:\CVSDevelopment\Oracle10g
        , C:\CVSDevelopment\Source etc....

       If the project is in a different directory, you may have to alter the file
        buildwebgemall.xml to point to where it is located.

    B) In the Directory C:\CVSDevelopment\archwg\Oracle10g\testear, execute the following:

        ant -f buildwebgemall.xml

        This will create a directory C:\Temp\archwg_mdengine.  This will now contain
        all of the files that are specific to Web GEM.  It will also update the timestamp
        in the file C:\Temp\archwg_mdengine\Source\webapps\mdengine\test_parms.jsp.
        THIS TIMESTAMP IS TO BE THE EXACT VALUES IN THE PVCS TIMESTAMP YYYYMMDD_HRMI FORMAT
        FOR ANY LABLES CREATED FOR THIS PROJECT

        ** This directory will delete anything currently at C:\Temp\archwg_mdengine.

        ** If you want to "strip out" any more files when creating this directory, then
        alter C:\CVSDevelopment\archwg\Oracle10g\testear\buildwebgemall.xml accordingly.

    C) In the directory C:\Temp\archwg_mdengine\Oracle10g\testear execute

        ant -f buildall.xml

        This will create two files.  Rename them:
            - C:\Temp\archwg_mdengine\Oracle10g\gem.ear              -> C:\Temp\archwg_mdengine\Oracle10g\mdengine_YYYYMMDD_HRMI.ear
            - C:\Temp\archwg_mdengine\Oracle10g\mdengine_source.zip  -> C:\Temp\archwg_mdengine\Oracle10g\mdengine_source_YYYYMMDD_HRMI.zip

        ** Use the timestamp in C:\Temp\archwg_mdengine\Source\webapps\mdengine\test_parms.jsp
        for the above values of YYYYMMDD_HRMI.

    D) Extract the META DATA and rename the script to wg_meta_data_inserts_YYYYMMDD_HRMI.sql

        ** Use the timestamp in C:\Temp\archwg_mdengine\Source\webapps\mdengine\test_parms.jsp
        for the above values of YYYYMMDD_HRMI.

    ---------------------------------------------------------------------------
    -- IMPORTANT: WITHOUT THIS THE META DATA SCIPT IS USELESS
    ---------------------------------------------------------------------------
    E) Do the regular expression search and replace described in the comments at the top of the 
        file wg_meta_data_inserts_YYYYMMDD_HRMI.sql.  You may use a command line parser such as awk or
        and editor to make the replacement.

    ---------------------------------------------------------------------------
    -- IMPORTANT: WITHOUT THIS WE WILL NEVER HAVE A SNAPSHOT OF THE RELEASE IN
    -- CASE WE ARE TRYING TO SUPPORT A PREVIOUS RELEASE.
    ---------------------------------------------------------------------------
    F) Collect the three files, and put them in the archway FTP website at comspec.
        C:\Temp\archwg_mdengine\Oracle10g\mdengine_YYYYMMDD_HRMI.ear
        C:\Temp\archwg_mdengine\Oracle10g\mdengine_source_YYYYMMDD_HRMI.zip
        wg_meta_data_inserts_YYYYMMDD_HRMI.sql

        ** Please include and source_control*.doc documents describing oracle objects
        that this release is dependent on.

2) The build GM I-Manage, follow the above same steps as used in building Web GEM
    except change:

    A) Change buildwebgemall.xml to buildimanagertstall.xml.

    B) Change buildwebgemall.xml to buildimanagertstall.xml.
    
    C-F) Change all references to archgm_mdengine to archgm_imanagertst.
