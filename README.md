# Rails Dotnet

Rails Dotnet is a Ruby on Rails web application for managing **Purchase Requests**.

The system provides a complete workflow for submitting, reviewing, approving, and rejecting purchase requests with built-in validations, controlled status transitions, and filtering features.

This project is built as a standalone Rails application.

---

## Features

### Purchase Request Management

- Create new purchase requests  
- Edit existing requests  
- View request details  
- Delete requests  
- Listing with filtering (status & department)

---

## Data Models

### PurchaseRequest

- `request_code` (auto-generated)
- `title`
- `requester_name`
- `department_id`
- `currency_id`
- `amount`
- `status`
- `created_at`
- `updated_at`

### Department

- `name`

### Currency

- `code`

All tables are created automatically via Rails migrations.

---

## Status Workflow (Rails Enum)

Statuses are managed with Rails native Enum:

```ruby
enum :status, {
  draft:     "DRAFT",
  submitted: "SUBMITTED",
  approved:  "APPROVED",
  rejected:  "REJECTED"
}
```

### Available helpers

- Predicates:  
  `draft?`, `submitted?`, `approved?`, `rejected?`

- State transitions:  
  `draft!`, `submitted!`, `approved!`, `rejected!`

- Scopes:  
  `PurchaseRequest.draft`  
  `PurchaseRequest.submitted`  
  `PurchaseRequest.approved`  
  `PurchaseRequest.rejected`

---

## Workflow Rules

| Current Status | Allowed Transitions |
|-----------------|----------------------|
| DRAFT           | SUBMITTED |
| SUBMITTED       | APPROVED, REJECTED |
| APPROVED        | Final |
| REJECTED        | Final |

Once a request is approved or rejected it becomes read-only.

---

## Filtering

The index page supports:

- Filter by **Status**
- Filter by **Department**

Filters can be applied together or reset at any time.

---

## User Interface

The UI uses:

- Bootstrap 5
- Bootstrap Icons

Loaded via CDN:

```html
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
```

Global layout spacing:

```erb
<body class="container py-4">
  <%= yield %>
</body>
```

---

## Controllers

Main controller:

- `app/controllers/purchase_requests_controller.rb`

Actions:

- index
- new
- create
- edit
- update
- show
- destroy
- change_status

---

## Routes

```ruby
resources :purchase_requests do
  post :change_status, on: :member
end

root "purchase_requests#index"
```

---

## Views

| Page | View |
|------|------|
| List | `index.html.erb` |
| New | `new.html.erb` |
| Edit | `edit.html.erb` |
| Details | `show.html.erb` |
| Shared Form | `_form.html.erb` |

---

## Shared Form

Used by both **New** and **Edit** pages:

```
app/views/purchase_requests/_form.html.erb
```

Dropdown for status:

```erb
<%= f.select :status,
  @status_list.map { |s| [s.upcase, s] },
  {},
  class: "form-control"
%>
```

- Displayed labels: `DRAFT, SUBMITTED, APPROVED, REJECTED`
- Submitted values: `draft, submitted, approved, rejected`

---

## Status Actions

From the **Details** page:

| Status | Actions |
|--------|---------|
| DRAFT | Submit |
| SUBMITTED | Approve / Reject |
| APPROVED | None |
| REJECTED | None |

Submitted through:

```erb
form_with url: change_status_purchase_request_path(@purchase_request)
```

---

## Date Formatting

Format:

```
dd/MM/yyyy HH:mm
```

Example:

```erb
<%= @purchase_request.updated_at.strftime("%d/%m/%Y %H:%M") %>
```

Output:

```
03/12/2025 12:53
```

---

## Validations

```ruby
validates :title, presence: true
validates :requester_name, presence: true
validates :amount, numericality: { greater_than: 0 }
validates :status, presence: true
```

---

## Associations

```ruby
belongs_to :department, optional: true
belongs_to :currency, optional: true
```

---

## Database

The project uses **PostgreSQL**.

All database structure is created via Rails migrations.  
Tables created:

- `purchase_requests`
- `departments`
- `currencies`

No SQL dumps or manual scripts are required.

---

## Setup (Local Development)

### Requirements

- Ruby
- Bundler
- PostgreSQL

---

### Installation

```bash
git clone <repository-url>
cd rails-dotnet
bundle install
```

---

### Database Configuration

Edit:

```
config/database.yml
```

and set your PostgreSQL credentials, or use environment variables.

---

### Create Database & Tables

```bash
bin/rails db:prepare
```

This command will:

- Create the database
- Run all migrations
- Create all tables

---

### Seed Initial Data

```bash
bin/rails db:seed
```

This inserts default records:

**Departments**

- Procurement  
- Finance  
- HR  
- IT  
- Sales

**Currencies**

- EUR  
- USD  
- GBP  
- CHF  
- JPY

Seed operations are idempotent and safe to re-run.

---

### Run the server

```bash
bin/rails server
```

Then open:

```
http://localhost:3000
```

---

## Project Goals

- Provide a robust purchase workflow
- Use Rails best practices and native enums
- Maintain a clean and scalable codebase
- Deliver a responsive Bootstrap-based UI

---

## Current Status

✅ CRUD complete  
✅ Workflow implemented  
✅ PostgreSQL configured  
✅ Status transitions active  
✅ Filtering enabled  
✅ UI ready

---

## Author

Developed by **Diego Albini**