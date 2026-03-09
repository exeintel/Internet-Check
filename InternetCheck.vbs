'=============================================================================
' Internet Check
' Developer: ExEintel
' Description: Mini utility to check internet connectivity
'=============================================================================

Option Explicit

' Check if running as administrator
If Not IsAdmin() Then
    ' Relaunch as administrator
    Dim objShell
    Set objShell = CreateObject("Shell.Application")
    objShell.ShellExecute "wscript.exe", """" & WScript.ScriptFullName & """", "", "runas", 1
    WScript.Quit
End If

' Main program
Dim result
result = CheckInternet()

Select Case result
    Case 0
        MsgBox "Error 0 - Internet connection is available", vbInformation, "Internet Check"
    Case 1
        MsgBox "Error 1 - No internet connection", vbExclamation, "Internet Check"
    Case 2
        MsgBox "Error 2 - Unable to determine connection status", vbCritical, "Internet Check"
End Select

WScript.Quit

'=============================================================================
' FUNCTIONS
'=============================================================================

Function IsAdmin()
    On Error Resume Next
    Dim objShell, objNetwork, strComputer, objWMIService, colItems, objItem
    
    Set objShell = CreateObject("WScript.Shell")
    Set objNetwork = CreateObject("WScript.Network")
    strComputer = objNetwork.ComputerName
    
    Set objWMIService = GetObject("winmgmts:\\" & strComputer & "\root\cimv2")
    Set colItems = objWMIService.ExecQuery("Select * from Win32_Group where SID='S-1-5-32-544'",,48)
    
    For Each objItem in colItems
        If objItem.Name = "Administrators" Then
            IsAdmin = True
            Exit Function
        End If
    Next
    
    IsAdmin = False
End Function

Function CheckInternet()
    On Error Resume Next
    
    Dim objHTTP, strURL, intStatus
    
    ' Try to connect to reliable servers
    strURL = "https://www.google.com/generate_204"
    
    Set objHTTP = CreateObject("Microsoft.XMLHTTP")
    
    If Err.Number <> 0 Then
        ' Try alternative object
        Err.Clear
        Set objHTTP = CreateObject("MSXML2.XMLHTTP")
        If Err.Number <> 0 Then
            CheckInternet = 2  ' Unable to determine
            Exit Function
        End If
    End If
    
    ' Open connection with timeout
    objHTTP.Open "GET", strURL, False
    objHTTP.setRequestHeader "User-Agent", "InternetCheck/1.0"
    objHTTP.Send
    
    ' Check for errors
    If Err.Number <> 0 Then
        Err.Clear
        ' Try alternative URL
        strURL = "http://www.msftconnecttest.com/connecttest.txt"
        
        Set objHTTP = Nothing
        Set objHTTP = CreateObject("Microsoft.XMLHTTP")
        objHTTP.Open "GET", strURL, False
        objHTTP.Send
        
        If Err.Number <> 0 Then
            CheckInternet = 1  ' No internet
            Exit Function
        End If
    End If
    
    ' Check response status
    intStatus = objHTTP.Status
    
    If intStatus >= 200 And intStatus < 400 Then
        CheckInternet = 0  ' Internet available
    Else
        CheckInternet = 1  ' No internet
    End If
    
    Set objHTTP = Nothing
End Function