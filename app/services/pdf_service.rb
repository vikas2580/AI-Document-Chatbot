require "pdf-reader"

class PdfService

  def self.extract(file)

    reader = PDF::Reader.new(StringIO.new(file.download))
    text = ""

    reader.pages.each do |page|
      text += page.text
    end

    text
  end
end