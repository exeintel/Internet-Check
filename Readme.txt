================================================================================
                           INTERNET CHECK
                           Version 1.0
                         Developer: ExEintel
================================================================================

DESCRIPTION
-----------
Internet Check is a lightweight Windows utility that quickly determines 
whether your computer has an active internet connection.

Upon launch, the program requests administrator privileges and displays 
one of the following status messages:

  Error 0 - Internet connection is available
  Error 1 - No internet connection  
  Error 2 - Unable to determine connection status

================================================================================

SYSTEM REQUIREMENTS
-------------------
- Windows 7/8/10/11
- Windows Script Host (WSH) enabled
- Administrator privileges (auto-elevated)

================================================================================

USAGE
-----
1. Double-click InternetCheck.vbs to run
2. Click "Yes" when Windows asks for administrator privileges
3. View the result in the message box

================================================================================

TECHNICAL DOCUMENTATION
-----------------------

CHECK METHOD:
The utility performs HTTP GET requests to reliable internet endpoints:
- Primary: https://www.google.com/generate_204
- Fallback: http://www.msftconnecttest.com/connecttest.txt

ERROR CODES:
  0 - Success: HTTP 200-399 response received
  1 - No Connection: Request failed or timeout
  2 - Unknown: Script error or component failure

ADMINISTRATOR PRIVILEGES:
Required for accurate network adapter status detection and to bypass 
certain Windows UAC restrictions on network queries.

DEPENDENCIES:
- Microsoft.XMLHTTP or MSXML2.XMLHTTP COM object
- Windows Management Instrumentation (WMI)

================================================================================

FILES
-----
InternetCheck.vbs    - Main executable script
Readme.txt           - This documentation file

================================================================================

LICENSE
-------
Freeware. Use at your own risk. ExEintel is not responsible for any 
damages caused by this software.

================================================================================