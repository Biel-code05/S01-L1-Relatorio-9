# Classe base
class Drink
  attr_reader :nome

  def initialize(nome, preco_base)
    @nome = nome
    self.preco_base = preco_base
  end

  def preco_base
    @preco_base
  end

  def preco_base=(valor)
    raise "Preço deve ser positivo!" if valor <= 0
    @preco_base = valor
  end

  def preco_final
    @preco_base
  end

  def to_s
    "Drink: #{@nome}, Preço Base: $#{@preco_base}"
  end
end

# Subclasse
class DrinkLenda < Drink
  def initialize(nome, preco_base, anos_desde_criacao)
    super(nome, preco_base)
    @anos_desde_criacao = anos_desde_criacao
  end

  def preco_final
    @preco_base + (5 * @anos_desde_criacao)
  end

  def to_s
    "Drink Lenda: #{@nome}, Preço Final: $#{preco_final}"
  end
end

# Main
puts "=== Cadastro de Drink ==="
print "Nome: "
nome = gets.chomp
print "Preço base: "
preco = gets.chomp.to_f
print "Anos desde criação (0 se for comum): "
anos = gets.chomp.to_i

drink = anos > 0 ? DrinkLenda.new(nome, preco, anos) : Drink.new(nome, preco)
puts drink
puts "Preço final: $#{drink.preco_final}"