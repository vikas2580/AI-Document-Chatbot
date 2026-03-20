class Api::V1::ChatController < ApplicationController

  def create
    question = params[:message]

    docs = Document.limit(3)

    context = docs.map(&:content).join("\n")

    prompt = "
    Answer the question based on this context:

    #{context}

    Question: #{question}
    "

    ai_response = OpenaiService.ask(prompt)

    chat = Chat.create!(
      message: question,
      response: ai_response
    )

    render json: {
      user_message: chat.message,
      ai_response: chat.response
    }
  end
end