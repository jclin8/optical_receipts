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

ActiveRecord::Schema[8.0].define(version: 2025_09_07_084035) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "customers", force: :cascade do |t|
    t.string "name", null: false
    t.string "ic_number"
    t.string "reference_no"
    t.string "phone"
    t.date "date_of_birth"
    t.integer "status", default: 1
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "prescriptions", force: :cascade do |t|
    t.bigint "customer_id", null: false
    t.string "rx_number"
    t.string "pg_number"
    t.string "so_number"
    t.integer "dominant_eye"
    t.jsonb "unaided_va"
    t.jsonb "current_rx"
    t.jsonb "subjective_rx"
    t.jsonb "final_rx"
    t.jsonb "position_of_wear"
    t.jsonb "final_cl_rx"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_prescriptions_on_customer_id"
  end

  add_foreign_key "prescriptions", "customers"
end
