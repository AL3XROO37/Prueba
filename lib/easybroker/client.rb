require "faraday"
require "json"

module EasyBroker
  class Client
    BASE_URL = "https://api.stagingeb.com/v1"

    def initialize(api_key:)
      @connection = Faraday.new(
        url: BASE_URL,
        headers: {
          "X-Authorization" => api_key,
          "Content-Type" => "application/json",
          "Accept" => "application/json"
        }
      )
    end

    def get(path, params = {})
      response = @connection.get(path, params)

      unless response.success?
        raise "API Error #{response.status}: #{response.body[0..200]}"
      end

      JSON.parse(response.body)
    end
  end
end
