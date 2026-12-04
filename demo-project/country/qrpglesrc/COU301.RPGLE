     H*=====================================================================
     H* Program: COU301
     H* Description: Country selection program
     H* Author: Demo Team
     H* Date: 2024-01-15
     H*=====================================================================

     FCOUNTR1   IF   E           K DISK
     FCOU301D   CF   E             WORKSTN
     F                                     SFILE(SFL01:RRN01)

     D*=====================================================================
     D* Data Structures
     D*=====================================================================
     D indds           DS
     D  exit                   3      3N
     D  refresh                5      5N
     D  sflclr                35     35N
     D  sfldsp                36     36N
     D  sflend                37     37N

     D*=====================================================================
     D* Variables
     D*=====================================================================
     D RRN01           S              4  0
     D count           S              4  0

     D*=====================================================================
     D* Main Logic
     D*=====================================================================
     /free
         dow not exit;
           exsr lod01;
           exsr dsp01;
           if not exit;
             exsr key01;
           endif;
         enddo;
         *inlr = *on;
         return;

         //=================================================================
         // Load subfile
         //=================================================================
         begsr lod01;
           sflclr = *on;
           write ctl01;
           sflclr = *off;
           sfldsp = *off;
           RRN01 = 0;
           count = 0;

           setll *loval COUNTR1;
           read COUNTR1;
           dow not %eof(COUNTR1) and count < 9999;
             RRN01 += 1;
             count += 1;
             opt01 = 0;
             coid01 = COID;
             countr01 = COUNTR;
             write sfl01;
             read COUNTR1;
           enddo;

           sflend = %eof(COUNTR1);
           if count > 0;
             sfldsp = *on;
           endif;
         endsr;

         //=================================================================
         // Display subfile
         //=================================================================
         begsr dsp01;
           write ftr01;
           exfmt ctl01;
         endsr;

         //=================================================================
         // Process user input
         //=================================================================
         begsr key01;
           if refresh;
             // Reload subfile
           endif;
         endsr;
     /end-free