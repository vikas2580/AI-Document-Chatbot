class Api::V1::DocumentsController < ApplicationController

  def create

    document = Document.create!
    document.file.attach(params[:file])

    text = PdfService.extract(document.file)

    document.update!(content: text)

    render json: { message: "PDF uploaded and processed" }
  end
end