source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 7.2.3"
# The original asset pipeline for Rails [https://github.com/rails/sprockets-rails]
gem "sprockets-rails"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
gem "jsbundling-rails"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"
# Bundle and process CSS [https://github.com/rails/cssbundling-rails]
gem "cssbundling-rails"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"
# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]
# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

group :development, :test do
  # デバッグ用
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  # セキュリティチェック
  gem "brakeman", require: false
  # コードスタイルチェック
  gem "rubocop-rails-omakase", require: false
  # 開発・テスト環境用データベース
  gem "sqlite3", "~> 2.9"
end

group :development do
  # コンソール表示
  gem "web-console"
end

group :test do
  # システムテスト用
  gem "capybara"
  gem "selenium-webdriver"
end

# 本番環境用データベース
group :production do
  gem "pg"  # PostgreSQL
end
