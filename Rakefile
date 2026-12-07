# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'fileutils'
require 'open3'
require 'rake/testtask'
require 'rubocop/rake_task'
require 'steep/rake_task'

RuboCop::RakeTask.new(:rubocop)

Steep::RakeTask.new(:steep) do |task|
  task.check.severity_level = :error
end

Rake::TestTask.new(:test) do |task|
  task.libs << 'lib' << 'test'
  task.pattern = 'test/**/*_test.rb'
  task.verbose = false
end

# Messages RDoc prints for unresolved references, unparsable files and undocumented items.
# Ruby's own load-time warnings are not matched, so only RDoc's output counts.
RDOC_WARNING = /can't|Failed to|error loading|not documented/

def rdoc_output(*)
  output, status = Open3.capture2e('rdoc', *)
  puts output
  abort "rdoc exited with status #{status.exitstatus}" unless status.success?

  output
end

desc 'Generate API docs into build/docs, failing on any RDoc warning or undocumented item'
task :docs do
  FileUtils.rm_rf('build/docs')
  output = rdoc_output('--op', 'build/docs', '--main', 'README.md', '--warn-missing-rdoc-ref', 'README.md', 'lib')
  output += rdoc_output('--coverage-report=1', 'README.md', 'lib')
  abort 'RDoc reported warnings or undocumented items' if output.match?(RDOC_WARNING)
end

task default: :test
