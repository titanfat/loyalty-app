# frozen_string_literal: true

class User < Sequel::Model(:users)
  many_to_one :template, key: :template_id
  one_to_many :operations, key: :user_id
end
