class AuditVehicle < ApplicationRecord
  belongs_to :audit

  validates :vin, presence: true
  validates :vin, uniqueness: { scope: :audit_id }

  scope :gl_source, -> { where(source: "gl") }
  scope :lot_source, -> { where(source: "lot") }

  def year_make_model_trim
    [year, make, model, trim].compact_blank.join(" ")
  end

  def audited?
    status.in?(%w[found not_on_gl])
  end

  def last_six
    vin.last(6) if vin.present?
  end
end
