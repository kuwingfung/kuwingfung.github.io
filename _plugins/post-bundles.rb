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
# Plain dated files (_posts/2026-12-01-my-post.md) keep working as before.
# Preview bundles from _posts/_drafts/my-post/index.md with jekyll serve --drafts.

module Jekyll
  module PostBundles
    INDEX_NAMES = %w(index.md index.markdown index.html).freeze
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
        doc.data["slug"] = slug if doc.data["slug"] == File.basename(index, ".*")
        doc.data["title"] = Utils.titleize_slug(slug) if doc.data["title"] == "Index"
        if date_str && !doc.data.key?("date")
          doc.data["date"] = Utils.parse_date(date_str, "Invalid date in post folder #{folder}")
        end
        if draft
          doc.data["draft"] = true
          doc.data["date"] ||= doc.source_file_mtime
          doc.data["layout"] ||= "post"
          doc.data["permalink"] = "/writing/drafts/:title/"
          doc.data["sitemap"] = false
        end
        next unless site.publisher.publish?(doc)

        site.posts.docs << doc
        add_assets(site, doc, folder_path, index)
      end
    end

    def self.add_assets(site, doc, folder_path, index)
      url_dir = doc.url.end_with?("/") ? doc.url : File.dirname(doc.url)
      Dir.glob("**/*", base: folder_path).sort.each do |rel|
        full = File.join(folder_path, rel)
        next if File.directory?(full) || full == index
        next if File.basename(rel).start_with?(".", "_", "#") || rel.end_with?("~")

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
