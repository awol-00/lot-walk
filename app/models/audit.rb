class Audit < ApplicationRecord
  belongs_to :audit_template
  has_many :audit_vehicles, dependent: :destroy

  validates :name, presence: true
  validates :audit_date, presence: true

  scope :recent, -> { order(created_at: :desc) }

  def complete!
    update!(status: "complete")
  end

  def in_progress?
    status == "in_progress"
  end

  def complete?
    status == "complete"
  end

  def gl_vehicles
    audit_vehicles.where(source: "gl")
  end

  def lot_vehicles
    audit_vehicles.where(source: "lot")
  end

  def found_vehicles
    audit_vehicles.where(status: "found")
  end

  def not_found_vehicles
    gl_vehicles.where(status: "not_found")
  end

  def not_on_gl_vehicles
    audit_vehicles.where(status: "not_on_gl")
  end

  def audited_count
    audit_vehicles.where(status: %w[found not_on_gl]).count
  end

  def total_count
    audit_vehicles.count
  end

  def progress_percentage
    return 0 if total_count.zero?
    (audited_count.to_f / gl_vehicles.count * 100).round
  end
end
