# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'UniModuleTargets', type: :request do
  let(:user) { create(:user) }

  before do
    sign_in user
  end

  describe 'POST /uni_module_targets' do
    it "does not create a target for another user's module" do
      other_module = create(:uni_module, user: create(:user))

      expect do
        post uni_module_targets_path,
             params: { uni_module_target: { uni_module_id: other_module.id, score: 80 } }
      end.not_to change(UniModuleTarget, :count)
    end
  end
end
