# Rails Dotnet – Migration Project

# Purchase Requests Manager

Purchase Requests Manager is a Ruby on Rails web application for managing Purchase Requests.

The goal is to fully replicate the original application:

- same workflows  
- same business logic  
- controlled status transitions  
- full CRUD functionality  

while adopting **Rails conventions and best practices** (ActiveRecord, enums, shared partials, etc.).

---

---

## Features

### ✅ Purchase Request Management

- Create new request
- Edit existing request
- View details
- Delete request
- List view with filters

---

---

### ✅ Main Fields

Each `PurchaseRequest` record includes:

- `request_code` (auto-generated)
- `title`
- `requester_name`
- `department_id`
- `currency_id`
- `amount`
- `status`
- `created_at`
- `updated_at`

---

---

## Status Handling Using Rails `enum`

The request workflow uses Rails native `enum`, mapped to the same string values used in the ASP.NET application:

```ruby
enum :status, {
  draft:     "DRAFT",
  submitted: "SUBMITTED",
  approved:  "APPROVED",
  rejected:  "REJECTED"
}