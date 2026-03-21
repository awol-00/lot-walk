# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_20_031345) do
  create_table "audit_templates", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.boolean "q1_active", default: true
    t.boolean "q2_active", default: true
    t.boolean "q3_active", default: true
    t.boolean "q4_active", default: true
    t.boolean "q5_active", default: false
    t.boolean "q6_active", default: false
    t.boolean "q7_active", default: true
    t.boolean "q8_active", default: true
    t.datetime "updated_at", null: false
  end

  create_table "audit_vehicles", force: :cascade do |t|
    t.integer "audit_id", null: false
    t.datetime "created_at", null: false
    t.string "make"
    t.string "model"
    t.string "not_found_reason"
    t.text "notes"
    t.string "q1_answer"
    t.string "q2_answer"
    t.string "q3_answer"
    t.string "q4_answer"
    t.text "q4_notes"
    t.string "q5_answer"
    t.string "q6_answer"
    t.string "q7_answer"
    t.text "q8_notes"
    t.string "source", default: "gl"
    t.string "status", default: "not_found"
    t.string "stock_number"
    t.string "trim"
    t.datetime "updated_at", null: false
    t.string "vin", null: false
    t.string "year"
    t.index ["audit_id", "vin"], name: "index_audit_vehicles_on_audit_id_and_vin", unique: true
    t.index ["audit_id"], name: "index_audit_vehicles_on_audit_id"
  end

  create_table "audits", force: :cascade do |t|
    t.date "audit_date", null: false
    t.integer "audit_template_id"
    t.datetime "created_at", null: false
    t.string "created_by"
    t.string "name", null: false
    t.string "status", default: "in_progress"
    t.datetime "updated_at", null: false
    t.index ["audit_template_id"], name: "index_audits_on_audit_template_id"
  end

  create_table "settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "default_template_id"
    t.string "store_name"
    t.datetime "updated_at", null: false
  end

  create_table "vin_caches", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "make"
    t.string "trim"
    t.datetime "updated_at", null: false
    t.string "vehicle_model"
    t.string "vin", null: false
    t.string "year"
    t.index ["vin"], name: "index_vin_caches_on_vin", unique: true
  end

  add_foreign_key "audit_vehicles", "audits"
  add_foreign_key "audits", "audit_templates"
end
