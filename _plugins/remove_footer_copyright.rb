# frozen_string_literal: true

# Removes the "© Copyright <year> <name>." line that al_folio_core's footer always prints.
# If the footer has nothing else left in it, the whole footer is removed.
# (A local _includes/footer.liquid override would be simpler, but this starter's
# style contract check in CI forbids an _includes folder.)

module RemoveFooterCopyright
  FOOTER = %r{<footer\b[^>]*role="contentinfo"[^>]*>.*?</footer>}m

  def self.clean(html, site)
    names = %w(first_name middle_name last_name).map { |key| Regexp.escape(site.config[key].to_s) }.reject(&:empty?)
    copyright = /(?:&copy;|©)\s*Copyright\s+\d{4}\s+#{names.join('\s+')}\.\s*/
    html.sub(FOOTER) do |footer|
      footer = footer.sub(copyright, "")
      footer.gsub(/<[^>]+>/, "").strip.empty? ? "" : footer
    end
  end
end

Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  next unless item.output_ext == ".html" && item.output&.include?("contentinfo")

  item.output = RemoveFooterCopyright.clean(item.output, item.site)
end
