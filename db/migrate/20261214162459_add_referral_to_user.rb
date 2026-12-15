class AddReferralToUser < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :referral_code, :string
    add_column :users, :referral_created_at, :datetime
    add_column :users, :referred_by_id, :integer
  end
end
