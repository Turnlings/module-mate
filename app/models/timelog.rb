# frozen_string_literal: true

class Timelog < ApplicationRecord
  include Hashid::Rails

  belongs_to :uni_module, touch: true
  belongs_to :user, touch: true

  scope :for_user, ->(user) { where(user_id: user.id) }
end
