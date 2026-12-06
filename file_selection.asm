.data

askFile BYTE "Enter file name: ",0

.code

SelectFile PROC

    mov edx, OFFSET askFile
    call WriteString
    call Crlf
    call Crlf

    mov edx, OFFSET fileName
    mov ecx, 259
    call ReadString

    mov fileNameLength, eax

    call Crlf

    ret

SelectFile ENDP

LoadFileName PROC

    mov edx, OFFSET recordName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je NoRecord

    mov sourceHandle, eax

    mov eax, sourceHandle
    mov edx, OFFSET fileName
    mov ecx, 259

    call ReadFromFile

    mov fileNameLength, eax
    mov fileName[eax], 0

    mov eax, sourceHandle
    call CloseFile

    cmp fileNameLength, 0
    je NoRecord

    mov eax, 1
    ret

NoRecord:

    mov fileNameLength, 0
    mov fileName[0], 0

    mov eax, 0
    ret

LoadFileName ENDP