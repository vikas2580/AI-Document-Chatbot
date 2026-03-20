class EmbeddingService
  include HTTParty

  base_uri "https://api.openai.com/v1"

  def self.embed(text)

    response = post(
      "/embeddings",
      headers: {
        "Content-Type" => "application/json",
        "Authorization" => "Bearer #{ENV["OPENAI_API_KEY"]}"
      },
      body: {
        model: "text-embedding-3-small",
        input: text
      }.to_json
    )

    response.parsed_response["data"][0]["embedding"]
  end
end