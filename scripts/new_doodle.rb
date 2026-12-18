# frozen_string_literal: true

require 'date'
require 'digest'
require 'optparse'
require 'tempfile'
require 'time'
require 'yaml'

alt_text = nil
post_date = nil
options = OptionParser.new do |parser|
  parser.banner = 'Usage: ruby scripts/new_doodle.rb [--date YYYY-MM-DD] [--alt TEXT] IMAGE "Post title"'
  parser.on('--date YYYY-MM-DD', 'Set the post date (defaults to today)') do |value|
    unless value.match?(/\A\d{4}-\d{2}-\d{2}\z/)
      raise OptionParser::InvalidArgument, 'expected YYYY-MM-DD'
    end

    post_date = Date.iso8601(value)
  rescue Date::Error
    raise OptionParser::InvalidArgument, 'expected a valid calendar date'
  end
  parser.on('--alt TEXT', 'Describe the comic for screen readers') { |text| alt_text = text.strip }
  parser.on('-h', '--help', 'Show usage') do
    puts parser
    exit
  end
end

begin
  options.parse!
rescue OptionParser::ParseError => error
  abort "#{error.message}\n#{options}"
end
abort options.to_s unless ARGV.length == 2

image_source, title = ARGV
title = title.strip
abort 'Enter a title for the comic.' if title.empty?
abort "Image file not found: #{image_source}" unless File.file?(image_source)

extension = File.extname(image_source).downcase
unless %w[.png .jpg .jpeg .gif .webp .avif .bmp].include?(extension)
  abort 'Use a PNG, JPEG, GIF, WebP, AVIF, or BMP image.'
end

slug = title.unicode_normalize(:nfkd).gsub(/\p{Mn}/, '').downcase
slug = slug.gsub(/[^a-z0-9]+/, '-').delete_prefix('-')[0, 100].delete_suffix('-')
slug = "doodle-#{Digest::SHA256.hexdigest(title)[0, 12]}" if slug.empty?

date = post_date ? Time.local(post_date.year, post_date.month, post_date.day, 12) : Time.now
basename = "#{date.strftime('%Y-%m-%d')}-#{slug}"
image_path = "doodles/#{basename}#{extension}"
post_path = "_doodles/#{basename}.html"
permalink = "/doodles/#{date.strftime('%Y/%m/%d')}/#{slug}/"

root = File.expand_path('..', __dir__)
image_destination = File.join(root, image_path)
post_destination = File.join(root, post_path)
front_matter = {
  'title' => title,
  'date' => date.iso8601,
  'permalink' => permalink,
  'images' => ["/#{image_path}"]
}
front_matter['alt_text'] = alt_text if alt_text && !alt_text.empty?

post = front_matter.to_yaml + <<~HTML
  ---

  <figure>
    {% assign comic_url = page.images[0] | relative_url %}
    {% assign default_alt = page.title | prepend: 'Comic for ' %}
    <a href="{{ comic_url }}">
      <img src="{{ comic_url }}" alt="{{ page.alt_text | default: default_alt | escape }}">
    </a>
  </figure>
HTML

begin
  Tempfile.create('.new-doodle-', File.dirname(image_destination), binmode: true) do |image_file|
    IO.copy_stream(image_source, image_file)
    image_file.close

    Tempfile.create('.new-doodle-', File.dirname(post_destination), encoding: 'UTF-8') do |post_file|
      post_file.write(post)
      post_file.close

      # Publish complete files and fail if either destination already exists.
      File.link(image_file.path, image_destination)
      begin
        File.link(post_file.path, post_destination)
      rescue SystemCallError
        File.unlink(image_destination)
        raise
      end
    end
  end
rescue Errno::EEXIST
  abort "A post or image already exists for #{basename}. Choose a different title."
rescue SystemCallError => error
  abort "Could not create the doodle: #{error.message}"
end

puts "Created #{post_path} and #{image_path}."
puts "Post URL: #{permalink}"
