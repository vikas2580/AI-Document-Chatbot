class OpenaiService
  include HTTParty
  base_uri "https://openrouter.ai/api/v1"

  def self.ask(question)

    response = post(
      "/chat/completions",
      headers: {
        "Content-Type" => "application/json",
        "Authorization" => "Bearer #{ENV['OPENAI_API_KEY']}",
        "HTTP-Referer" => "http://localhost:3000",
        "X-Title" => "Rails AI Chatbot"
      },
      body: {
        model: "openai/gpt-4o-mini",
        messages: [
          { role: "user", content: question }
        ]
      }.to_json
    )

    parsed = response.parsed_response

    return parsed["error"]["message"] if parsed["error"]

    parsed["choices"][0]["message"]["content"]
  end
end

# class OpenaiService
#   include HTTParty
#   base_uri "https://api.openai.com"

#   def self.ask(question)

#     response = post(
#       "/v1/chat/completions",
#       headers: {
#         "Content-Type" => "application/json",
#         "Authorization" => "Bearer #{ENV['OPENAI_API_KEY']}"
#       },
#       body: {
#         model: "gpt-4o-mini",
#         messages: [
#           { role: "user", content: question }
#         ]
#       }.to_json
#     )

#     parsed = response.parsed_response

#     return "OpenAI API error: #{parsed}" unless parsed["choices"]

#     parsed["choices"][0]["message"]["content"]
#   end
# end