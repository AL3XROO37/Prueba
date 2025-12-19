require_relative "lib/easybroker/client"
require_relative "lib/easybroker/properties"

api_key = ENV.fetch("EASYBROKER_API_KEY") do
  raise "Missing EASYBROKER_API_KEY environment variable"
end

client = EasyBroker::Client.new(api_key: api_key)
properties = EasyBroker::Properties.new(client)

properties.print_titles
