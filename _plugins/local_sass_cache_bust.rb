# frozen_string_literal: true

# main.css is linked as /assets/css/main.css?v=<hash>. The theme computes that hash
# from its own Sass only, so edits to this site's overrides in _sass/ (for example
# _sass/_themes.scss) left the URL unchanged and browsers kept serving the cached,
# older stylesheet. Mix this site's _sass/ files into the hash as well.
module LocalSassCacheBust
  private

  def directory_files_content
    local_sass = Dir[File.join("_sass", "**", "*")].sort.reject { |f| File.directory?(f) }
    super + local_sass.map { |f| File.read(f) }.join
  end
end

Jekyll::Hooks.register :site, :after_init do
  next unless defined?(Jekyll::CacheBust::CacheDigester)

  digester = Jekyll::CacheBust::CacheDigester
  digester.prepend(LocalSassCacheBust) unless digester.ancestors.include?(LocalSassCacheBust)
end
