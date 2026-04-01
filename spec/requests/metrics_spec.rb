require 'rails_helper'

RSpec.describe "Metrics API", type: :request do
  before do
    Employee.create!(full_name: "A", job_title: "Dev", country: "India", salary: 100)
    Employee.create!(full_name: "B", job_title: "Dev", country: "India", salary: 200)
  end

  it "returns country metrics" do
    get "/metrics/country?country=India"

    json = JSON.parse(response.body)

    expect(json["min"].to_f).to eq(100)
    expect(json["max"].to_f).to eq(200)
    expect(json["avg"].to_f).to eq(150)
  end

  it "returns job title avg" do
    get "/metrics/job_title?job_title=Dev"

    json = JSON.parse(response.body)

    expect(json["avg"]).to eq(150)
  end
end
