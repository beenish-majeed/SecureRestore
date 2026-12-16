# SecureRestore

SecureRestore is a file backup and recovery system designed to safeguard important files. It enables users to create backups, monitor selected files, restore data from saved copies, and maintain a comprehensive record of backup activity through a streamlined, menu-driven interface.

## Overview

SecureRestore delivers a structured approach to data protection. Users can perform manual or automated backups, monitor files of interest, recover data when required, and review or report on system activity. The project showcases core principles of file handling, backup management, file monitoring, and data recovery, implemented at a low level.

## Key Features

- **Manual Backup:** Create an on-demand backup of a selected file.
- **Automatic Backup:** Execute the backup process without manual intervention.
- **File Monitoring:** Track a selected file for monitoring purposes.
- **File Restoration:** Recover a file from its most recent saved backup.
- **Backup History:** Review a chronological log of all backup activity.
- **Report Generation:** Produce a summary report of system activity.
- **Backup Deletion:** Remove stored backup data.
- **System Reset:** Clear all SecureRestore data and return the system to its initial state.
- **Exit:** Terminate the application safely.

## Getting Started

1. Open the SecureRestore project in Visual Studio.
2. Confirm that the required build and runtime environment is properly configured.
3. Open `main.asm`.
4. Build and run the project.
5. The main menu will appear upon successful launch.

## Usage

1. Select a desired operation from the main menu by entering its corresponding number.
2. When prompted, provide the required file name or file path.
3. Follow the on-screen instructions to complete the operation.
4. Review the backup history or generate a report as needed.
5. Select **Exit** to close the application.

## Important Notes

- Always provide a valid file path when selecting a file.
- Ensure all project data files remain in the designated project directory.
- Avoid manually modifying backup or record files while the application is running.
- **System Reset** removes only SecureRestore data. Original user files are never affected.

## Project Objective

SecureRestore serves as a practical demonstration of file handling, backup management, file monitoring, and recovery concepts, illustrating how these systems can be built using assembly language.