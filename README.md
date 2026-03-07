# Inertia Study

A study project exploring [Inertia.js](https://inertiajs.com/) with Rails and React. Features a simple Todo list app built with:

- Ruby 4.0.1 / Rails 8.1
- React 19 with Inertia.js
- Vite (via vite_rails)
- TailwindCSS 4
- PostgreSQL 16

## Prerequisites

- [mise](https://mise.jdx.dev/) (or install Ruby 4.0.1 and Node LTS manually)
- Docker and Docker Compose (for PostgreSQL)

## Setup

1. **Install dependencies**

```sh
mise install          # installs Ruby and Node versions
bundle install        # Ruby gems
npm install           # Node packages
```

2. **Start PostgreSQL**

```sh
docker compose up -d
```

3. **Create and migrate the database**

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
