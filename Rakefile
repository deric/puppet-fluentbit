# frozen_string_literal: true

# Not managed by PDK, see Gemfile for details.
require 'voxpupuli/test/rake'

# Mirror the checks disabled in .puppet-lint.rc on top of the voxpupuli-test defaults
PuppetLint.configuration.send('disable_80chars')
PuppetLint.configuration.send('disable_class_inherits_from_params_class')
PuppetLint.configuration.send('disable_autoloader_layout')
PuppetLint.configuration.ignore_paths << 'types/**/*.pp'
PuppetLint.configuration.ignore_paths << 'vendor/**/*.pp'

begin
  require 'puppet_blacksmith/rake_tasks'
rescue LoadError
  # the :release bundler group is not installed
end
