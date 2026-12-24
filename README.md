# Task Management System

A small command-line task manager written in C. It keeps tasks in a plain text file and uses only the C standard library.

## Build

You need `gcc` and `make`.

```bash
make
```

This creates a program called `task` (`task.exe` on Windows). `make clean` removes it.

## Use

```bash
./task init tasks.txt
./task add tasks.txt "Buy milk"
./task add tasks.txt "Finish report"
./task list tasks.txt
```

The last command prints:

```text
1. [ ] Buy milk
2. [ ] Finish report
```

| Command | What it does |
|---|---|
| `task init <path>` | Creates the task file, or opens it if it exists |
| `task add <path> <text>` | Adds a task of up to 255 characters |
| `task list <path>` | Lists every task with its number |

## How the code is organized

| File | Job |
|---|---|
| `src/main.c` | Starts the program |
| `src/cli.c` | Reads the command, prints results and error messages |
| `src/store.c` | Opens, writes and reads the task file |
| `src/task.c` | Checks that a task's text is valid |

## Limits

Tasks can be added and listed. They can't be marked done, edited or deleted yet.
