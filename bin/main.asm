INCLUDE C:\Users\beeni\.vscode\extensions\istareatscreens.masm-runner-1.0.0\native\irvine\Irvine32.inc

.data

fileName BYTE 260 DUP(0)
backupName BYTE "backup.dat",0
recordName BYTE "file_records.txt",0
historyName BYTE "backup_history.txt",0
reportName BYTE "final_report.txt",0

fileData BYTE 4096 DUP(0)
historyData BYTE 2000 DUP(0)

sourceHandle DD ?
destHandle DD ?
historyHandle DD ?
readCount DD ?
originalSize DD ?
backupSize DD ?
fileNameLength DD ?

menuTitle BYTE "===== SecureRestore Menu =====",0
option1 BYTE "1. Manual Backup",0
option2 BYTE "2. Automatic Backup",0
option3 BYTE "3. Monitor File",0
option4 BYTE "4. Restore File",0
option5 BYTE "5. View History",0
option6 BYTE "6. Generate Report",0
option7 BYTE "7. Delete All Data",0
option0 BYTE "0. Exit",0

choiceText BYTE "Enter choice: ",0
wrongText BYTE "Wrong choice.",0
confirmDelete BYTE "Are you sure you want to delete all SecureRestore data?",0
confirmChoice BYTE "Enter 1 to confirm or 0 to cancel: ",0
deleteDone BYTE "All SecureRestore data deleted successfully.",0
deleteCancel BYTE "Delete operation cancelled.",0
deleteFailed BYTE "Failed to delete all data.",0

INCLUDE file_selection.asm
INCLUDE backup.asm
INCLUDE file_detection.asm
INCLUDE monitor.asm
INCLUDE recovery.asm
INCLUDE reports.asm

.code

main PROC

Menu:
    call Crlf

    mov edx, OFFSET menuTitle
    call WriteString
    call Crlf

    mov edx, OFFSET option1
    call WriteString
    call Crlf

    mov edx, OFFSET option2
    call WriteString
    call Crlf

    mov edx, OFFSET option3
    call WriteString
    call Crlf

    mov edx, OFFSET option4
    call WriteString
    call Crlf

    mov edx, OFFSET option5
    call WriteString
    call Crlf

    mov edx, OFFSET option6
    call WriteString
    call Crlf

    mov edx, OFFSET option7
    call WriteString
    call Crlf

    mov edx, OFFSET option0
    call WriteString
    call Crlf

    call Crlf
    mov edx, OFFSET choiceText
    call WriteString

    call ReadInt
    call Crlf

    cmp eax, 1
    je Manual

    cmp eax, 2
    je Automatic

    cmp eax, 3
    je MonitorOption

    cmp eax, 4
    je Restore

    cmp eax, 5
    je History

    cmp eax, 6
    je Report

    cmp eax, 7
    je DeleteAll

    cmp eax, 0
    je Finish

    mov edx, OFFSET wrongText
    call WriteString
    call Crlf

    jmp Menu

Manual:
    call CreateBackup
    jmp Menu

Automatic:
    call AutoBackup
    jmp Menu

MonitorOption:
    call ScanFiles
    jmp Menu

Restore:
    call RestoreFile
    jmp Menu

History:
    call ViewHistory
    jmp Menu

Report:
    call GenerateReport
    jmp Menu

DeleteAll:
    call DeleteAllData
    jmp Menu

Finish:
    exit

main ENDP

DeleteAllData PROC

    mov edx, OFFSET confirmDelete
    call WriteString
    call Crlf

    mov edx, OFFSET confirmChoice
    call WriteString

    call ReadInt
    call Crlf

    cmp eax, 1
    jne CancelDelete

    mov edx, OFFSET backupName
    call CreateOutputFile
    cmp eax, INVALID_HANDLE_VALUE
    je DeleteError
    call CloseFile

    mov edx, OFFSET recordName
    call CreateOutputFile
    cmp eax, INVALID_HANDLE_VALUE
    je DeleteError
    call CloseFile

    mov edx, OFFSET historyName
    call CreateOutputFile
    cmp eax, INVALID_HANDLE_VALUE
    je DeleteError
    call CloseFile

    mov edx, OFFSET reportName
    call CreateOutputFile
    cmp eax, INVALID_HANDLE_VALUE
    je DeleteError
    call CloseFile

    mov fileNameLength, 0
    mov fileName[0], 0
    mov historyData[0], 0

    mov edx, OFFSET deleteDone
    call WriteString
    call Crlf
    ret

CancelDelete:
    mov edx, OFFSET deleteCancel
    call WriteString
    call Crlf
    ret

DeleteError:
    mov edx, OFFSET deleteFailed
    call WriteString
    call Crlf
    ret

DeleteAllData ENDP

END main