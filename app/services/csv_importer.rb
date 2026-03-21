require "csv"

class CsvImporter
  def self.import(audit, file)
    content = file.read
    csv = CSV.parse(content, headers: true)

    vin_header = csv.headers.find { |h| h&.strip&.downcase&.match?(/\bvin\b/) }
    return { success: false, error: "No VIN column found in CSV" } unless vin_header

    vins = csv.map { |row| row[vin_header]&.strip }.compact_blank.uniq
    return { success: false, error: "No VINs found in CSV" } if vins.empty?

    imported = 0
    vins.each do |vin|
      next if vin.length < 6

      audit.audit_vehicles.create!(
        vin: vin,
        source: "gl",
        status: "not_found"
      )
      imported += 1
    rescue ActiveRecord::RecordNotUnique, ActiveRecord::RecordInvalid
      next
    end

    { success: true, count: imported }
  end
end
