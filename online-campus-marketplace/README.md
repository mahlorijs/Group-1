# Online Campus Marketplace

A trusted web platform where verified students of one institution can buy, sell, or swap second-hand items (textbooks, electronics, furniture, clothing, stationery).

**Methodology:** SDLC (state chosen model: Waterfall / Agile-Scrum / Iterative) with Git version control
**Due:** Monday, 14 December 2026

## Team
| Name | Student No. | Role | GitHub |
| --- | --- | --- | --- |
| | | Project Manager / Scrum Master | |
| | | Business Analyst | |
| | | UI/UX Designer | |
| | | Developer | |
| | | Tester / Documentation Lead | |

## Tools
HTML, plain CSS, JavaScript, MySQL, Python (Flask), Git & GitHub.

## Repository layout
```
docs/     SDLC documents and group records
src/      Flask app, database scripts, weekly report script
design/   Wireframes, mockups, diagrams (ERD, DFD, architecture)
tests/    Test plan, test cases, bug log, UAT evidence
```

## How to run the site
```bash
# 1. Clone and enter the project
git clone <repo-url> && cd online-campus-marketplace/src

# 2. Create a virtual environment and install dependencies
python -m venv venv
source venv/bin/activate          # Windows: venv\Scripts\activate
pip install -r requirements.txt

# 3. Create the database
mysql -u root -p < database/schema.sql
mysql -u root -p campus_marketplace < database/seed.sql

# 4. Configure (copy and edit; never commit .env)
cp .env.example .env

# 5. Run
python run.py
```
Open http://127.0.0.1:5000

## Weekly report script
```bash
python scripts/weekly_report.py
```
Exports listing and user totals to `src/exports/` as CSV and marks listings older than 60 days as expired.

## Git workflow
- `main` - stable only, no direct commits
- `develop` - integration branch
- `feature/<name>` - one branch per feature (e.g. `feature/user-login`)
- Merge into `develop` via pull request reviewed by at least one other member.
- Every member commits under their own account, with clear messages.
