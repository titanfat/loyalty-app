class UserRepository
  class << self
    def find(id)
      User[id]
    end

    def find_with_template(id)
      User.eager(:template).where(id: id).first
    end
  end
end
