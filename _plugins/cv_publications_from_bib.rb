# frozen_string_literal: true

# Fills the "Publications" section of the CV page (_data/cv.yml) from
# _bibliography/papers.bib at build time, so the CV and the Publications page
# always list the same papers. Add papers to papers.bib only.

require "bibtex"

module CvPublicationsFromBib
  class Generator < Jekyll::Generator
    safe true
    priority :highest

    SECTION = "Publications"

    def generate(site)
      cv = site.data.dig("cv", "cv")
      return Jekyll.logger.warn("CV publications:", "no cv.yml data found") unless cv

      scholar = site.config["scholar"] || {}
      source = File.join(site.source, scholar["source"] || "_bibliography", scholar["bibliography"] || "papers.bib")
      return Jekyll.logger.warn("CV publications:", "#{source} not found") unless File.exist?(source)

      text = File.read(source, encoding: "UTF-8").sub(/\A---\s*\n.*?\n---\s*\n/m, "")
      bib = BibTeX.parse(text, filter: :latex)

      entries = bib.entries.values.each_with_index.map { |entry, index| [entry, index] }
      entries.sort_by! { |entry, index| [-entry[:year].to_s.to_i, index] }

      cv["sections"] ||= {}
      cv["sections"][SECTION] = entries.map { |entry, _| to_cv(entry) }
      Jekyll.logger.info("CV publications:", "#{entries.size} papers from #{File.basename(source)}")
    end

    private

    def clean(value)
      value.to_s.gsub(/[{}]/, "").gsub(/\s+/, " ").strip
    end

    def to_cv(entry)
      authors = entry.author ? entry.author.map { |name| clean("#{name.first} #{name.last}").delete("*") } : []
      venue = clean(entry[:journal] || entry[:series] || entry[:booktitle])
      url = if entry[:doi] then "https://doi.org/#{clean(entry[:doi])}"
            elsif entry[:arxiv] then "https://arxiv.org/abs/#{clean(entry[:arxiv])}"
            elsif entry[:url] then clean(entry[:url])
            end
      item = {
        "title" => clean(entry[:title]),
        "authors" => authors,
        "publisher" => venue,
        "releaseDate" => clean(entry[:year]).to_i
      }
      item["url"] = url if url
      item
    end
  end
end
