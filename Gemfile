source "https://rubygems.org"

# Core
gem "rails", "~> 8.1.1"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 5.0"

# Frontend
gem "propshaft"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# Password Encryption
gem "bcrypt", "~> 3.1.21"

gem "bootsnap", require: false
gem "csv"

# Deployment
gem "kamal", require: false
gem "thruster", require: false

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "standard", require: false
  gem "rubocop-rails-omakase", require: false
  gem "rspec-rails", ">= 7.0.0"
  gem "factory_bot_rails"
  gem "shoulda-matchers"
end

group :development do
  gem "web-console"
end
