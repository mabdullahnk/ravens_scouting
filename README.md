# Baltimore Ravens Scouting Report Tool for Football System Developer Position

A Ruby on Rails application for creating and managing football scouting reports.

## Features

- Create, view, edit, and delete scouting reports
- Player information including name, position, college, age, height, and weight
- Player photo upload
- Numerical scouting grade with NFL draft round projection
- Long-form evaluation notes
- Soft delete with undo/restore functionality

## Setup & Running Locally

1. Install Ruby 3.4+ and Rails 8+
2. Clone this repo: <https://github.com/mabdullahnk/ravens_scouting.git>
3. Install dependencies: bundle install
4. Start the server: rails server
5. Set up the database: rails db:migrate
6. Visit <http://localhost:3000/scouting_reports>

No additional configuration or external services required. The app uses SQLite, which is included by default.

## What I'd Add Next

- **User authentication** — scouts log in with their own accounts so reports are attributed to a specific evaluator
- **Search and filtering** — filter reports by position, grade, college, or scout
- **Draft board view** — a ranked aggregate of all reports to visualize the full board at a glance
- **PDF export** — generate a printable one-page report for each player
- **Report versioning** — track edits over time so scouts can see how their evaluation of a player changed
- **Role-based access** — different permissions for scouts, coaches, and front office staff

## AI Usage

I used Claude (Anthropic) throughout this project as a learning tool since I had no prior experience with Ruby on Rails. Specifically:

- Learning Rails conventions and the MVC pattern
- Understanding what scaffold generates and why
- Debugging syntax errors in ERB templates
- Setting up Active Storage for image uploads
- Implementing soft delete with restore functionality

I reviewed and understood every line of code before using it, and made deliberate decisions about structure and features throughout the build.
