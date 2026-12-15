# frozen_string_literal: true

require 'open3'

Jekyll::Hooks.register :site, :pre_render do |site|
  homepage = site.pages.find { |page| page.path == 'index.md' }
  next unless homepage

  git = ['git', '-C', site.source]
  shallow, status = Open3.capture2(*git, 'rev-parse', '--is-shallow-repository', err: File::NULL)
  next unless status.success? && shallow.strip == 'false'

  date, status = Open3.capture2(
    { 'TZ' => 'America/New_York' }, *git,
    'log', '-1', '--format=%cd', '--date=format-local:%Y-%m-%d', '--', 'index.md',
    err: File::NULL
  )
  homepage.data['last_updated'] = date.strip if status.success? && !date.strip.empty?
rescue Errno::ENOENT
  # The homepage can look up the date through GitHub if the build has no Git.
end
