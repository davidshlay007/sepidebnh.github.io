#!/bin/bash
# Linux quiz questions and answers.
# Keep this file in the same folder as quiz.sh.

QUESTIONS=(
    "Which command displays the current working directory?"
    "Which command lists files, including hidden files?"
    "Which command changes file permissions?"
    "Which symbol sends command output to a file and overwrites it?"
    "Which command searches for text inside a file?"
    "Which command displays the first lines of a file?"
    "Which command shows the running processes?"
    "Which command changes to the home directory?"
    "Which command counts lines, words, and characters?"
    "Which command is used to run a shell script when it has execute permission?"
)

CHOICE_A=("pwd" "ls -a" "chmod" ">" "grep" "head" "ps" "cd ~" "wc" "./script.sh")
CHOICE_B=("whoami" "mkdir" "chown" ">>" "find" "tail" "jobs" "cd /" "sort" "bash script.sh")
CHOICE_C=("where" "ls -l" "touch" "|" "cat" "less" "kill" "cd .." "cut" "open script.sh")
CHOICE_D=("path" "dir" "rm" "<" "echo" "more" "top" "cd -" "uniq" "source script.sh")

ANSWERS=("A" "A" "A" "A" "A" "A" "A" "A" "A" "A")
