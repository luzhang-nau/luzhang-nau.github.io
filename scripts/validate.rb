# frozen_string_literal: true

require 'yaml'
require 'uri'

fields = {
  'publications' => %w[year label title url authors journal],
  'projects' => %w[title role funding period status],
  'graduate_students' => %w[year name research],
  'innovation_and_competitions' => %w[year members],
  'courses' => %w[level name audience semester],
  'news' => %w[content]
}
fields.each do |file, keys|
  rows = YAML.safe_load_file("_data/#{file}.yml")
  abort "#{file}: expected a list" unless rows.is_a?(Array)
  rows.each_with_index do |row, i|
    ref = "#{file} ##{i + 1}"
    abort "#{ref}: expected a record" unless row.is_a?(Hash)
    keys.each do |key|
      abort "#{ref}: missing #{key}" if row[key].to_s.strip.empty?
    end
    %w[members achievements].each do |key|
      next unless row.key?(key)
      list = row[key]
      abort "#{ref}: invalid #{key}" unless list.is_a?(Array) && list.all? { |s| s.is_a?(String) && !s.strip.empty? }
      abort "#{ref}: empty team" if key == 'members' && list.empty?
    end
    if row['url']
      url = URI.parse(row['url'])
      abort "#{ref}: invalid url" unless url.is_a?(URI::HTTP) && url.host
    end
    if row['email'] && !row['email'].match?(/\A[^@\s]+@[^@\s]+\.[^@\s]+\z/)
      abort "#{ref}: invalid email"
    end
  end
  if file == 'publications'
    rows.group_by { |row| row['title'] }.each_value do |papers|
      warn 'Warning: duplicate paper title' if papers.size > 1
    end
  end
  puts "#{file}: #{rows.length}"
end
