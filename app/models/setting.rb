class Setting < ApplicationRecord
  belongs_to :default_template, class_name: "AuditTemplate", optional: true

  def self.current
    first_or_create!(store_name: "My Dealership")
  end
end
