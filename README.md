# Automated Birthday Deployment Protocol (ABDP)
**Version 2.1.0 (Visuals Update)**  
*Alistair L.*  
*Date: January 2026*

## Description
This repository contains a CLI utility designed to deploy joy, ASCII art, and a visual particle system to high-priority targets. It utilizes a hybrid architecture, leveraging **Bash** for initialization/environment checks and **Python (Pygame)** for the graphical celebration event.

## Prerequisites
Before deploying the protocol, ensure the host machine meets the following requirements:

- **Bash Shell**: Standard terminal environment (Linux/macOS/Git Bash).
- **Python 3.x**: Required for the visual interface.
- **Audio Hardware**: Speakers or headphones for audio output.

## Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/AlistairL1/Birthday.git
cd Birthday
```
### 2. Install Python Dependencies
The visualize requires the `pygame` library
```bash
python3 -m pip install -r requirements.txt
```
### 4. Permissions
Grant execution rights to the shell script.
```bash
chmod +x birthday.sh
```

## Usage

### Option A: The Shell Experience
Run the script with your name as the argument:
```bash
./birthday.sh [YOUR_NAME]
```
_Note: Result works with names already registered (for now, Justin and Erwann)._

### Option B: The 🐍 Experience
If you wish to bypass the terminal animation and skip directly to the windowed confetti and music mode.
```bash
python3 birthday.py [NAME]
```
_Note: Result works with any name._

### Configuration Details
- **Music Timing:** The Python script is configured to start the music track at the 0:25 mark.
- **Duration:** The visual window will automatically close after 30 seconds.

### Troubleshooting
- **Module not found `pygame`:** Run `pip install -r requirements.txt` to ensure the library is installed.
- **Permission Denied:** Run `chmod +x birthday.sh`
