# frozen_string_literal: true

ActiveRecord::Schema.define do
  create_table :users, force: :cascade do |t|
    t.string :email, null: false
    t.string :password_digest, null: false
    t.timestamps
  end

  add_index :users, :email, unique: true
end
