     H NOMAIN
     H*=====================================================================
     H* Service Program: COU300
     H* Description: Country management functions
     H* Author: Demo Team
     H* Date: 2024-01-15
     H*=====================================================================

     FCOUNTRY   IF   E           K DISK

     D*=====================================================================
     D* Procedure Prototypes
     D*=====================================================================
     D GetCountryName  PR            30A
     D  P_COID                        2A   CONST

     D GetCountryIso3  PR             3A
     D  P_COID                        2A   CONST

     D ExistCountry    PR              N
     D  P_COID                        2A   CONST

     D*=====================================================================
     D* Global Variables
     D*=====================================================================
     D K_COID          S              2A
     D Found           S               N

     D*=====================================================================
     D* Procedure: GetCountryName
     D* Description: Returns country name for given country code
     D*=====================================================================
     P GetCountryName  B                   EXPORT
     D GetCountryName  PI            30A
     D  P_COID                        2A   CONST

     /free
         if not %open(COUNTRY);
           open COUNTRY;
         endif;
          if P_COID <> COID;
            K_COID =  P_COID;
            clear *all FCOUN;
            chain K_COID COUNTRY;
          endif;
          if %found(COUNTRY);
            return COUNTR;
          else;
            return *blanks;
          endif;
     /end-free
     P GetCountryName  E

     D*=====================================================================
     D* Procedure: GetCountryIso3
     D* Description: Returns ISO-3 code for given country code
     D*=====================================================================
     P GetCountryIso3  B                   EXPORT
     D GetCountryIso3  PI             3A
     D  P_COID                        2A   CONST

     /free
         if not %open(COUNTRY);
           open COUNTRY;
         endif;
          if P_COID <> K_COID;
            K_COID =  P_COID;
            clear *all FCOUN;
            chain K_COID COUNTRY;
          endif;
          if %found(COUNTRY);
            return COISO;
          else;
            return *blanks;
          endif;
     /end-free
     P GetCountryIso3  E

     D*=====================================================================
     D* Procedure: ExistCountry
     D* Description: Checks if country code exists
     D*=====================================================================
     P ExistCountry    B                   EXPORT
     D ExistCountry    PI              N
     D  P_COID                        2A   CONST

     /free
         if not %open(COUNTRY);
           open COUNTRY;
         endif;
          K_COID =  P_COID;
          chain K_COID COUNTRY;
          return %found(COUNTRY);
     /end-free
     P ExistCountry    E