# frozen_string_literal: true

# al_folio_core prints the first name in bold in two places:
#   - the big name heading on the home page (_layouts/about.liquid), and
#   - the name at the top left of the menu bar on every other page (_includes/header.liquid).
# This hook drops that bold so the whole name has the same weight everywhere.
# (Local _layouts/ or _includes/ overrides would be simpler, but this starter's
# style contract check in CI forbids those folders.)

Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  next unless item.output_ext == ".html" && item.output&.include?("font-weight-bold")

  first = Regexp.escape(item.site.config["first_name"].to_s)
  next if first.empty?

  item.output = item.output.gsub(%r{<span class="font-weight-bold">\s*(#{first})\s*</span>}, '\1')
end
