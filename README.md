# Submission Reminder

This project is a simple shell-based application to check for pending assignment submissions and send reminders for students that are yet to submit.

### Installation

A step by step series of examples that tell you how to get a development env running:

1. Clone the repo
2. Run the `create_environment.sh` script to set up the project structure and populate the necessary files.

You can run it with the "./create_environment.sh" command

## Usage

To run the application, execute the `startup.sh` script from within your created submission reminder directory:

You can run it with the "./startup.sh" command

This will check the `assets/submissions.txt` file and print reminders for students who have not submitted the assignment specified in `config/config.env`.

## Configuration

You can configure the assignment and the number of days remaining by editing the `config/config.env` file:

```
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
```
