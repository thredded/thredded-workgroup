# frozen_string_literal: true

require "capybara/cuprite"

Capybara.register_server :puma do |app, port, host|
  require "rack/handler/puma"
  Rack::Handler::Puma.run(app, Host: host, Port: port, Threads: "1:1")
end
Capybara.server = :puma, { Silent: true }

browser_path = ENV["CHROMIUM_BIN"] || [
  "/usr/bin/chromium-browser",
  "/snap/bin/chromium",
  "/Applications/Chromium.app/Contents/MacOS/Chromium",
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
].find { |path| File.executable?(path) }

# https://evilmartians.com/chronicles/system-of-a-test-setting-up-end-to-end-rails-testing
# NB: not called :cuprite, because rails' `driven_by(:cuprite)` registers its own driver under that name (with
# default options -- so no "no-sandbox", which chrome needs on CI), replacing one registered here.
Capybara.register_driver(:workgroup_cuprite) do |app|
  browser_options = {}
  browser_options["no-sandbox"] = nil if ENV["CI"]

  options = {
    window_size: [1280, 1024],
    js_errors: true,
    browser_options: browser_options,
    # Increase Chrome startup wait time (required for stable CI builds)
    process_timeout: ENV["CI"] ? 60 : 20,
    # Only allow requests to the app under test
    url_whitelist: [%r{http://127.0.0.1:\d+}],
    # Enable debugging capabilities (except on CI)
    inspector: !ENV["CI"],
    # Allow running Chrome in a headful mode by setting HEADLESS env var to a falsey value
    headless: !ENV["HEADLESS"].in?(%w[n 0 no false])
  }
  options[:browser_path] = browser_path if browser_path
  Capybara::Cuprite::Driver.new(app, **options)
end

Capybara.javascript_driver = ENV["CAPYBARA_JS_DRIVER"]&.to_sym || :workgroup_cuprite

RSpec.configure do |config|
  config.prepend_before(:each, type: :system) do |example|
    driven_by(example.metadata[:js] ? Capybara.javascript_driver : :rack_test)
  end
end
