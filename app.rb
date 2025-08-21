require 'sinatra'
require 'json'

class App < Sinatra::Base
  set :bind, '0.0.0.0'
  set :port, 4567

  get '/' do
    'Hello from a signed container!'
  end

  get '/health' do
    content_type :json
    { status: 'healthy', timestamp: Time.now.iso8601 }.to_json
  end

  get '/version' do
    content_type :json
    { 
      app: 'sample-ruby-app',
      version: ENV['APP_VERSION'] || '1.0.0',
      ruby_version: RUBY_VERSION
    }.to_json
  end
end