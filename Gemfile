# frozen_string_literal: true

source 'https://rubygems.org'

ruby '3.3.14'

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem 'rails', '~> 8.1.0'

# The original asset pipeline for Rails [https://github.com/rails/sprockets-rails]
gem 'sprockets-rails'

# Use sqlite3 as the database for Active Record
gem 'sqlite3', '~> 2.9'

# Use the Puma web server [https://github.com/puma/puma]
gem 'puma', '>= 5.0'

# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem 'turbo-rails'

# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem 'stimulus-rails'

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem 'jbuilder'

# Use Redis adapter to run Action Cable in production
# gem "redis", ">= 4.0.1"

# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[windows jruby]

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
# gem "image_processing", "~> 1.2"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem 'debug', platforms: %i[mri windows]
  gem 'factory_bot_rails'
  gem 'rspec-rails'

  gem 'brakeman', require: false
  gem 'bundler-audit', require: false
  gem 'rubocop', require: false
  gem 'rubocop-rspec', '~> 3.9'
  gem 'rubocop-rails', '~> 2.34', '>= 2.34.3'
  gem 'rubocop-rspec_rails', '~> 2.32'
  gem 'rubocop-capybara', '~> 2.22', '>= 2.22.1'
  gem 'rubocop-factory_bot', '~> 2.28'
  gem 'rubocop-rake'
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem 'web-console'

  # Add speed badges [https://github.com/MiniProfiler/rack-mini-profiler]
  gem "rack-mini-profiler"
  gem 'memory_profiler'
  gem 'stackprof'
  gem 'bullet'

  gem 'letter_opener'
  gem 'letter_opener_web' # optional, gives a /letter_opener UI

  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  # gem "spring"
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem 'capybara'
  gem 'selenium-webdriver'
  gem 'simplecov', require: false
end

group :production do
  gem 'pg', '~> 1.6'
end

gem 'bootstrap', '~> 5.3'
gem 'chartkick'
gem 'devise', '~> 5.0'
gem 'groupdate'
gem 'haml-rails'
gem 'sassc-rails'

gem 'kaminari', '~> 1.2'

gem 'dotenv-rails', '~> 3.1'

gem 'rack', '>= 3.2.6'

gem 'omniauth'
gem 'omniauth-rails_csrf_protection'
gem 'omniauth-google-oauth2'

gem 'cancancan', '~> 3.6'

gem 'postmark-rails'

gem 'inline_svg'

gem 'react-rails', '~> 3.2'
gem 'connection_pool', '~> 2.4'

gem 'shakapacker', '~> 10.3.2'

gem 'hashid-rails', "~> 1.0"

gem 'invisible_captcha',
  git: 'https://github.com/markets/invisible_captcha.git',
  ref: '29b4f37e9933bd79e386c2d390935773ee432339'