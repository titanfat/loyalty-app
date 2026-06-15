class ProductRepository
  class << self
    def products_by_ids(ids)
      Product.where(id: ids)
    end
  end
end
