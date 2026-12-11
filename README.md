# Cyber Heist Daily Puzzle

For my CSE 4095 honors conversion, I added a Daily Puzzle to Cyber Heist. It gives signed-in players a short cybersecurity or computer science challenge they can solve from the dashboard, even after finishing the campaign.

## What I added

- A dashboard button that opens the puzzle in a popup with a blurred background. Players can choose an answer, submit it, or close the popup. No coding is required.
- A Python module, `backend/daily_puzzle.py`, that generates questions from rules for five topics: suspicious email domains, file permissions, log timelines, following instructions, and binary numbers. Everyone gets the same generated puzzle each day, and it resets at midnight UTC.
- A coin reward of **5 coins on regular days** and **10 coins on randomly selected bonus days**. Players can use one hint, which reduces the reward to **2 or 5 coins**, respectively.
- Unlimited retries for wrong answers. SQLite saves hint use and completion by account, so signing in on another device cannot reset the hint or let a player earn the reward again.

## What I learned and used

- **Python and FastAPI** — I learned how to organize puzzle generators in a separate Python file and add API endpoints for loading a puzzle, revealing a hint, and submitting an answer. I kept answer checking in the backend.
- **SQLite and SQLAlchemy** — I learned how to store a shared puzzle for each date and track each player's progress separately. I also learned how to prevent two submissions made at the same time from awarding coins twice.
- **React and CSS** — I built the dashboard popup and used React state to manage loading, answer selection, feedback, and completion. I used CSS for the blurred background and tested the popup on desktop and mobile.

## How I tested it

- **pytest** covered all four reward amounts, wrong-answer retries, daily rollover, hint persistence, and simultaneous submissions from two sessions on the same account.
- **Playwright** covered opening and closing the popup, using a hint, solving the puzzle after the campaign, seeing the wallet update, and signing back in to confirm the puzzle stayed completed.
- I verified the database update on a copy of an older SQLite database. The new tables were created and existing records were preserved.

The full local test run passed **120 backend tests and 48 browser tests**. The frontend production build also passed.

## Deployment

[Play Cyber Heist on Railway](https://cyberheist4095-production-b86f28cb.up.railway.app/)

I deployed Cyber Heist from GitHub to Railway. The first deployment tried to run the local development launcher and crashed because Node.js and npm were missing. I used Railway's deployment logs to diagnose the issue and switched to a Docker build that compiles the React frontend and serves it alongside the FastAPI backend. Once the backend started successfully, I connected the public Railway domain to port 8080.

Cyber Heist uses SQLite to store accounts, coins, hint use, and Daily Puzzle completion. SQLite needs a persistent Railway volume to keep those records across redeploys.

## AI Use

I used AI as a coding and debugging assistant. I defined the Daily Puzzle rules and used `TODO.md` to break the feature into smaller tasks. I prompted AI to help draft and revise the Python and React changes, update the Markdown documentation, and troubleshoot deployment errors.

I also used AI to help write and run pytest and Playwright tests, review security risks, and check dependencies for known vulnerabilities. For the Daily Puzzle, I focused on requiring sign-in, keeping the answer on the server, and preventing duplicate coin rewards even when the same account submits from two sessions at once.

I manually reviewed the changes and checked the deployed site in my browser. I used automated test results and Railway logs alongside my own review to verify the feature and troubleshoot issues.
