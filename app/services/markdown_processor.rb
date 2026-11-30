class MarkdownProcessor
  attr_reader :markdown

  def self.convert_to_html(markdown) = new(markdown).convert_to_html

  def self.parse(markdown) = new(markdown).parsed_tree

  def initialize(markdown)
    @markdown = markdown
  end

  def parsed_tree
    @parsed_tree ||= Commonmarker.parse(markdown, **commonmarker_config)
  end

  def convert_to_html
    @html ||= Commonmarker.to_html(markdown, **commonmarker_config)
  end

  private

  def commonmarker_config
    @commonmarker_config ||= Rails.application.config.commonmarker
  end
end
