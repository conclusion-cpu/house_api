require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile.
Bundler.require(*Rails.groups)

module HouseApi
  class Application < Rails::Application
    # Initialize configuration defaults for Rails 8.0/8.1
    config.load_defaults 8.0

    # This keeps the app lean and focused on the API
    config.api_only = true
  end
end