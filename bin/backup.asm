INCLUDE c:\Users\beeni\.vscode\extensions\istareatscreens.masm-runner-1.0.0\native\irvine\Irvine32.inc

.data
a DWORD 20
b DWORD 10
c1 DWORD 5
result DWORD ?
readVal DWORD ?
fileName BYTE "result.txt",0
fileHandle DWORD ?
msgResult BYTE "Result (a+b)/c = ",0
msgRead BYTE "Value read from file = ",0
msgZero BYTE "Error: division by zero",0
msgFileErr BYTE "Error: file operation failed",0

.code
main PROC
    call CalcDivide
    mov result, eax
    call SaveResult
    mov edx, OFFSET msgResult
    call WriteString
    mov eax, result
    call WriteInt
    call Crlf
    call ReadResult
    mov edx, OFFSET msgRead
    call WriteString
    mov eax, readVal
    call WriteInt
    call Crlf
    exit
main ENDP

CalcDivide PROC
    cmp c1, 0
    je DivZero
    mov eax, a
    add eax, b
    cdq
    div c1
    ret
DivZero:
    mov edx, OFFSET msgZero
    call WriteString
    call Crlf
    mov eax, 0
    ret
CalcDivide ENDP

SaveResult PROC
    mov edx, OFFSET fileName
    call CreateOutputFile
    cmp eax, INVALID_HANDLE_VALUE
    je SaveFail
    mov fileHandle, eax
    mov edx, OFFSET result
    mov ecx, 4
    mov eax, fileHandle
    call WriteToFile
    mov eax, fileHandle
    call CloseFile
    ret
SaveFail:
    mov edx, OFFSET msgFileErr
    call WriteString
    call Crlf
    ret
SaveResult ENDP

ReadResult PROC
    mov edx, OFFSET fileName
    call OpenInputFile
    cmp eax, INVALID_HANDLE_VALUE
    je ReadFail
    mov fileHandle, eax
    mov edx, OFFSET readVal
    mov ecx, 4
    mov eax, fileHandle
    call ReadFromFile
    mov eax, fileHandle
    call CloseFile
    ret
ReadFail:
    mov edx, OFFSET msgFileErr
    call WriteString
    call Crlf
    mov readVal, 0
    ret
ReadResult ENDP

END main