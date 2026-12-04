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
  # Falls back to _data/scholar_citations.yml when Scholar blocks the request.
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

    # Last good counts, committed to the repo. Scholar answers requests from a
    # home connection but returns 403 to GitHub Actions, so the deploy build
    # falls back to this file. A successful local build refreshes it.
    CACHE_FILE = File.join("_data", "scholar_citations.yml")

    def self.cache_path(site)
      File.join(site.source, CACHE_FILE)
    end

    def self.read_cache(site)
      path = cache_path(site)
      return {} unless File.file?(path)
      data = YAML.safe_load(File.read(path)) || {}
      data["counts"].is_a?(Hash) ? data["counts"] : {}
    rescue StandardError => e
      Jekyll.logger.warn "Scholar:", "could not read #{CACHE_FILE}: #{e.message}"
      {}
    end

    def self.write_cache(site, counts)
      return if counts.empty? || counts == read_cache(site)
      body = "# Google Scholar citation counts, written by _plugins/google-scholar-citations.rb\n" \
             "# on a build that could reach Scholar. Used when Scholar blocks the build (CI).\n" +
             { "updated" => Time.now.strftime("%Y-%m-%d"), "counts" => counts.sort.to_h }.to_yaml
      File.write(cache_path(site), body)
      Jekyll.logger.info "Scholar:", "updated #{CACHE_FILE}"
    rescue StandardError => e
      Jekyll.logger.warn "Scholar:", "could not write #{CACHE_FILE}: #{e.message}"
    end

    def self.profile_counts(site, scholar_id)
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

      if counts.empty?
        counts = read_cache(site)
        Jekyll.logger.info "Scholar:", "using #{counts.size} cached counts from #{CACHE_FILE}" unless counts.empty?
      else
        write_cache(site, counts)
      end
      Profiles[scholar_id] = counts
    end

    def render(context)
      article_id = context[@article_id.strip]
      scholar_id = context[@scholar_id.strip]
      counts = GoogleScholarCitationsTag.profile_counts(context.registers[:site], scholar_id)
      return "N/A" unless counts.key?(article_id)

      n = counts[article_id]
      return n.to_s if n < 1000

      Helpers.number_to_human(n, format: '%n%u', precision: 1, significant: false,
                              units: { thousand: 'K', million: 'M', billion: 'B' })
    end
  end
end

Liquid::Template.register_tag('google_scholar_citations', Jekyll::GoogleScholarCitationsTag)
