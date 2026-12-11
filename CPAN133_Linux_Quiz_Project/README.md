# Linux Quiz Application

## Project
CPAN133 Operating Systems - Bash Scripting Group Project

## Purpose
The Linux Quiz Application helps students practise basic Linux commands and
shell concepts through a multiple-choice quiz.

## Features
- Interactive menu
- Ten Linux command questions
- Four answer choices for each question
- Input validation for menu selections and answers
- Automatic score and percentage calculation
- Pass result for a score of 60% or higher
- Instructions screen
- Last-score screen
- Command-line arguments: `--help`, `--version`, and `--quick`

## Files
- `quiz.sh` - Main program and menu; processes command-line arguments.
- `questions.sh` - Stores quiz questions, choices, and correct answers.
- `quiz_functions.sh` - Contains the menu, instructions, question, and scoring functions.
- `test-results.txt` - Summary of functionality and tests.

## Requirements
- macOS Terminal or a Linux terminal
- Bash

## How to run
Open Terminal and move into this folder:

```bash
cd CPAN133_Linux_Quiz_Project
chmod +x quiz.sh
./quiz.sh
```

## Command-line options

```bash
./quiz.sh --help
./quiz.sh --version
./quiz.sh --quick
```

`--quick` starts the quiz immediately without showing the menu.

## How to play
Choose option 1 from the menu. Read each question and enter A, B, C, or D.
The program displays whether each answer is correct. At the end, it displays
the score, percentage, and result.

## GitHub
These files are stored in the `CPAN133_Linux_Quiz_Project` folder of the team repository.
