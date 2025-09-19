# If the configuration sets `open_external_links_in_new_tab` to a truthy value,
# add 'target=_blank' to external anchor tags and remove target from internal ones

# frozen_string_literal: true
require 'nokogiri'

Jekyll::Hooks.register [:notes], :post_convert do |doc|
  convert_links(doc)
end

Jekyll::Hooks.register [:pages], :post_convert do |doc|
  # jekyll considers anything at the root as a page,
  # we only want to consider actual pages
  next unless doc.path.start_with?('_pages/')
  convert_links(doc)
end

def external_href?(href)
  return false if href.nil? || href.strip.empty?
  return false if href.start_with?('#')
  # protocol-relative or absolute http(s)
  return true if href.start_with?('//')
  return true if href.start_with?('http://') || href.start_with?('https://')
  false
end

def convert_links(doc)
  open_external_links_in_new_tab = !!doc.site.config["open_external_links_in_new_tab"]

  parsed_doc = Nokogiri::HTML::DocumentFragment.parse(doc.content)
  parsed_doc.css('a').each do |link|
    href = link['href']
    if open_external_links_in_new_tab && external_href?(href) && !link['class'].to_s.match(/\b(internal-link|footnote|reversefootnote)\b/)
      link.set_attribute('target', '_blank')
    else
      # Ensure internal links (and anchors) do NOT open in new tab
      link.remove_attribute('target') if link.has_attribute?('target')
    end
  end
  doc.content = parsed_doc.inner_html
end
