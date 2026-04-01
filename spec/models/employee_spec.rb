# spec/models/employee_spec.rb
require 'rails_helper'

RSpec.describe Employee, type: :model do
  it "is valid with valid attributes" do
    employee = Employee.new(
      full_name: "John Doe",
      job_title: "Developer",
      country: "India",
      salary: 50000
    )
    expect(employee).to be_valid
  end

  it "is invalid without full_name" do
    employee = Employee.new(full_name: nil)
    expect(employee).not_to be_valid
  end

  it "is invalid without job_title" do
    employee = Employee.new(job_title: nil)
    expect(employee).not_to be_valid
  end

  it "is invalid without country" do
    employee = Employee.new(country: nil)
    expect(employee).not_to be_valid
  end

  it "is invalid without salary" do
    employee = Employee.new(salary: nil)
    expect(employee).not_to be_valid
  end
end
