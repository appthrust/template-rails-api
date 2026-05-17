require "rails"
require "action_controller/railtie"
Bundler.require(*Rails.groups)
module AppthrustTemplate
  class Application < Rails::Application
    config.load_defaults 7.2
    config.api_only = true
    config.eager_load = false
    config.secret_key_base = ENV.fetch("SECRET_KEY_BASE", "appthrust-dev-secret")
  end
end
