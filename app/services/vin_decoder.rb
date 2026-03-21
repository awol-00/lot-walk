require "net/http"
require "json"

class VinDecoder
  API_URL = "https://vpic.nhtsa.dot.gov/api/vehicles/DecodeVinValues/%{vin}?format=json"

  def self.decode(vin)
    return nil if vin.blank?

    cached = VinCache.find_by(vin: vin)
    return cached_result(cached) if cached

    fetch_and_cache(vin)
  end

  def self.fetch_and_cache(vin)
    uri = URI(format(API_URL, vin: vin))
    response = Net::HTTP.get_response(uri)
    return nil unless response.is_a?(Net::HTTPSuccess)

    data = JSON.parse(response.body)
    result = data.dig("Results", 0)
    return nil unless result

    attrs = {
      vin: vin,
      year: result["ModelYear"].presence,
      make: result["Make"].presence,
      vehicle_model: result["Model"].presence,
      trim: result["Trim"].presence
    }

    VinCache.create!(attrs)
    { year: attrs[:year], make: attrs[:make], model: attrs[:vehicle_model], trim: attrs[:trim] }
  rescue StandardError => e
    Rails.logger.error("VIN decode failed for #{vin}: #{e.message}")
    nil
  end

  def self.cached_result(cached)
    { year: cached.year, make: cached.make, model: cached.vehicle_model, trim: cached.trim }
  end
end
