# frozen_string_literal: true

# Loads assets/js/theme-two-modes.js at the end of <head> (after theme.js has run) on every page,
# so the theme switch only has two modes (light and dark).
# (Editing the theme's head template would be simpler, but this starter's style contract
# check in CI forbids an _includes folder.)

Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  next unless item.output_ext == ".html" && item.output&.include?("/assets/js/theme.js")

  base = item.site.config["baseurl"].to_s
  tag = %(<script src="#{base}/assets/js/theme-two-modes.js"></script>)
  item.output = item.output.sub("</head>") { "  #{tag}\n</head>" }
end
