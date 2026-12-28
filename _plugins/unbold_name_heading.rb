# frozen_string_literal: true

# al_folio_core's About layout prints the first name in bold in the big name heading
# (<span class="font-weight-bold">Hieu</span> Q. Dinh). This hook drops the bold so the
# whole name has the same weight. (A local _layouts/about.liquid override would be simpler,
# but this starter's style contract check in CI forbids a _layouts folder.)

Jekyll::Hooks.register :pages, :post_render do |page|
  next unless page.data["layout"] == "about" && page.output

  first = Regexp.escape(page.site.config["first_name"].to_s)
  page.output = page.output.sub(%r{<span class="font-weight-bold">(#{first})</span>}, '\1')
end
