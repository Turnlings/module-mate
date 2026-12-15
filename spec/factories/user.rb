# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { 'password' }

    after(:build, &:skip_confirmation!)
    skip_referral_validation { true }
  end
end
