# frozen_string_literal: true

require 'commonmarker'
require 'github/markup'

GitHub::Markup::Markdown::MARKDOWN_GEMS.replace(
  'commonmarker' => proc do |markdown|
    Commonmarker.to_html(markdown, options: {
      render: {
        unsafe: true,
      },
      extension: {
        autolink: true,
        footnotes: true,
        strikethrough: true,
        table: true,
        tagfilter: true,
        tasklist: true,
      },
    })
  end
)
