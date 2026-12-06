Set WshShell = CreateObject("WScript.Shell")
Set FSO = CreateObject("Scripting.FileSystemObject")
ProjectDir = FSO.GetParentFolderName(WScript.ScriptFullName)
LocalAppData = WshShell.ExpandEnvironmentStrings("%LOCALAPPDATA%")
InstalledExe = LocalAppData & "\Programs\RUDRAX\RUDRAX.exe"
UnpackedExe = ProjectDir & "\release\win-unpacked\RUDRAX.exe"
PortableExe = ProjectDir & "\release\RUDRAX-Portable.exe"

If FSO.FileExists(InstalledExe) Then
  WshShell.CurrentDirectory = ProjectDir
  WshShell.Run """" & InstalledExe & """", 1, False
ElseIf FSO.FileExists(UnpackedExe) Then
  WshShell.CurrentDirectory = ProjectDir
  WshShell.Run """" & UnpackedExe & """", 1, False
ElseIf FSO.FileExists(PortableExe) Then
  WshShell.CurrentDirectory = ProjectDir
  WshShell.Run """" & PortableExe & """", 1, False
Else
  Cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & ProjectDir & "\app\launch-learnos.ps1"""
  WshShell.Run Cmd, 0, False
End If
