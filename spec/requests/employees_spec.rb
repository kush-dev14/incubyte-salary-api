require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  let(:valid_attributes) { attributes_for(:employee) }
  let(:invalid_attributes) { { full_name: "", job_title: "", country: "", salary: nil } }

  describe "GET /employees" do
    it "returns all employees" do
      create(:employee)
      get "/employees"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json.size).to eq(1)
      expect(json[0]["full_name"]).to eq("John Doe")
    end
  end

  describe "GET /employees/:id" do
    it "returns a single employee" do
      employee = create(:employee)
      get "/employees/#{employee.id}"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["full_name"]).to eq("John Doe")
    end
  end

  describe "POST /employees" do
    context "with valid parameters" do
      it "creates an employee" do
        expect {
          post "/employees", params: { employee: valid_attributes }
        }.to change(Employee, :count).by(1)

        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json["full_name"]).to eq("John Doe")
      end
    end

    context "with invalid parameters" do
      it "returns errors" do
        post "/employees", params: { employee: invalid_attributes }

        expect(response).to have_http_status(:unprocessable_content)
        json = JSON.parse(response.body)
        expect(json["errors"]).to include("Full name can't be blank")
      end
    end
  end

  describe "PATCH /employees/:id" do
    it "updates an existing employee" do
      employee = create(:employee)
      patch "/employees/#{employee.id}", params: { employee: { salary: 60000 } }

      expect(response).to have_http_status(:ok)
      expect(employee.reload.salary.to_f).to eq(60000)
    end

    it "returns errors with invalid data" do
      employee = create(:employee)
      patch "/employees/#{employee.id}", params: { employee: { full_name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
      json = JSON.parse(response.body)
      expect(json["errors"]).to include("Full name can't be blank")
    end
  end

  describe "DELETE /employees/:id" do
    it "deletes the employee" do
      employee = create(:employee)
      expect {
        delete "/employees/#{employee.id}"
      }.to change(Employee, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /employees/:id/salary" do
    it "returns net salary and TDS" do
      employee = create(:employee)
      get "/employees/#{employee.id}/salary"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["gross_salary"].to_f).to eq(employee.salary.to_f)
      expect(json["tds"].to_f).to eq(employee.salary.to_f * 0.10)
      expect(json["net_salary"].to_f).to eq(employee.salary.to_f * 0.90)
    end
  end
end
