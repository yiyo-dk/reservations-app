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

ActiveRecord::Schema[7.1].define(version: 2025_11_12_181334) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "chats", force: :cascade do |t|
    t.bigint "host_id", null: false
    t.bigint "user_id", null: false
    t.bigint "reservation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["host_id"], name: "index_chats_on_host_id"
    t.index ["reservation_id"], name: "index_chats_on_reservation_id"
    t.index ["user_id"], name: "index_chats_on_user_id"
  end

  create_table "favorites", primary_key: "id_fav", force: :cascade do |t|
    t.bigint "id_user", null: false
    t.bigint "res_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["id_user", "res_id"], name: "index_favorites_on_user_and_res", unique: true
  end

  create_table "histories", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name"
    t.string "reservation_type"
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "reservation_id"
    t.index ["reservation_id"], name: "index_histories_on_reservation_id"
    t.index ["user_id"], name: "index_histories_on_user_id"
  end

  create_table "hosts", force: :cascade do |t|
    t.string "hostname"
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "profile_picture_url"
  end

  create_table "images", force: :cascade do |t|
    t.bigint "reservation_id", null: false
    t.string "url", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reservation_id"], name: "index_images_on_reservation_id"
  end

  create_table "messages", force: :cascade do |t|
    t.bigint "chat_id", null: false
    t.text "content"
    t.string "sender_type", null: false
    t.bigint "sender_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id"], name: "index_messages_on_chat_id"
    t.index ["sender_type", "sender_id"], name: "index_messages_on_sender"
  end

  create_table "reservation_histories", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "host_id", null: false
    t.string "original_reservation_name"
    t.string "reservation_type"
    t.date "start_date"
    t.date "end_date"
    t.integer "price_at_time"
    t.string "status_at_time"
    t.datetime "action_taken_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["host_id"], name: "index_reservation_histories_on_host_id"
    t.index ["user_id"], name: "index_reservation_histories_on_user_id"
  end

  create_table "reservations", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "status"
    t.integer "capacity"
    t.string "location"
    t.bigint "host_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "reservation_type"
    t.date "start_date"
    t.date "end_date"
    t.text "more_info"
    t.index ["host_id"], name: "index_reservations_on_host_id"
  end

  create_table "review_hosts", primary_key: "revh_id", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.integer "rating"
    t.bigint "user_id", null: false
    t.bigint "host_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["host_id"], name: "index_review_hosts_on_host_id"
    t.index ["user_id"], name: "index_review_hosts_on_user_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "reservation_id", null: false
    t.string "title"
    t.string "description"
    t.integer "rating"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reservation_id"], name: "index_reviews_on_reservation_id"
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "user_reservations", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "reservation_id", null: false
    t.string "status", default: "pendiente", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reservation_id"], name: "index_user_reservations_on_reservation_id"
    t.index ["user_id"], name: "index_user_reservations_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "username", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "profile_picture_url"
  end

  add_foreign_key "chats", "hosts"
  add_foreign_key "chats", "reservations"
  add_foreign_key "chats", "users"
  add_foreign_key "favorites", "reservations", column: "res_id"
  add_foreign_key "favorites", "users", column: "id_user"
  add_foreign_key "histories", "reservations"
  add_foreign_key "histories", "users"
  add_foreign_key "images", "reservations"
  add_foreign_key "messages", "chats"
  add_foreign_key "reservation_histories", "hosts"
  add_foreign_key "reservation_histories", "users"
  add_foreign_key "reservations", "hosts"
  add_foreign_key "review_hosts", "hosts"
  add_foreign_key "review_hosts", "users"
  add_foreign_key "reviews", "reservations"
  add_foreign_key "reviews", "users"
  add_foreign_key "user_reservations", "reservations"
  add_foreign_key "user_reservations", "users"
end
