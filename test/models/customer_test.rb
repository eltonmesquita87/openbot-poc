require "test_helper"

class CustomerTest < ActiveSupport::TestCase
  test "válido apenas com nome" do
    assert Customer.new(name: "Carla").valid?
  end

  test "nome é obrigatório" do
    customer = Customer.new(name: "")
    assert_not customer.valid?
    assert_includes customer.errors[:name], "é obrigatório"
  end

  test "telefone e e-mail são opcionais" do
    customer = Customer.new(name: "Carla", phone: nil, email: nil)
    assert customer.valid?
  end
end