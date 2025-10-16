#Script to setup a Submission reminder environment 

#Prompt the user to for their name and create a directory named {submission_reminder_{name}}

echo "Creating the Submission Reminder Environment!"
echo ""
read -p "Please enter your name: " student_name 

FOLDER="submission_reminder_${student_name}"

mkdir -p "$FOLDER"

# Setting up the subfolders in the Submission_Reminder Directory

mkdir -p "$FOLDER/app"
mkdir -p "$FOLDER/modules"
mkdir -p "$FOLDER/assets"
mkdir -p "$FOLDER/config"

#Populating The Files for Submission_Reminder App

#Adding the provided content in reminder.sh

cat > "$FOLDER/app/reminder.sh" << "EOF"
#!/bin/bash

# Source environment variables and helper functions
source ./config/config.env
source ./modules/functions.sh

# Path to the submissions file
submissions_file="./assets/submissions.txt"

# Print remaining time and run the reminder function
echo "Assignment: $ASSIGNMENT"
echo "Days remaining to submit: $DAYS_REMAINING days"
echo "--------------------------------------------"

check_submissions $submissions_file
EOF

#Adding the provided content in functions.sh

cat > "$FOLDER/modules/functions.sh" << "EOF"
#!/bin/bash

# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=$1
    echo "Checking submissions in $submissions_file"

    # Skip the header and iterate through the lines
    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace
        student=$(echo "$student" | xargs)
        assignment=$(echo "$assignment" | xargs)
        status=$(echo "$status" | xargs)

        # Check if assignment matches and status is 'not submitted'
        if [[ "$assignment" == "$ASSIGNMENT" && "$status" == "not submitted" ]]; then
            echo "Reminder: $student has not submitted the $ASSIGNMENT assignment!"
        fi
    done < <(tail -n +2 "$submissions_file") # Skip the header
}
EOF

#Adding the provided content in config.env

cat > "$FOLDER/config/config.env" << "EOF"
# This is the config file
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
EOF

#Adding Students records in submissions.txt

cat > "$FOLDER/assets/submissions.txt" << "EOF"
student, assignment, submission status
Chinemerem, Shell Navigation, not submitted
Chiagoziem, Git, submitted
Divine, Shell Navigation, not submitted
Anissa, Shell Basics, submitted
Sheja, Git, not submitted
Bruce, Vim, submitted
James, Shell Basics, not submitted
Mugisha, Python Basics, not submitted
Kevin, Vim, not submitted
David, Python Basics, submitted
EOF


#Implementing the startup.sh script

cat > "$FOLDER/startup.sh" << "EOF"
#! /bin/bash

#This script contains logic that starts up the reminder app 
echo "Starting up Reminder app!"
reminder_env=$(find . -type f -name "reminder.sh")

cd $(dirname reminder_env)
bash $reminder_env
echo ""
EOF

#Making all files in the created Environment Executable
for file in $(find "$FOLDER" -type f -name "*.sh"); do
chmod +x $file
done