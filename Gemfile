# frozen_string_literal: true

# This Gemfile is not managed by PDK: the PDK template only supports the
# proprietary puppet gem, while this module is tested with the OpenVox gem
# (https://voxpupuli.org/openvox/) using the Vox Pupuli test stack.
#
# Select the OpenVox version with OPENVOX_GEM_VERSION, for example:
#   OPENVOX_GEM_VERSION='~> 9.0' bundle install

source ENV['GEM_SOURCE'] || 'https://rubygems.org'

group :test do
  gem 'voxpupuli-test', '~> 15.0', require: false
end

group :development do
  gem 'guard-rake', require: false
  gem 'puppet-debugger', '~> 1.6', require: false
end

group :system_tests do
  gem 'voxpupuli-acceptance', '~> 4.0', require: false
end

group :release do
  gem 'puppet-blacksmith', '~> 9.0', require: false
end

gem 'rake', require: false
# jgrep < 1.6 (the last release for Ruby 3.2) calls JSON.create_id=, removed in json 3
gem 'json', '< 3', require: false, groups: [:test] if RUBY_VERSION < '3.3'
gem 'openvox', ENV.fetch('OPENVOX_GEM_VERSION', ['>= 8', '< 10']), require: false, groups: [:test]
gem 'openfact', ENV['OPENFACT_GEM_VERSION'], require: false, groups: [:test] if ENV['OPENFACT_GEM_VERSION']

# Evaluate Gemfile.local and ~/.gemfile if they exist
extra_gemfiles = [
  "#{__FILE__}.local",
  File.join(Dir.home, '.gemfile'),
]

extra_gemfiles.each do |gemfile|
  next unless File.file?(gemfile) && File.readable?(gemfile)

  # rubocop:disable Security/Eval
  eval(File.read(gemfile), binding)
  # rubocop:enable Security/Eval
end
# vim: syntax=ruby
