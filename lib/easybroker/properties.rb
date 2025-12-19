module EasyBroker
  class Properties
    def initialize(client)
      @client = client
    end

    def all
      properties = []
      page = 1

      loop do
        response = @client.get("properties", page: page, limit: 20)

        content = response.fetch("content", [])
        pagination = response.fetch("pagination") { raise "Invalid API response" }
        total = pagination.fetch("total") { raise "Invalid API response" }

        break if content.empty?

        properties.concat(content)
        break if properties.size >= total

        page += 1
      end

      properties
    end


    def print_titles
      all.each do |property|
        puts property["title"]
      end
    end
  end
end
