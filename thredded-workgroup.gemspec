# coding: utf-8
# frozen_string_literal: true

# rubocop:disable Style/GuardClause
lib = File.expand_path("../lib", __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "thredded/workgroup/version"

Gem::Specification.new do |s|
  s.name          = "thredded-workgroup"
  s.version       = Thredded::Workgroup::VERSION
  s.authors       = ["Tim Diggins"]
  s.email         = ["tim@red56.uk"]

  s.summary       = "Extension to Thredded with features for workgroup messaging (Unread, Unreplied, Following)."
  s.description   = "Write a longer description or delete this line."
  s.homepage      = "https://github.com/thredded/thredded-workgroup"
  s.license       = "MIT"
  s.files         = `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|system)/}) }
  s.bindir        = "exe"
  s.executables   = s.files.grep(%r{^exe/}) { |f| File.basename(f) }
  s.require_paths = ["lib"]

  s.required_ruby_version = ">= 3.4"

  # needs thredded 2.0, which isn't released yet: until it is, you need to use thredded's main branch (in **your**
  # gemfile -- see the README), which still calls itself 1.2.1
  # TODO: change this to ">= 2.0" when thredded 2.0 is released
  s.add_dependency "thredded", ">= 1.2.1"

  # bundler added dependencies
  s.add_development_dependency "bundler"
  s.add_development_dependency "rake"
  s.add_development_dependency "rspec"

  # test dependencies
  s.add_development_dependency "capybara"
  s.add_development_dependency "factory_bot_rails"
  s.add_development_dependency "faker", ">= 1.6.2"
  s.add_development_dependency "launchy"
  s.add_development_dependency "rspec-rails", ">= 3.5.0"
  s.add_development_dependency "rubocop", "= 1.93.0"
  s.add_development_dependency "rubocop-capybara", "= 3.1.0"
  s.add_development_dependency "rubocop-factory_bot", "= 2.28.0"
  s.add_development_dependency "rubocop-performance", "= 1.27.0"
  s.add_development_dependency "rubocop-rails", "= 2.38.0"
  s.add_development_dependency "rubocop-rspec", "= 3.11.0"
  s.add_development_dependency "rubocop-rspec_rails", "= 2.33.0"
  s.add_development_dependency "bundle-audit"

  # dummy app dependencies
  s.add_development_dependency "rails-i18n"
  s.add_development_dependency "kaminari-i18n"
  s.add_development_dependency "http_accept_language"
  s.add_development_dependency "mysql2"
  s.add_development_dependency "pg"
  s.add_development_dependency "sqlite3"
  s.add_development_dependency "puma"
  s.add_development_dependency "rails_email_preview", ">= 2.0.1"
  s.add_development_dependency "roadie-rails"
  s.add_development_dependency "i18n-tasks"
  s.add_development_dependency "twemoji"
  s.add_development_dependency "web-console"
  s.add_development_dependency "jquery-rails"

  # dummy app frontend
  s.add_development_dependency "turbo-rails"
end
