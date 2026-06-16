Project : Automated Project Bootstrapping $ Process Managment

- This shell script project automates the setup of a Student Attendance Tracker. 
It does this by doing everything for you instead of manually creating folders and files.
From building the directory structure to configuring seetings and validationg your environment.

- This shell script runs on a linux oparationg system and the requirments are Git Bash or any Linux terminal. Additionally python3 was installed on the system for this. 

- To run this, you first need to clone this repository, followed by navigating into the project folder. After doing this you should make the script executable: which is chmod +x setup_project.sh.
After doing this the script should be able to run using bash setup_project.sh. And don't forget to give it a name when prompted and choosing whether to uptade the attendace thresholds.

- After doing all of that a directory called attendance_tracker_{yourname} is created. This directory contains the following;  attendance_checker.py in the root, Helpers/ folder with config.json and assets.csv, and lastly reports/ folder with reports.log

- PS: If the tresholds are updated, then the config.json file will also reflect this new warning and failure values entered by the user.

- After doing all of this, simply press CTRL+C at any point while the script is still running. The script will automatically catch this signal, it will then bundle into an archive which is called attendance_tracker_{input}_archive.tar.gz. Once that happens, it will then delete the incomplete folder, and exit cleanly. 

- The script checks if Python3 is installed using python3 --version.
A success message is shown if found, or a warning if it is missing 

- https://drive.google.com/file/d/1SjwLn0WruAVcHWHkJ7DZkqLWMBt9b7W6/view?usp=sharing
