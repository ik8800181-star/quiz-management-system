![Quiz Management System in C — My first project](assets/cover.svg)

# Quiz Management System

**This was my first programming project.** I built a terminal quiz in C to practice working with functions, arrays and structs. The most interesting part was keeping track of which questions each player had already answered.

[Source code](project_code.c) · [Flowchart](Project%20Flowchart.jpg) · [Presentation](PF-PROJECT-PRESENTATION%202.pptx) · [Pseudocode](project_psuedocode.odt)

## Play a round

With a C compiler and Git installed, run

```sh
git clone https://github.com/ik8800181-star/quiz-management-system.git
cd quiz-management-system
cc -std=c11 -Wall -Wextra project_code.c -o quiz
./quiz
```

| Menu | Try it |
| --- | --- |
| **4 · Create a user** | Enter `Ibrahim`. |
| **1 · Add a question** | Enter `What is 6 times 7?`, then `42`, then `10` for the points. |
| **2 · Display questions** | Check that the question appears. |
| **3 · Take the quiz** | Enter `Ibrahim` and answer `42`. |
| **5 · Display progress** | Enter `Ibrahim` to see the score and answered questions. |
| **6 · Exit** | End the session. All questions and scores are held in memory. |

## How scoring works

A `Question` stores the prompt, correct answer and points. A `User` stores a username, score and an array of answered questions. Each player gets one attempt per question. Returning players keep their points and see only unanswered questions.

The program supports **50 questions** and **100 players** per session. Use short, single-word usernames and answers. Answers are case-sensitive.

Run `sh test.sh` to check that a returning player keeps their score and another player has independent progress.

<details>
<summary>View the original program flowchart</summary>

![Original quiz program flowchart](Project%20Flowchart.jpg)

</details>
