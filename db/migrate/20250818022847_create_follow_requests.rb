class CreateFollowRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :follow_requests do |t|
      t.references :follower, user: true, null: false, foreign_key: true
      t.references :followed, user: true, null: false, foreign_key: true
      t.integer :status

      t.timestamps
    end
  end
end
