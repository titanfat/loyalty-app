class Operation < Sequel::Model(:operations)
  many_to_one :user, key: :user_id
end
