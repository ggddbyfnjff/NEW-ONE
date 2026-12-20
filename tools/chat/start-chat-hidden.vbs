' dsh-chat hidden launcher: starts the local chat server without a console window,
' waits until the local page is ready, then opens the browser.
Option Explicit
Dim fso, sh, base
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
base = fso.GetParentFolderName(WScript.ScriptFullName)

If Not fso.FileExists(base & "\token.txt") Then
  MsgBox "token.txt not found in:" & vbCrLf & base, 48, "dsh-chat"
  WScript.Quit 1
End If

sh.CurrentDirectory = base
sh.Run "node """ & base & "\server.js""", 0, False
sh.Run "powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & base & "\open-chat.ps1"" -Port 3210", 0, False
