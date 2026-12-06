class CreateSuggestedReplies < ActiveRecord::Migration[8.1]
  def change
    create_table :suggested_replies do |t|
      t.references :ticket, null: false, foreign_key: true
      t.text :reply
      t.json :article_ids

      t.timestamps
    end
  end
end
