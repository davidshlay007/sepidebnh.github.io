#!/bin/bash
# Project: Linux Quiz Application
# Course: CPAN133 Operating Systems
# Description: Interactive multiple-choice quiz about Linux commands.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/questions.sh"
. "$SCRIPT_DIR/quiz_functions.sh"

TOTAL_QUESTIONS=${#QUESTIONS[@]}
LAST_SCORE=""
LAST_PERCENT=""

show_help() {
    echo "Linux Quiz Application"
    echo "Usage: ./quiz.sh [option]"
    echo "Options:"
    echo "  --help       Display this help message"
    echo "  --version    Display application version"
    echo "  --quick      Start the quiz immediately"
}

case "$1" in
    --help|-h)
        show_help
        exit 0
        ;;
    --version|-v)
        echo "Linux Quiz Application version 1.0"
        exit 0
        ;;
    --quick)
        start_quiz
        exit 0
        ;;
    "")
        ;;
    *)
        echo "Unknown option: $1"
        show_help
        exit 1
        ;;
esac

while true; do
    show_menu
    read -r -p "Enter your choice (1-4): " menu_choice

    case "$menu_choice" in
        1) start_quiz ;;
        2) show_instructions ;;
        3) show_last_score ;;
        4)
            echo "Thank you for using the Linux Quiz Application. Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid menu choice. Please enter a number from 1 to 4."
            ;;
    esac
done
