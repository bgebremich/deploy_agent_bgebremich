#!/bin/bash


# Signal Trap - handles Ctrl+C
cleanup() {
    echo "Interrupt detected! Archiving and cleaning up..."
    tar -czf "attendance_tracker_${input}_archive.tar.gz" "${PROJECT_DIR}"
    rm -rf "${PROJECT_DIR}"
    echo "Archive created and incomplete directory deleted."
    exit 1
}

trap cleanup SIGINT

#WELCOME BANNER 
echo "" 
echo " Attendance Tracker: Project Factory "
echo ""

echo "Enter project name:"
read input

PROJECT_DIR="attendance_tracker_${input}"

# Check if directory already exists
if [ -d "$PROJECT_DIR" ]; then
    echo "Error: Directory $PROJECT_DIR already exists!"
    exit 1
fi

# Create directory structure
mkdir -p "${PROJECT_DIR}/Helpers"
mkdir -p "${PROJECT_DIR}/reports"

# Copy files into correct locations
cp attendance_checker.py "${PROJECT_DIR}/"
cp assets.csv "${PROJECT_DIR}/Helpers/"
cp config.json "${PROJECT_DIR}/Helpers/"
cp reports.log "${PROJECT_DIR}/reports/"


# Dynamic Configuration
echo "Do you want to update attendance thresholds? (yes/no):"
read update_config

if [ "$update_config" == "yes" ]; then
    echo "Enter Warning threshold (default 75):"
    read warning
    echo "Enter Failure threshold (default 50):"
    read failure

    # Validate input is numeric
    if [[ "$warning" =~ ^[0-9]+$ ]] && [[ "$failure" =~ ^[0-9]+$ ]]; then
        sed -i "s/\"warning\": [0-9]*/\"warning\": $warning/" "${PROJECT_DIR}/Helpers/config.json"
        sed -i "s/\"failure\": [0-9]*/\"failure\": $failure/" "${PROJECT_DIR}/Helpers/config.json"
        echo "Thresholds updated successfully!"
    else
        echo "Invalid input! Keeping default values."
    fi
fi
# Environment Validation
echo "Running health check..."
if python3 --version 2>/dev/null; then
    echo "Python3 is installed - Health check passed!"
else
    echo "Warning: Python3 is not installed on this system."
fi
# Verify directory structure
echo "Verifying directory structure..."
if [ -d "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR/Helpers" ] && [ -d "$PROJECT_DIR/reports" ]; then
    echo "Structure verified successfully!"
else
    echo "Error: Structure verification failed!"
fi
echo "Project directory created successfully!"
