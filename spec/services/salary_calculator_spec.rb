require 'rails_helper'

RSpec.describe SalaryCalculator do
  it "calculates for India" do
    result = described_class.call(1000, "India")

    expect(result[:tds].to_f).to eq(100)
    expect(result[:net_salary].to_f).to eq(900)
  end

  it "calculates for United States" do
    result = described_class.call(1000, "United States")

    expect(result[:tds].to_f).to eq(120)
    expect(result[:net_salary].to_f).to eq(880)
  end

  it "calculates for other countries" do
    result = described_class.call(1000, "Germany")

    expect(result[:tds].to_f).to eq(0)
    expect(result[:net_salary].to_f).to eq(1000)
  end
end
