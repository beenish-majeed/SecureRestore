.data

backupDone BYTE "Backup created successfully.",0
backupError BYTE "Backup failed.",0
noFile BYTE "No saved file found.",0
recordFailed BYTE "Could not save file record.",0

.code

CreateBackup PROC

    call SelectFile

    call CopyFileToBackup

    cmp eax, 0
    je BackupFailed

    call SaveFileName

    cmp eax, 0
    je RecordError

    call LogBackup

    mov edx, OFFSET backupDone
    call WriteString
    call Crlf

    ret

BackupFailed:

    mov edx, OFFSET backupError
    call WriteString
    call Crlf

    ret

RecordError:

    mov edx, OFFSET recordFailed
    call WriteString
    call Crlf

    ret

CreateBackup ENDP

AutoBackup PROC

    call LoadFileName

    cmp eax, 0
    je NoSavedFile

    call CopyFileToBackup

    cmp eax, 0
    je AutoFailed

    call LogBackup

    mov edx, OFFSET backupDone
    call WriteString
    call Crlf

    ret

NoSavedFile:
    mov edx, OFFSET noFile
    call WriteString
    call Crlf
    ret

AutoFailed:
    mov edx, OFFSET backupError
    call WriteString
    call Crlf
    ret

AutoBackup ENDP

SaveFileName PROC

    mov edx, OFFSET recordName
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je SaveFailed

    mov destHandle, eax

    mov eax, destHandle
    mov edx, OFFSET fileName
    mov ecx, fileNameLength

    call WriteToFile

    mov eax, destHandle
    call CloseFile

    mov eax, 1
    ret

SaveFailed:

    mov eax, 0
    ret

SaveFileName ENDP

CopyFileToBackup PROC

    mov edx, OFFSET fileName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je CopyFailed

    mov sourceHandle, eax

    mov edx, OFFSET backupName
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je CloseSource

    mov destHandle, eax

CopyAgain:

    mov eax, sourceHandle
    mov edx, OFFSET fileData
    mov ecx, 4096

    call ReadFromFile

    cmp eax, 0
    je CopyFinished

    mov readCount, eax

    mov eax, destHandle
    mov edx, OFFSET fileData
    mov ecx, readCount

    call WriteToFile

    jmp CopyAgain

CopyFinished:

    mov eax, sourceHandle
    call CloseFile

    mov eax, destHandle
    call CloseFile

    mov eax, 1
    ret

CloseSource:

    mov eax, sourceHandle
    call CloseFile

CopyFailed:

    mov eax, 0
    ret

CopyFileToBackup ENDP