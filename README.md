# SecureRestore

SecureRestore is a file backup and recovery system for protecting important files. It lets users create backups, monitor selected files, restore data from saved copies, and review a record of backup activity through a menu-driven interface.

## Overview

SecureRestore provides a structured approach to data protection. Users can create manual or automatic backups, monitor files of interest, recover data when needed, and review or report on system activity. The project demonstrates core concepts of file handling, backup management, file monitoring, and data recovery, implemented in assembly language.

## Key Features

- **Manual Backup:** Create an on-demand backup of a selected file.
- **Automatic Backup:** Run the backup process without manual intervention.
- **File Monitoring:** Track a selected file.
- **File Restoration:** Recover a file from its most recent backup.
- **Backup History:** View a chronological log of all backup activity.
- **Report Generation:** Generate a summary of system activity.
- **Backup Deletion:** Remove stored backup data.
- **System Reset:** Clear all SecureRestore data and return the system to its initial state.
- **Exit:** Close the application.

## Getting Started

1. Open the SecureRestore project in Visual Studio.
2. Confirm that the build and runtime environment is configured correctly.
3. Open `main.asm`.
4. Build and run the project.
5. The main menu appears after the application starts.

## Usage

1. Select an operation from the main menu by entering its number.
2. When prompted, enter the required file name or file path.
3. Follow the on-screen instructions to complete the operation.
4. Review the backup history or generate a report as needed.
5. Select **Exit** to close the application.

## Important Notes

- Always enter a valid file path when selecting a file.
- Keep all project data files in the designated project directory.
- Do not manually edit backup or record files while the application is running.
- **System Reset** removes only SecureRestore data. Original user files are not affected.

## Project Objective

SecureRestore demonstrates file handling, backup management, file monitoring, and recovery concepts, and shows how these systems can be built in assembly language.