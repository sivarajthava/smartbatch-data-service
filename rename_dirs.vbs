' VBScript to rename directories from adl to data
' Run this with: cscript rename_dirs.vbs

Set fso = CreateObject("Scripting.FileSystemObject")

Dim success
success = True

WScript.Echo "========================================="
WScript.Echo "Package Migration: adl to data"
WScript.Echo "========================================="
WScript.Echo ""

' Main source directory rename
WScript.Echo "Renaming main source directory..."
mainPath = "C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\main\java\com\smartbadge"
mainAdlPath = mainPath & "\adl"
mainDataPath = mainPath & "\data"

If fso.FolderExists(mainAdlPath) Then
    If Not fso.FolderExists(mainDataPath) Then
        fso.MoveFolder mainAdlPath, mainDataPath
        WScript.Echo "[OK] Main source directory renamed from 'adl' to 'data'"
    Else
        WScript.Echo "[ERROR] Destination directory already exists"
        success = False
    End If
Else
    WScript.Echo "[ERROR] Main source directory not found"
    success = False
End If
WScript.Echo ""

' Test source directory rename
WScript.Echo "Renaming test source directory..."
testPath = "C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\test\java\com\smartbadge"
testAdlPath = testPath & "\adl"
testDataPath = testPath & "\data"

If fso.FolderExists(testAdlPath) Then
    If Not fso.FolderExists(testDataPath) Then
        fso.MoveFolder testAdlPath, testDataPath
        WScript.Echo "[OK] Test source directory renamed from 'adl' to 'data'"
    Else
        WScript.Echo "[ERROR] Destination directory already exists"
        success = False
    End If
Else
    WScript.Echo "[ERROR] Test source directory not found"
    success = False
End If
WScript.Echo ""

WScript.Echo "========================================="
If success Then
    WScript.Echo "Migration complete!"
Else
    WScript.Echo "Migration failed. See errors above."
End If
WScript.Echo "========================================="

Set fso = Nothing
