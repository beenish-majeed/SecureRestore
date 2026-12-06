.data

askFile DB "Enter file name: ",0

.code

SelectFile PROC

    mov edx, OFFSET askFile

    call WriteString

    mov edx, OFFSET fileName

    mov ecx, 259

    call ReadString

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

    mov fileName[eax], 0

    mov eax, sourceHandle

    call CloseFile

    mov eax, 1

    ret


NoRecord:

    mov eax, 0

    ret

LoadFileName ENDP