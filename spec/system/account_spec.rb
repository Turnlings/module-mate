require 'rails_helper'

RSpec.describe 'Account', type: :system do
  let(:user) { create(:user) }

  context 'when registering' do
    before do
      visit new_user_registration_path
    end

    it 'signs up with valid details' do
      fill_in 'Email', with: 'test@account.com'
      fill_in 'Password', with: 'Test_Password123'
      fill_in 'Password confirmation', with: 'Test_Password123'
      check 'user_terms_of_service'

      click_on 'Sign up'

      expect(page).to have_text 'A message with a confirmation link has been sent to your email address'

      registered_user = User.find_by!(email: 'test@account.com')
      registered_user.confirm

      visit new_user_session_path

      fill_in 'Email', with: 'test@account.com'
      fill_in 'Password', with: 'Test_Password123'
      click_on 'Sign in'

      expect(page).to have_text 'Dashboard'
    end

    it 'errors if an invalid email is entered' do
      fill_in 'Email', with: 'notanemail'
      fill_in 'Password', with: 'Test_Password123'
      fill_in 'Password confirmation', with: 'Test_Password123'
      check 'user_terms_of_service'

      click_on 'Sign up'

      expect(page).to have_no_text 'Dashboard'
    end

    it 'errors if a password is too short' do
      fill_in 'Email', with: 'test@account.com'
      fill_in 'Password', with: '123'
      fill_in 'Password confirmation', with: '123'
      check 'user_terms_of_service'

      click_on 'Sign up'

      expect(page).to have_text 'Password is too short'
    end

    it 'errors if confirmation does not match password' do
      fill_in 'Email', with: 'test@account.com'
      fill_in 'Password', with: 'Test_Password123'
      fill_in 'Password confirmation', with: 'Test_Password12345'
      check 'user_terms_of_service'

      click_on 'Sign up'

      expect(page).to have_text 'Password confirmation doesn'
    end
  end

  context 'when managing' do
    it 'can view account details' do
      login_as user

      visit user_path(user)

      expect(page).to have_text user.email
    end

    it 'can edit account details' do
      login_as user

      visit user_path(user)
      expect(page).to have_text(user.email)

      visit edit_user_registration_path

      fill_in 'Email', with: 'changed@account.com'
      fill_in 'Current password', with: 'password'

      click_on 'Update'

      expect(page).to have_text 'changed@account.com'
    end

    it 'can delete account' do
      login_as user

      visit edit_user_registration_path

      accept_confirm 'Are you sure?' do
        click_on 'Cancel my account'
      end

      visit '/'
      click_on 'Log in'

      fill_in 'Email', with: 'test@example.com'
      fill_in 'Password', with: 'password'

      expect(page).to have_no_text 'Dashboard'
    end
  end

  context 'when using referral codes' do
    it 'can regenerate referral code' do
      login_as user

      visit user_path(user)

      old_code = user.referral_code

      click_on 'Regenerate Referral Code'

      accept_confirm

      expect(page).to have_text 'Referral code regenerated successfully.'

      user.reload
      new_code = user.referral_code

      expect(new_code).not_to eq(old_code)
    end

    it 'can sign up with a referral code' do
      referrer = create(:user)
      referrer.generate_referral_code

      visit new_user_registration_path

      fill_in 'Email', with: 'referred@account.com'
      fill_in 'Password', with: 'Test_Password123'
      fill_in 'Password confirmation', with: 'Test_Password123'
      fill_in 'Referral Code', with: referrer.referral_code
      check 'user_terms_of_service'

      click_on 'Sign up'

      expect(page).to have_text 'A message with a confirmation link has been sent to your email address'
    end
  end
end
