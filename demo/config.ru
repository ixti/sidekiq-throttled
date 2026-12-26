# frozen_string_literal: true

require_relative "./app"

require "rack/session"
require "securerandom"
require "sidekiq/web"
require "sidekiq/throttled/web"

File.write(".session.key", SecureRandom.hex(32))
use Rack::Session::Cookie, secret: File.read(".session.key")

run Sidekiq::Web
