.data

backupActivity BYTE "Backup completed successfully.",0
restoreActivity BYTE "File restored successfully.",0
reportTitle BYTE "SECURERESTORE REPORT - ",0
reportFileText BYTE " - Backup: backup.dat - ",0
reportHistoryText BYTE "Latest activity: ",0
reportDone BYTE "Report created successfully.",0
reportFailed BYTE "Report creation failed.",0

.code

LogBackup PROC

    mov edx, OFFSET historyName
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je LogEnd
    mov historyHandle, eax

    mov edx, OFFSET backupActivity
    call Str_length

    mov ecx, eax
    mov eax, historyHandle
    mov edx, OFFSET backupActivity
    call WriteToFile

    mov eax, historyHandle
    call CloseFile

LogEnd:
    ret

LogBackup ENDP

LogRestore PROC

    mov edx, OFFSET historyName
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je RestoreLogEnd
    mov historyHandle, eax

    mov edx, OFFSET restoreActivity
    call Str_length

    mov ecx, eax
    mov eax, historyHandle
    mov edx, OFFSET restoreActivity
    call WriteToFile

    mov eax, historyHandle
    call CloseFile

RestoreLogEnd:
    ret

LogRestore ENDP

GenerateReport PROC

    mov edx, OFFSET reportName
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je ReportError
    mov destHandle, eax

    mov edx, OFFSET reportTitle
    call Str_length

    mov ecx, eax
    mov eax, destHandle
    mov edx, OFFSET reportTitle

    call WriteToFile
    call LoadFileName

    cmp eax, 0
    je NoProtectedFile

    mov edx, OFFSET fileName
    call Str_length

    mov ecx, eax
    mov eax, destHandle
    mov edx, OFFSET fileName
    call WriteToFile
    jmp ContinueReport

NoProtectedFile:

    mov edx, OFFSET noRecord
    call Str_length

    mov ecx, eax
    mov eax, destHandle
    mov edx, OFFSET noRecord
    call WriteToFile

ContinueReport:

    mov edx, OFFSET reportFileText
    call Str_length

    mov ecx, eax
    mov eax, destHandle
    mov edx, OFFSET reportFileText
    call WriteToFile

    mov edx, OFFSET reportHistoryText
    call Str_length

    mov ecx, eax
    mov eax, destHandle
    mov edx, OFFSET reportHistoryText
    call WriteToFile

    mov edx, OFFSET historyName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je NoActivity

    mov sourceHandle, eax

    mov edx, OFFSET historyData
    mov ecx, 1999
    mov eax, sourceHandle

    call ReadFromFile
    mov readCount, eax

    mov eax, sourceHandle
    call CloseFile

    cmp readCount, 0
    je NoActivity

    mov eax, destHandle
    mov edx, OFFSET historyData
    mov ecx, readCount

    call WriteToFile
    jmp ReportFinished

NoActivity:

    mov edx, OFFSET noActivity
    call Str_length

    mov ecx, eax
    mov eax, destHandle
    mov edx, OFFSET noActivity
    call WriteToFile

ReportFinished:

    mov eax, destHandle
    call CloseFile

    mov edx, OFFSET reportDone
    call WriteString
    call Crlf
    ret

ReportError:

    mov edx, OFFSET reportFailed
    call WriteString
    call Crlf
    ret

GenerateReport ENDP