# jekyll-spaceship replaces hand-written excerpts in posts that contain,
# for example, a table or mermaid diagram. This puts the original one back.
Jekyll::Hooks.register :site, :post_read do |site|
  site.documents.each do |doc|
    excerpt = doc.data["excerpt"]
    doc.data["written_excerpt"] = excerpt if excerpt.is_a?(String)
  end
end

Jekyll::Hooks.register :documents, :post_render, priority: :low do |doc|
  written = doc.data["written_excerpt"]
  doc.data["excerpt"] = written if written
end
