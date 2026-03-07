# Inertia Study

A study project exploring [Inertia.js](https://inertiajs.com/) with Rails and React. Features a simple Todo list app built with:

- Ruby 4.0.1 / Rails 8.1
- React 19 with Inertia.js
- Vite (via vite_rails)
- TailwindCSS 4
- PostgreSQL 16

## Prerequisites

- Ruby 4.0.1 and Node.js LTS, using one of:
  - [mise](https://mise.jdx.dev/) — reads `mise.toml`
  - [asdf](https://asdf-vm.com/) — reads `.tool-versions`
  - [rbenv](https://github.com/rbenv/rbenv) — reads `.ruby-version`
- Docker and Docker Compose (for PostgreSQL)

## Setup

1. **Install Ruby and Node**

```sh
mise install           # or: asdf install
```

2. **Install dependencies**

```sh
bundle install         # Ruby gems
npm install            # Node packages
```

3. **Start PostgreSQL**

```sh
docker compose up -d
```

4. **Create and migrate the database**

```sh
bin/rails db:create
bin/rails db:migrate
```

## Running the app

Start both Rails and Vite dev servers:

```sh
bin/dev
```

Or run them separately:

```sh
bundle exec rails s           # Rails on port 3000
bundle exec vite dev           # Vite on port 3036
```

Then visit [http://localhost:3000/home](http://localhost:3000/home) or [http://localhost:3000/todos](http://localhost:3000/todos).

## Running tests

```sh
bin/rails test
```

## Building assets for production

```sh
bundle exec vite build
```
