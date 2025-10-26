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

ActiveRecord::Schema[7.2].define(version: 2025_05_24_185038) do
  create_table "payments", force: :cascade do |t|
    t.integer "user_id", null: false
    t.decimal "amount", precision: 8, scale: 2
    t.integer "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_payments_on_user_id"
  end

  create_table "railway_trains", force: :cascade do |t|
    t.string "name"
    t.datetime "departure_time"
    t.datetime "arrival_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "origin_id"
    t.integer "destination_id"
    t.index ["destination_id"], name: "index_railway_trains_on_destination_id"
    t.index ["origin_id"], name: "index_railway_trains_on_origin_id"
  end

  create_table "routes", force: :cascade do |t|
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "seats", force: :cascade do |t|
    t.integer "number"
    t.integer "wagon_id", null: false
    t.decimal "price", precision: 8, scale: 2
    t.boolean "is_paid", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "payment_id"
    t.index ["payment_id"], name: "index_seats_on_payment_id"
    t.index ["wagon_id", "number"], name: "index_seats_on_wagon_id_and_number", unique: true
    t.index ["wagon_id"], name: "index_seats_on_wagon_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "role", default: 0, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "wagons", force: :cascade do |t|
    t.integer "number"
    t.integer "seat_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "default_price", precision: 8, scale: 2
    t.integer "railway_train_id"
    t.index ["number", "railway_train_id"], name: "index_wagons_on_number_and_train_id_unique", unique: true
    t.index ["railway_train_id"], name: "index_wagons_on_railway_train_id"
  end

  add_foreign_key "payments", "users"
  add_foreign_key "railway_trains", "routes", column: "destination_id"
  add_foreign_key "railway_trains", "routes", column: "origin_id"
  add_foreign_key "seats", "payments"
  add_foreign_key "seats", "wagons"
  add_foreign_key "wagons", "railway_trains"
end
