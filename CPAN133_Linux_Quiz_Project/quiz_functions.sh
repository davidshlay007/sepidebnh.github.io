#!/bin/bash
# Functions used by the Linux Quiz Application.

show_instructions() {
    echo
    echo "INSTRUCTIONS"
    echo "------------"
    echo "1. Choose Start Quiz from the main menu."
    echo "2. Each question has four choices: A, B, C, and D."
    echo "3. Type the letter of your answer and press Enter."
    echo "4. Each correct answer is worth one point."
    echo "5. Your final score and percentage will be displayed."
    echo "6. You can return to the menu or play again."
    echo
    read -r -p "Press Enter to return to the menu..."
}

show_last_score() {
    echo
    if [ -n "$LAST_SCORE" ]; then
        echo "Your last score: $LAST_SCORE/$TOTAL_QUESTIONS ($LAST_PERCENT%)"
    else
        echo "You have not completed a quiz yet."
    fi
    echo
    read -r -p "Press Enter to return to the menu..."
}

ask_question() {
    local number="$1"
    local answer

    echo
    echo "Question $((number + 1)):"
    echo "${QUESTIONS[$number]}"
    echo "A) ${CHOICE_A[$number]}"
    echo "B) ${CHOICE_B[$number]}"
    echo "C) ${CHOICE_C[$number]}"
    echo "D) ${CHOICE_D[$number]}"

    while true; do
        read -r -p "Your answer (A/B/C/D): " answer
        answer=$(printf '%s' "$answer" | tr '[:lower:]' '[:upper:]')
        case "$answer" in
            A|B|C|D) break ;;
            *) echo "Invalid choice. Please enter A, B, C, or D." ;;
        esac
    done

    if [ "$answer" = "${ANSWERS[$number]}" ]; then
        echo "Correct!"
        return 0
    else
        echo "Incorrect. The correct answer is ${ANSWERS[$number]}."
        return 1
    fi
}

start_quiz() {
    local i
    local score=0
    local percentage

    echo
    echo "Starting the Linux Quiz..."
    for ((i=0; i<TOTAL_QUESTIONS; i++)); do
        if ask_question "$i"; then
            score=$((score + 1))
        fi
    done

    percentage=$((score * 100 / TOTAL_QUESTIONS))
    LAST_SCORE="$score"
    LAST_PERCENT="$percentage"

    echo
    echo "QUIZ RESULTS"
    echo "------------"
    echo "Score: $score/$TOTAL_QUESTIONS"
    echo "Percentage: $percentage%"
    if [ "$percentage" -ge 60 ]; then
        echo "Result: PASS"
    else
        echo "Result: TRY AGAIN"
    fi
    echo
}

show_menu() {
    echo
    echo "=============================="
    echo "       LINUX QUIZ APP"
    echo "=============================="
    echo "1. Start Quiz"
    echo "2. View Instructions"
    echo "3. View Last Score"
    echo "4. Exit"
    echo "=============================="
}
