.data

missingText BYTE "File is missing.",0
sameText BYTE "File is same as backup.",0
differentText BYTE "File is modified.",0
noBackup BYTE "Backup file is missing.",0
noRecord BYTE "No file record found.",0

originalByte BYTE ?
backupByte BYTE ?

.code

DetectFile PROC

    call LoadFileName

    cmp eax, 0
    je NoSavedRecord

    mov edx, OFFSET fileName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je FileMissing

    mov sourceHandle, eax

    mov edx, OFFSET backupName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je BackupMissing

    mov destHandle, eax

CompareAgain:

    mov eax, sourceHandle
    mov edx, OFFSET originalByte
    mov ecx, 1
    call ReadFromFile

    mov readCount, eax

    mov eax, destHandle
    mov edx, OFFSET backupByte
    mov ecx, 1
    call ReadFromFile

    cmp eax, readCount
    jne Different

    cmp eax, 0
    je Same

    mov al, originalByte
    cmp al, backupByte
    jne Different

    jmp CompareAgain

Same:

    mov eax, sourceHandle
    call CloseFile

    mov eax, destHandle
    call CloseFile

    mov edx, OFFSET sameText
    call WriteString
    call Crlf

    ret

Different:

    mov eax, sourceHandle
    call CloseFile

    mov eax, destHandle
    call CloseFile

    mov edx, OFFSET differentText
    call WriteString
    call Crlf

    ret

FileMissing:

    mov edx, OFFSET missingText
    call WriteString
    call Crlf

    ret

BackupMissing:

    mov eax, sourceHandle
    call CloseFile

    mov edx, OFFSET noBackup
    call WriteString
    call Crlf

    ret

NoSavedRecord:

    mov edx, OFFSET noRecord
    call WriteString
    call Crlf

    ret

DetectFile ENDP