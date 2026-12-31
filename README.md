# Re-Former

Rails app demonstrating 
  - rails scaffold
  - railsy forms and form helpers
  - resourceful routing 
  - CRUD operations 
  - validations 
  - strong parameters

## Stack
- Ruby 3.4
- Ruby on Rails 8.1.4.1
- PostgreSQL
- ERB 

## Setup

```bash
# Activate postgres if not already 
systemctl start postgresql.service

# Create project
rails new re-former --database=postgresql
cd re-former

# Create database
bin/rails db:create

# Generate User Model + migration + controller + CRUD views + routes + tests + helpers
bin/rails generate scaffold User username:string email:string password:string

# Apply migration
bin/rails db:migrate

# Start server
bin/rails s
```

## Architecture

```text
Browser
   |
   v
config/routes.rb
   |
   v
UsersController
   |
   +-- new     -> User.new
   +-- create  -> User.new(user_params)
   +-- edit    -> User.find(params[:id])
   +-- update  -> User.find(params[:id]).update(user_params)
   |
   v
User Model
   |
   +-- Validations
   |
   v
PostgreSQL
```

## Routes

```ruby
resources :users, only: [:new, :create, :edit, :update]
```

| HTTP | URL | Controller action | Purpose |
|---|---|---|---|
| GET | `/users/new` | new | Display registration form |
| POST | `/users` | create | Create user |
| GET | `/users/:id/edit` | edit | Display edit form |
| PATCH | `/users/:id` | update | Update user |

## Database

**users table**

| Column | Type |
|---|---|
| id | bigint (PK) |
| username | string |
| email | string |
| password | string |
| created_at | datetime |
| updated_at | datetime |

Model: `User` → Table: `users` (Rails naming convention).

## Rails Concepts

| Concept | Purpose |
|---|---|
| Model | Represents database records |
| Migration | Defines database schema changes |
| Controller | Handles HTTP requests and application logic |
| Routes | Maps HTTP methods + URLs to controller actions |
| `form_with` | Generates model-bound HTML forms |
| Partials | Reusable view templates (`_form.html.erb`) |
| `params` | Accesses request parameter's hash |
| Strong Parameters | Restricts permitted input attributes |
| `before_action` | Runs callbacks before controller actions |
| `redirect_to` | Redirects browser to another URL |
| `render` | Renders a template without redirecting (same HTTP) |
| Flash | Displays temporary messages between requests |
| Validations | Checks model data before saving |

### Form handling

```erb
<%= form_with model: user do |form| %>
  <%= form.label      :username %>
  <%= form.text_field :username %>
  <%= form.submit %>
<% end %>
```

- New record → POST `/users`
- Persisted record → PATCH `/users/:id`
- `name="user[username]"` → `params[:user][:username]`
- Rails automatically generates action route, method and authenticity tokens

### Strong Parameters (#require, #permit)

```ruby
private

def user_params
  params.require(:user).permit(:username, :email, :password)
end
```

Prevents mass assignment of unpermitted attributes.

### Model Validations

```ruby
validates :username, presence: true
validates :email,    presence: true
validates :password, presence: true
```

`save` and `update` run validations before persisting changes.

## Useful Terminal Commands

### Server & Console

```bash
bin/rails server
bin/rails console
```

### Routes

```bash
bin/rails routes
bin/rails routes -g users
```

### Database

```bash
bin/rails db:create
bin/rails db:migrate
bin/rails db:rollback
bin/rails db:migrate:status
bin/rails db:seed
bin/rails db:reset
bin/rails dbconsole
```

**Note:** `db:reset` drops and recreates the database, then loads the schema and seeds. It destroys existing database data.

### Generators

```bash
# Generate model + migration
bin/rails generate model User username:string email:string password:string

# Generate controller + views directory + helper + tests
bin/rails generate controller Users

# Generate migration to add age column to users table
bin/rails generate migration AddAgeToUsers age:integer
```

## Project Structure

```text
app/
├── controllers/
│   ├── application_controller.rb
│   └── users_controller.rb
├── models/
│   └── user.rb
└── views/
    ├── layouts/
    │   └── application.html.erb
    └── users/
        ├── new.html.erb
        ├── edit.html.erb
        └── _form.html.erb

config/
└── routes.rb

db/
├── migrate/
└── schema.rb
```
