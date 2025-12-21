require "net/http"
require "json"

class ReconApiClient
  # This points to your OTHER app (recon_api) running on port 3000
  API_URL = "http://localhost:3000/recon".freeze

  def self.ask(query, history)
    uri = URI(API_URL)

    # Format history for the API
    formatted_history = history.map { |m| { role: m.role, content: m.content } }

    request = Net::HTTP::Post.new(uri, "Content-Type" => "application/json")
    request.body = { query: query, history: formatted_history }.to_json

    # Set a long timeout because Deep Research takes time
    response = Net::HTTP.start(uri.hostname, uri.port, read_timeout: 300) do |http|
      http.request(request)
    end

    if response.is_a?(Net::HTTPSuccess)
      JSON.parse(response.body).symbolize_keys
    else
      { error: "API Error: #{response.code} - #{response.body}" }
    end
  rescue => e
    { error: "Connection Failed: #{e.message}" }
  end
end
