# db/seeds.rb

# Employees seed data
employees_data = [
  { full_name: "John Doe", job_title: "Developer", country: "India", salary: 50000 },
  { full_name: "Jane Smith", job_title: "Developer", country: "United States", salary: 70000 },
  { full_name: "Alice Johnson", job_title: "Designer", country: "Germany", salary: 60000 },
  { full_name: "Bob Brown", job_title: "Manager", country: "India", salary: 90000 },
  { full_name: "Charlie Green", job_title: "Developer", country: "India", salary: 55000 }
]

employees_data.each do |employee_attrs|
  Employee.find_or_create_by!(full_name: employee_attrs[:full_name]) do |employee|
    employee.job_title = employee_attrs[:job_title]
    employee.country   = employee_attrs[:country]
    employee.salary    = employee_attrs[:salary]
  end
end

puts "Seeded #{Employee.count} employees."
