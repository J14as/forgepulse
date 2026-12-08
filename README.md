# ForgePulse

ForgePulse is a Rails-based factory machine dashboard. It lets operators review machine status and location, open machine details, and add machines from the control room.

## Features

- View the machine list, including each machine's serial number and status.
- Select a machine to show its details without reloading the entire dashboard.
- Add a machine through an in-page form with validation feedback.
- Track machines as `running`, `down`, or `maintenance`.

## How Turbo Frames work here

Turbo Frames let Rails update a named section of a page in response to a normal link or form submission:

1. The dashboard defines a `machine_details` frame, and each machine link targets that frame.
2. Clicking a machine still sends a request to Rails. Rails loads the machine and returns HTML containing the matching frame.
3. Turbo replaces just the `machine_details` frame; the rest of the dashboard stays in place, avoiding a full-page reload.

The **Add Machine** link and form use the same pattern with a `machine_modal` frame. The browser still makes a server request, and Rails still performs database queries and validation; Turbo Frames change how the returned HTML is applied in the page. Machine links opt out of hover prefetching, but clicking them still requests the machine.

## Tech stack

- Ruby 3.3.4
- Ruby on Rails 8.1
- PostgreSQL
- Hotwire Turbo and Stimulus
- Tailwind CSS
- Importmap for JavaScript

## Prerequisites

- Ruby 3.3.4 and Bundler
- PostgreSQL, with a role and database permissions suitable for the app

Node.js is not required for the current Importmap and Tailwind setup.

## Setup

```sh
git clone https://github.com/J14as/forgepulse.git
cd forgepulse
bundle install
```

Configure PostgreSQL in `config/database.yml` or with appropriate environment-specific database settings. The development and test databases are named `forgepulse_development` and `forgepulse_test`. Do not commit database credentials.

Prepare the database:

```sh
bundle exec rails db:prepare
```

To load the sample machines:

```sh
bundle exec rails db:seed
```

Running the seed command deletes the existing machines before recreating the sample records.

## Run locally

On macOS or Linux, start the Rails server and Tailwind watcher together:

```sh
bin/dev
```

On Windows PowerShell, run these in separate terminals:

```powershell
bundle exec rails server
```

```powershell
bundle exec rails tailwindcss:watch
```

Open [http://localhost:3000](http://localhost:3000).

## Tests and checks

Run the Rails test suite:

```sh
bundle exec rails test
```

Run the project's RuboCop checks:

```sh
bundle exec rubocop
```

## Main routes

| Route | Purpose |
| --- | --- |
| `/` | Machine dashboard |
| `/machines` | Machine list |
| `/machines/new` | New machine form |
| `/machines/:id` | Machine details |
| `POST /machines` | Create a machine |

## Project structure

- `app/controllers/machines_controller.rb` — machine list, details, and creation actions.
- `app/models/machine.rb` — machine status values and validations.
- `app/views/machines/` — dashboard, detail, and form templates, including Turbo Frame targets.
- `config/routes.rb` — application routes.
- `db/seeds.rb` — sample machine records.
