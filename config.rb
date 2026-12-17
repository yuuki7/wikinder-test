require 'commonmarker'

GitHub::Markup::Markdown::MARKDOWN_GEMS['commonmarker'] = proc { |content, options: {}|
  Commonmarker.to_html(
    content,
    options: {
      extension: {
        strikethrough: true,
        table: true,
        autolink: true,
        tasklist: true,
        tagfilter: true
      }
    }
  )
}
