# Incubyte Salary Management API

A Ruby on Rails 8 API for managing employee salaries.  
Provides **Employee CRUD**, **salary calculation**, and **salary metrics** endpoints.  
Built with **TDD** and production-ready design.

---

## 🛠️ Tech Stack
- **Ruby:** 3.4.2  
- **Rails:** 8.0.2 (API mode)  
- **Database:** SQLite (default)  
- **Testing:** RSpec, FactoryBot  

---

## ⚙️ Setup

```bash
git clone https://github.com/kush-dev14/incubyte-salary-api
cd incubyte-salary-api
bundle install
rails db:create db:migrate db:seed
rails server
```

### List all employees
GET http://localhost:3000/employees
Accept: application/json

###

### Create an employee
POST http://localhost:3000/employees
Content-Type: application/json

{
  "employee": {
    "full_name": "John Doe",
    "job_title": "Developer",
    "country": "India",
    "salary": 50000
  }
}

###

### Show employee details
GET http://localhost:3000/employees/1
Accept: application/json

###

### Update an employee
PATCH http://localhost:3000/employees/1
Content-Type: application/json

{
  "employee": {
    "salary": 55000
  }
}

###

### Delete an employee
DELETE http://localhost:3000/employees/1

###

### Salary calculation
GET http://localhost:3000/employees/1/salary
Accept: application/json

###

### Salary metrics by country
GET http://localhost:3000/metrics/country?country=India
Accept: application/json

###

### Salary metrics by job title
GET http://localhost:3000/metrics/job_title?job_title=Developer
Accept: application/json