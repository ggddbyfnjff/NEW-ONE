' dsh-chat hidden launcher: starts the local chat server without a console window,
' waits for it to listen, then opens the browser.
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
WScript.Sleep 3500
sh.Run "http://127.0.0.1:3210/", 1, False
