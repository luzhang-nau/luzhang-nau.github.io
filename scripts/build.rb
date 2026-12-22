# 本机便携 Ruby 使用与 GitHub Pages 232 匹配的 Jekyll 和 Sass。
require 'jekyll'
require 'jekyll-feed'
require 'jekyll-sitemap'
require 'jekyll-redirect-from'

config = Jekyll.configuration('url' => 'http://127.0.0.1:4080')
Jekyll::Site.new(config).process
puts "Built Jekyll #{Jekyll::VERSION}, Sass #{Sass::VERSION}"
