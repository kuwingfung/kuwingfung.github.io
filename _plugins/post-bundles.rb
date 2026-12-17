# Folder-style posts ("post bundles").
#
#   _posts/2026-12-01-my-post/
#     index.md        <- the post (front matter + Markdown)
#     figure.png      <- any other files: images, PDFs, data...
#     img/plot.svg    <- subfolders are fine too
#
# The folder name gives the date and slug (like a normal post filename), so
# the post is published at /writing/2026/my-post/ and its files are copied
# next to it. Inside the post, reference them relatively: ![plot](img/plot.svg)
#
# Front matter `date`, `title` and `slug` still override the folder name.
#
# Chinese version: put zh.md next to index.md. It is published at
# <post url>zh.html with the post's front matter (date, tags, ...), which
# zh.md's own front matter overrides (title, subtitle, ...). It shares the
# folder's files, is not listed separately on the Writing page, and the post
# gets an English / 繁體 / 简体 switch (see _includes/post-lang.liquid).
# Unlisted posts: `show: false` in index.md builds the post (and zh.html) at
# its normal URL but keeps it off the Writing page, tag/year pages, the feed,
# search and the sitemap, so only people with the link find it.
# Plain dated files (_posts/2026-12-01-my-post.md) keep working as before.
# Preview bundles from _posts/_drafts/my-post/index.md with jekyll serve --drafts.

module Jekyll
  module PostBundles
    INDEX_NAMES = %w(index.md index.markdown index.html).freeze
    TRANSLATION_NAMES = %w(zh.md zh.markdown).freeze
    FOLDER_MATCHER = %r!\A(\d{4}-\d{1,2}-\d{1,2})-(.+)\z!.freeze

    # A file inside a bundle, written next to its post's URL.
    class Asset < StaticFile
      def initialize(site, rel_dir, name, url_dir)
        super(site, site.source, rel_dir, name)
        @url_dir = url_dir
      end

      def url
        File.join(@url_dir, @relative_subpath || "", @name).squeeze("/")
      end

      def relative_subpath=(value)
        @relative_subpath = value
      end

      def destination(dest)
        @site.in_dest_dir(dest, Jekyll::URL.unescape_path(url))
      end
    end

    def self.read(site)
      read_bundles(site, site.in_source_dir("_posts"))
      if site.show_drafts
        read_bundles(site, site.in_source_dir("_posts", "_drafts"), draft: true)
        page = PageWithoutAFile.new(site, site.source, "writing/drafts", "index.html")
        page.data.merge!("layout" => "drafts", "title" => "Draft posts", "sitemap" => false)
        site.pages << page
      end
      site.posts.docs.sort!
    end

    def self.read_bundles(site, posts_dir, draft: false)
      return unless File.directory?(posts_dir)

      Dir.glob("*/", base: posts_dir).sort.each do |entry|
        folder = entry.delete_suffix("/")
        folder_path = File.join(posts_dir, folder)
        match = FOLDER_MATCHER.match(folder)
        next unless draft || match

        index = INDEX_NAMES.map { |n| File.join(folder_path, n) }.find { |p| File.file?(p) }
        next unless index

        date_str, slug = match ? match.captures : [nil, folder]
        doc = Document.new(index, :site => site, :collection => site.posts)
        doc.read
        strip_path_categories(doc, posts_dir, folder)
        doc.data["slug"] = slug if doc.data["slug"] == File.basename(index, ".*")
        doc.data["title"] = Utils.titleize_slug(slug) if doc.data["title"] == "Index"
        if date_str && !doc.data.key?("date")
          doc.data["date"] = Utils.parse_date(date_str, "Invalid date in post folder #{folder}")
        end
        doc.data["layout"] ||= "post"
        if draft
          doc.data["draft"] = true
          doc.data["date"] ||= doc.source_file_mtime
          doc.data["permalink"] = "/writing/drafts/:title/"
          doc.data["sitemap"] = false
        end
        next unless site.publisher.publish?(doc)

        # `show: false`: an unlisted post. It is built at its usual URL but
        # lives in its own collection, so nothing that lists site.posts (the
        # Writing page, tag/year archives, feed, search, latest posts) sees it.
        if !draft && doc.data["show"] == false
          unlisted = unlisted_collection(site)
          url = "/writing/#{doc.data['date'].strftime('%Y')}/#{doc.data['slug'] || slug}/"
          doc = Document.new(index, :site => site, :collection => unlisted)
          doc.read
          strip_path_categories(doc, posts_dir, folder)
          doc.data["date"] ||= Utils.parse_date(date_str, "Invalid date in post folder #{folder}") if date_str
          doc.data["layout"] ||= "post"
          doc.data["title"] = Utils.titleize_slug(slug) if doc.data["title"] == "Index"
          doc.data["permalink"] ||= url
          doc.data["sitemap"] = false
          unlisted.docs << doc
        else
          site.posts.docs << doc
        end
        translation = add_translation(site, doc, folder_path)
        add_assets(site, doc, folder_path, [index, translation].compact)
      end
    end

    # Jekyll turns the folders in a post's path into categories ("_posts",
    # "_drafts", the post's own folder). Keep only categories from front matter.
    def self.strip_path_categories(doc, posts_dir, folder)
      path_dirs = posts_dir.delete_prefix(doc.site.source).split("/").reject(&:empty?)
      junk = (path_dirs + path_dirs.map { |d| d.delete_prefix("_") } + [folder, "_posts", "posts", "_drafts", "drafts"]).uniq
      doc.data["categories"] = Array(doc.data["categories"]).reject { |c| junk.include?(c.to_s) }
    end

    def self.unlisted_collection(site)
      site.config["collections"] ||= {}
      site.config["collections"]["unlisted"] ||= { "output" => true }
      site.collections["unlisted"] ||= Collection.new(site, "unlisted")
    end

    # The Chinese page of a post: a Page with the post's layout and front
    # matter, written next to the post so relative links to its files work.
    def self.add_translation(site, doc, folder_path)
      path = TRANSLATION_NAMES.map { |n| File.join(folder_path, n) }.find { |p| File.file?(p) }
      return unless path

      rel_dir = folder_path.delete_prefix(site.source + "/")
      page = Page.new(site, site.source, rel_dir, File.basename(path))
      own = page.data.dup
      inherited = doc.data.reject { |k, _| %w(permalink excerpt title subtitle description slug).include?(k) }
      page.data.replace(inherited.merge(own))
      page.data["layout"] ||= "post"
      page.data["title"] ||= doc.data["title"]
      page.data["subtitle"] = doc.data["subtitle"] unless own.key?("subtitle")
      script = own["zh_script"] || doc.data["zh_script"]
      page.data["lang"] = own["lang"] || (script == "hans" ? "zh-Hans" : "zh-Hant")
      url_dir = doc.url.end_with?("/") ? doc.url : File.dirname(doc.url) + "/"
      page.data["permalink"] = url_dir + "zh.html"
      page.data["translation_en"] = doc.url
      page.data["title_en"] = doc.data["title"]
      page.data["sitemap"] = false if doc.data["sitemap"] == false
      doc.data["translation_zh"] = page.data["permalink"]
      site.pages << page
      path
    end

    def self.add_assets(site, doc, folder_path, skip)
      url_dir = doc.url.end_with?("/") ? doc.url : File.dirname(doc.url)
      Dir.glob("**/*", base: folder_path).sort.each do |rel|
        full = File.join(folder_path, rel)
        next if File.directory?(full) || skip.include?(full)
        next if File.basename(rel).start_with?(".", "_", "#") || rel.end_with?("~")
        # Folders listed in post_bundle_exclude (e.g. xarticle/) stay in the repo but are not published.
        next if Array(site.config["post_bundle_exclude"]).include?(rel.split("/").first)

        sub = File.dirname(rel)
        rel_dir = File.dirname(full).delete_prefix(site.source + "/")
        asset = Asset.new(site, rel_dir, File.basename(rel), url_dir)
        asset.relative_subpath = sub == "." ? "" : sub
        site.static_files << asset
      end
    end
  end

  Hooks.register :site, :after_init do |site|
    local_server = site.config["serving"] && %w(127.0.0.1 localhost ::1).include?(site.config["host"])
    site.show_drafts = !!(site.show_drafts && Jekyll.env == "development" && local_server)
    site.config["show_drafts"] = site.show_drafts
  end

  Hooks.register :site, :post_read do |site|
    PostBundles.read(site)
  end
end
