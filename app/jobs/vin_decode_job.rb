class VinDecodeJob < ApplicationJob
  queue_as :default

  def perform(audit_vehicle_id)
    vehicle = AuditVehicle.find_by(id: audit_vehicle_id)
    return unless vehicle

    result = VinDecoder.decode(vehicle.vin)
    return unless result

    vehicle.update!(
      year: result[:year],
      make: result[:make],
      model: result[:model],
      trim: result[:trim]
    )
  end
end
