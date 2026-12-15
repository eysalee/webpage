# frozen_string_literal: true

require 'open3'

Jekyll::Hooks.register :site, :pre_render do |site|
  git = ['git', '-C', site.source, '--literal-pathspecs']
  shallow, status = Open3.capture2(*git, 'rev-parse', '--is-shallow-repository', err: File::NULL)
  next unless status.success? && shallow.strip == 'false'

  sources_by_layout = site.data.fetch('page_update_sources', {})
  site.pages.each do |page|
    sources = sources_by_layout[page.data['layout']]
    additional_paths = page.data['last_updated_files']
    next unless sources || additional_paths || page.path == 'index.md'

    paths = [page.path] + Array(additional_paths)
    if sources
      paths.concat(sources.fetch('files'))
      sources.fetch('data_fields').each do |field, includes|
        data_key = page.data[field]
        next unless data_key

        paths << "_data/#{data_key}.yml"
        paths.concat(includes)
      end
    end

    date, status = Open3.capture2(
      { 'TZ' => 'America/New_York' }, *git,
      'log', '-1', '--format=%cd', '--date=format-local:%Y-%m-%d', '--', *paths,
      err: File::NULL
    )
    page.data['last_updated'] = date.strip if status.success? && !date.strip.empty?
  end
rescue Errno::ENOENT
  # The date label can look up the commit through GitHub if the build has no Git.
end
