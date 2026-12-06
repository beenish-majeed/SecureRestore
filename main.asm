INCLUDE Irvine32.inc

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
option0 BYTE "0. Exit",0

choiceText BYTE "Enter choice: ",0
wrongText BYTE "Wrong choice.",0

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

Finish:
    exit

main ENDP

END main