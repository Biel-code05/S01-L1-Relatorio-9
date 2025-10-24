module Rastreavel
  def obter_localizacao(hora)
    "#{@nome} está na localização secreta às #{hora}."
  end
end

module Perigoso
  def calcular_risco
    rand(1..10)
  end
end

class Participante
  attr_reader :nome

  def initialize(nome)
    @nome = nome
  end
end

class Detetive < Participante
  include Rastreavel
end

class MestreDoCrime < Participante
  include Rastreavel
  include Perigoso
end

class Cenario
  def initialize
    @participantes = []
  end

  def adicionar(participante)
    @participantes << participante
  end

  def identificar_ameacas
    criminosos = @participantes.select { |p| p.respond_to?(:calcular_risco) }
    criminosos.each do |c|
      puts "#{c.nome} é perigoso! Nível de risco: #{c.calcular_risco}"
    end
  end

  def listar_rastreaveis(hora)
    rastreaveis = @participantes.select { |p| p.respond_to?(:obter_localizacao) }
    rastreaveis.each { |r| puts r.obter_localizacao(hora) }
  end
end

# Main
cenario = Cenario.new
cenario.adicionar(Detetive.new("Sherlock"))
cenario.adicionar(MestreDoCrime.new("Moriarty"))

print "Informe o horário atual: "
hora = gets.chomp

puts "\n=== Localizações ==="
cenario.listar_rastreaveis(hora)

puts "\n=== Ameaças Identificadas ==="
cenario.identificar_ameacas