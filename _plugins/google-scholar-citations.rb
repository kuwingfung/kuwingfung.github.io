require "active_support/all"
require 'nokogiri'
require 'open-uri'

module Helpers
  extend ActiveSupport::NumberHelper
end

module Jekyll
  # {% google_scholar_citations scholar_id article_id %}
  #
  # Renders the "Cited by" count of one article. Counts are read from the
  # author's Scholar profile page (one request per build, cached), because
  # Scholar redirects automated requests for individual article pages.
  # Renders "N/A" when the count cannot be determined.
  class GoogleScholarCitationsTag < Liquid::Tag
    Profiles = {}

    USER_AGENT = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 " \
                 "(KHTML, like Gecko) Chrome/120.0 Safari/537.36".freeze

    def initialize(tag_name, params, tokens)
      super
      splitted = params.split(" ").map(&:strip)
      @scholar_id = splitted[0]
      @article_id = splitted[1]
    end

    def self.profile_counts(scholar_id)
      return Profiles[scholar_id] if Profiles.key?(scholar_id)

      counts = {}
      begin
        url = "https://scholar.google.com/citations?user=#{scholar_id}&hl=en&cstart=0&pagesize=100"
        doc = Nokogiri::HTML(URI.open(url, "User-Agent" => USER_AGENT, read_timeout: 20))
        doc.css("tr.gsc_a_tr").each do |row|
          link = row.at_css("a.gsc_a_at")
          article = link && link["href"].to_s[/citation_for_view=[^:]+:([\w-]+)/, 1]
          next unless article
          cell = row.at_css("td.gsc_a_c")
          cited = cell && cell.text.strip[/\A\d[\d,]*/]
          counts[article] = cited ? cited.delete(",").to_i : 0
        end
        Jekyll.logger.info "Scholar:", "fetched #{counts.size} citation counts for #{scholar_id}"
      rescue StandardError => e
        Jekyll.logger.warn "Scholar:", "could not fetch profile #{scholar_id}: #{e.class} - #{e.message}"
      end
      Profiles[scholar_id] = counts
    end

    def render(context)
      article_id = context[@article_id.strip]
      scholar_id = context[@scholar_id.strip]
      counts = GoogleScholarCitationsTag.profile_counts(scholar_id)
      return "N/A" unless counts.key?(article_id)

      n = counts[article_id]
      return n.to_s if n < 1000

      Helpers.number_to_human(n, format: '%n%u', precision: 1, significant: false,
                              units: { thousand: 'K', million: 'M', billion: 'B' })
    end
  end
end

Liquid::Template.register_tag('google_scholar_citations', Jekyll::GoogleScholarCitationsTag)
