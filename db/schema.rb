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

ActiveRecord::Schema[8.1].define(version: 2026_12_28_045818) do
  create_table "educations", force: :cascade do |t|
    t.string "school", null: false
    t.string "degree", null: false
    t.string "location"
    t.date "starts_on"
    t.date "ends_on"
    t.string "note"
    t.json "highlights", default: [], null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug", null: false
    t.text "description"
    t.index ["school", "degree"], name: "index_educations_on_school_and_degree", unique: true
    t.index ["slug"], name: "index_educations_on_slug", unique: true
  end

  create_table "experiences", force: :cascade do |t|
    t.string "company", null: false
    t.string "role", null: false
    t.string "location"
    t.string "employment_type"
    t.date "starts_on", null: false
    t.date "ends_on"
    t.boolean "current", default: false, null: false
    t.string "url"
    t.text "summary"
    t.json "bullets", default: [], null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "repo_url"
    t.index ["company", "role"], name: "index_experiences_on_company_and_role", unique: true
    t.index ["position"], name: "index_experiences_on_position"
  end

  create_table "messages", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.text "body", null: false
    t.string "ip_hash"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_messages_on_created_at"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name", null: false
    t.string "role", null: false
    t.string "location"
    t.string "period_label"
    t.text "description"
    t.json "bullets", default: [], null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug", null: false
    t.index ["name", "role"], name: "index_organizations_on_name_and_role", unique: true
    t.index ["slug"], name: "index_organizations_on_slug", unique: true
  end

  create_table "projects", force: :cascade do |t|
    t.string "title", null: false
    t.string "slug", null: false
    t.string "summary", null: false
    t.text "description"
    t.string "role"
    t.integer "year"
    t.integer "kind", default: 0, null: false
    t.json "tags", default: [], null: false
    t.json "stack", default: [], null: false
    t.json "built", default: [], null: false
    t.string "repo_url"
    t.string "live_url"
    t.boolean "featured", default: false, null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_projects_on_position"
    t.index ["slug"], name: "index_projects_on_slug", unique: true
  end

  create_table "skill_groups", force: :cascade do |t|
    t.string "name", null: false
    t.json "items", default: [], null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_skill_groups_on_name", unique: true
  end
end
