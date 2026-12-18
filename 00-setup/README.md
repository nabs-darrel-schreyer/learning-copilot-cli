# GitHub Copilot Setup

In the lesson we will learn how to get up and running with GitHub Copilot. We will install it, log in, and test that everything works.

## Installation

This lesson includes a PowerShell script at `00-setup/setup.ps1` that installs GitHub Copilot CLI using WinGet.

From the repository root, run:

```powershell
pwsh -File .\00-setup\setup.ps1
```

If your machine blocks script execution, run it only for the current terminal session:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
pwsh -File .\00-setup\setup.ps1
```

To install the prerelease build instead:

```powershell
pwsh -File .\00-setup\setup.ps1 -Prerelease
```

## What the script does

1. Checks that PowerShell is v6+ (required by Copilot CLI on Windows).
2. Verifies that `winget` exists.
3. Installs `GitHub.Copilot` (or `GitHub.Copilot.Prerelease`) with WinGet.
4. Verifies the CLI is available by running `copilot --version`.
5. Reminds you to authenticate with `/login` when you launch `copilot`.

Read through `setup.ps1` before running it so you understand each step and can modify it confidently.

## Manual alternative

```powershell
winget install GitHub.Copilot
```

If you already have it set up, then check you have the latest version.

```powershell
copilot --version
```

or just run:

```powershell
copilot update
```

## Setup

Set up the multi-line input by setting up a key binding for `shift-enter`.

```terminal
╭──────────────────────────────────────────────────────────────────────────────────────────────────╮
│  ╭─╮╭─╮                                                                                          │
│  ╰─╯╰─╯  GitHub Copilot v1.0.3                                                                   │
│  █ ▘▝ █  Describe a task to get started.                                                        │
│   ▔▔▔▔                                                                                        │
│  Tip: /skills Manage skills for enhanced capabilities                                            │
│  Copilot uses AI, so always check for mistakes.                                                  │
╰──────────────────────────────────────────────────────────────────────────────────────────────────╯

● 💡 No copilot instructions found. Run /init to generate a copilot-instructions.md file for this
  project.

╭────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ Set up terminal for multi-line input support                                                       │
│                                                                                                    │
│ Detected terminal Windows Terminal which supports multi-line input by setting up a key binding for │
│  shift+enter.                                                                                      │
│                                                                                                    │
│ Would you like to add this key binding to your terminal configuration?                             │
│                                                                                                    │
│ ❯ 1. Yes                                                                                           │
│   2. No (Esc)                                                                                      │
│                                                                                                    │
│ ↑↓ to navigate · Enter to select · Esc to cancel                                                   │
╰────────────────────────────────────────────────────────────────────────────────────────────────────╯

```

## Authentication

