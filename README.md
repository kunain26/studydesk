# StudyDesk – Student Task Manager

A simple task manager for students, built for a Software Architecture project.

## Features
- Login with a name (each user has a separate task list)
- Add tasks with due date and priority (high, medium, low)
- Mark tasks as done, delete them, search and filter (All, Active, Done)
- Reminders for overdue tasks and tasks due within 2 days
- Light and dark mode, works on phones and computers

## Architecture
The code is split into three layers. Each layer only talks to the one next to it.

| Layer | Job |
|-------|-----|
| Presentation | HTML, CSS and UI code that shows tasks and handles clicks |
| Service | Business rules: validation, sorting, overdue checks, statistics |
| Storage | Saves and loads data (browser storage now, can be replaced by a database) |

## Technology
- HTML, CSS and JavaScript in a single static file (`index.html`)
- No server or build step needed
- Hosting: Nginx on AWS EC2 (or any static host)

## Run locally
Double-click `index.html` to open it in your browser.

## Deploy on AWS EC2 (Ubuntu)
1. Launch an Ubuntu EC2 instance and allow ports 22 (SSH) and 80 (HTTP) in the security group.
2. Connect with SSH and run:
   ```bash
   git clone https://github.com/YOUR-USERNAME/studydesk.git
   cd studydesk
   bash deploy-ec2.sh
   ```
3. Open `http://YOUR-EC2-PUBLIC-IP` in your browser.

## Limitations
- Tasks are stored per browser and do not sync between devices.
- Login is name-only and not secure.

## Future work
Shared database, real authentication, email reminders.

## Team
[Your names] · [Teacher name]
