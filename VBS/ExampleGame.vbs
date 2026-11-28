Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' Find the project folder (one level above this VBS folder)
projectPath = fso.GetParentFolderName(fso.GetParentFolderName(WScript.ScriptFullName))
player = projectPath & "\steam-haptics-player.exe"
sound = projectPath & "\sounds\startup-sound.mp3"

' Play the controller sound invisibly and wait for playback to finish
shell.Run """" & player & """ """ & sound & """", 0, True

' Rebuild the original game command supplied by Steam through %command%
gameCommand = ""

For i = 0 To WScript.Arguments.Count - 1
    If i > 0 Then gameCommand = gameCommand & " "
    gameCommand = gameCommand & QuoteArg(WScript.Arguments(i))
Next

' Start the original game command
If gameCommand <> "" Then
    shell.Run gameCommand, 1, True
End If

Function QuoteArg(s)
    Dim result, slashes, i, ch

    result = """"
    slashes = 0

    For i = 1 To Len(s)
        ch = Mid(s, i, 1)

        If ch = "\\" Then
            slashes = slashes + 1
        ElseIf ch = """" Then
            result = result & String(slashes * 2 + 1, "\\") & """"
            slashes = 0
        Else
            result = result & String(slashes, "\\") & ch
            slashes = 0
        End If
    Next

    result = result & String(slashes * 2, "\\") & """"
    QuoteArg = result
End Function
