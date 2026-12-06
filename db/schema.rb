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

ActiveRecord::Schema[8.1].define(version: 2026_12_01_093059) do
  create_table "articles", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ledger_entries", force: :cascade do |t|
    t.integer "ticket_id", null: false
    t.integer "suggested_reply_id"
    t.string "work", null: false
    t.integer "billed_calls"
    t.integer "cached_calls"
    t.integer "tokens"
    t.bigint "cost_nanos"
    t.string "currency", default: "USD", null: false
    t.datetime "created_at", null: false
    t.index ["suggested_reply_id"], name: "index_ledger_entries_on_suggested_reply_id", unique: true
    t.index ["ticket_id"], name: "index_ledger_entries_on_one_triage_per_ticket", unique: true, where: "work = 'triage and details'"
    t.index ["ticket_id"], name: "index_ledger_entries_on_ticket_id"
  end

  create_table "suggested_replies", force: :cascade do |t|
    t.integer "ticket_id", null: false
    t.text "reply"
    t.json "article_ids"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ticket_id"], name: "index_suggested_replies_on_ticket_id"
  end

  create_table "tickets", force: :cascade do |t|
    t.string "subject"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "category"
    t.boolean "urgent"
    t.json "order_numbers"
    t.json "products"
    t.text "reasoning"
  end

  add_foreign_key "suggested_replies", "tickets"
end
