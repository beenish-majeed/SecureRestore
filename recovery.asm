.data

restoreDone BYTE "File restored successfully.",0
restoreFailed BYTE "Restoration failed.",0
historyTitle BYTE "--- Activity History ---",0
historyMissing BYTE "History not found.",0

.code

RestoreFile PROC

    call LoadFileName

    cmp eax, 0
    je RestoreError

    mov edx, OFFSET backupName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je RestoreError

    mov sourceHandle, eax

    mov edx, OFFSET fileName
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je CloseBackup

    mov destHandle, eax

RestoreAgain:

    mov eax, sourceHandle
    mov edx, OFFSET fileData
    mov ecx, 4096

    call ReadFromFile

    cmp eax, 0
    je RestoreFinished

    mov readCount, eax

    mov eax, destHandle
    mov edx, OFFSET fileData
    mov ecx, readCount

    call WriteToFile

    jmp RestoreAgain

RestoreFinished:

    mov eax, sourceHandle
    call CloseFile

    mov eax, destHandle
    call CloseFile

    call LogRestore

    mov edx, OFFSET restoreDone
    call WriteString
    call Crlf

    ret

CloseBackup:

    mov eax, sourceHandle
    call CloseFile

RestoreError:

    mov edx, OFFSET restoreFailed
    call WriteString
    call Crlf

    ret

RestoreFile ENDP


ViewHistory PROC

    mov edx, OFFSET historyName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je NoHistory

    mov sourceHandle, eax

    mov edx, OFFSET historyData
    mov ecx, 1999
    mov eax, sourceHandle

    call ReadFromFile

    cmp eax, 0
    je CloseNoHistory

    mov historyData[eax], 0

    mov edx, OFFSET historyTitle
    call WriteString
    call Crlf

    mov edx, OFFSET historyData
    call WriteString
    call Crlf

    mov eax, sourceHandle
    call CloseFile

    ret

CloseNoHistory:

    mov eax, sourceHandle
    call CloseFile

NoHistory:

    mov edx, OFFSET historyMissing
    call WriteString
    call Crlf

    ret

ViewHistory ENDP