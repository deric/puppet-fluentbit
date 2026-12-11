# frozen_string_literal: true

begin
  require 'voxpupuli/acceptance/rake'
rescue LoadError
  # the :system_tests bundler group is not installed
end
