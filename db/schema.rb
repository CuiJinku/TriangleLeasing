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

ActiveRecord::Schema.define(version: 2021_09_23_013221) do

  create_table "administers", force: :cascade do |t|
    t.string "admin_id"
    t.string "name"
    t.string "password"
    t.string "email"
    t.string "phone_number"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["admin_id"], name: "index_administers_on_admin_id", unique: true
  end

  create_table "applicants", force: :cascade do |t|
    t.string "applicant_id"
    t.string "name"
    t.string "password"
    t.string "email"
    t.string "phone_number"
    t.string "property_applied"
    t.string "property_occupied"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["applicant_id"], name: "index_applicants_on_applicant_id", unique: true
  end

  create_table "applications", force: :cascade do |t|
    t.string "applicant"
    t.datetime "datename"
    t.string "result"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "applicant_id", null: false
    t.integer "property_id", null: false
    t.index ["applicant_id"], name: "index_applications_on_applicant_id"
    t.index ["property_id"], name: "index_applications_on_property_id"
  end

  create_table "leasingagents", force: :cascade do |t|
    t.string "agent_id"
    t.string "name"
    t.string "password"
    t.string "email"
    t.string "phone_number"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["agent_id"], name: "index_leasingagents_on_agent_id", unique: true
  end

  create_table "properties", force: :cascade do |t|
    t.string "name"
    t.string "address"
    t.string "size"
    t.boolean "pets"
    t.boolean "inunit_laundry"
    t.boolean "parking"
    t.integer "terms_available"
    t.date "earliest_start_date"
    t.float "application_fee"
    t.float "monthly_fee"
    t.string "property_occupied"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "leasingagent_id", null: false
    t.index ["leasingagent_id"], name: "index_properties_on_leasingagent_id"
  end

  create_table "waitlists", force: :cascade do |t|
    t.string "applicant"
    t.datetime "datename"
    t.string "property"
    t.string "result"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "property_id", null: false
    t.index ["property_id"], name: "index_waitlists_on_property_id"
  end

  add_foreign_key "applications", "applicants"
  add_foreign_key "applications", "properties"
  add_foreign_key "properties", "leasingagents"
  add_foreign_key "waitlists", "properties"
end
