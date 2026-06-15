require 'sequel'
require 'sqlite3'
require 'byebug'

DB = Sequel.connect("sqlite://#{File.expand_path('test.db', __dir__)}")
