class CreateApiKeys < ActiveRecord::Migration[8.1]
  def change
    create_table :api_keys do |t|
      t.string :token
      t.belongs_to :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
