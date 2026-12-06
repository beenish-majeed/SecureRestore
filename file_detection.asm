.data

missingText BYTE "File is missing.",0
sameText BYTE "File size is same.",0
differentText BYTE "File may be modified.",0
noBackup BYTE "Backup file is missing.",0
noRecord BYTE "No file record found.",0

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

    call GetFileSize
    mov originalSize, eax

    mov eax, sourceHandle
    call CloseFile

    mov edx, OFFSET backupName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je BackupMissing

    mov sourceHandle, eax

    call GetFileSize
    mov backupSize, eax

    mov eax, sourceHandle
    call CloseFile

    mov eax, originalSize

    cmp eax, backupSize
    je Same

    mov edx, OFFSET differentText
    call WriteString
    call Crlf

    ret

Same:

    mov edx, OFFSET sameText
    call WriteString
    call Crlf

    ret

FileMissing:

    mov edx, OFFSET missingText
    call WriteString
    call Crlf

    ret

BackupMissing:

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