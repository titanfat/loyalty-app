# frozen_string_literal: true

require_relative 'db'

require 'zeitwerk'

loader = Zeitwerk::Loader.new
loader.push_dir(File.expand_path('../app/models', __dir__))
loader.push_dir(File.expand_path('../app/repositories', __dir__))
loader.push_dir(File.expand_path('../app/services', __dir__))
loader.setup
