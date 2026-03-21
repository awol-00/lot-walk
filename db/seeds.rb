AuditTemplate.find_or_create_by!(name: "Default") do |t|
  t.q1_active = true
  t.q2_active = true
  t.q3_active = true
  t.q4_active = true
  t.q5_active = false
  t.q6_active = false
  t.q7_active = true
  t.q8_active = true
end

Setting.find_or_create_by!(id: 1) do |s|
  s.store_name = "My Dealership"
  s.default_template_id = AuditTemplate.first&.id
end
