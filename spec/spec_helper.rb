# frozen_string_literal: true

# Not managed by PDK, see Gemfile for details.
require 'voxpupuli/test/spec_helper'

RSpec.configure do |c|
  c.hiera_config = 'spec/hiera.yaml'
end

add_mocked_facts!

# Facts specified in spec/default_facts.yml override the values provided by rspec-puppet-facts.
default_facts_file = File.join(__dir__, 'default_facts.yml')
if File.exist?(default_facts_file)
  facts = YAML.safe_load(File.read(default_facts_file))
  facts&.each do |name, value|
    add_custom_fact name.to_sym, value
  end
end
