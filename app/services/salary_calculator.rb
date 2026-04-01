class SalaryCalculator
  def self.call(gross, country)
    tds_rate = case country
               when "India"
                 0.10
               when "United States"
                 0.12
               else
                 0
               end

    tds = gross * tds_rate
    net_salary = gross - tds

    {
      gross_salary: gross.to_f,
      tds: tds.to_f,
      net_salary: net_salary.to_f
    }
  end
end
