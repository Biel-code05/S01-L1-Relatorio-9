class Musico
  attr_reader :nome, :instrumento

  def initialize(nome, instrumento)
    @nome = nome
    @instrumento = instrumento
  end

  def tocar_partitura(peca)
    raise NotImplementedError, "Este método deve ser implementado nas subclasses!"
  end

  def to_s
    "#{@nome} (#{@instrumento})"
  end
end

class Pianista < Musico
  def tocar_partitura(peca)
    "#{@nome} está tocando #{peca} lindamente ao piano."
  end
end

class Violinista < Musico
  def tocar_partitura(peca)
    "#{@nome} está executando #{peca} com o violino!"
  end
end

class Maestro
  def initialize
    @musicos = []
  end

  def adicionar_musico(musico)
    @musicos << musico
  end

  def iniciar_ensaio(peca)
    @musicos.each { |m| puts m.tocar_partitura(peca) }
  end

  def mudar_foco(estado)
    mensagens = @musicos.map { |m| "#{m.nome} agora está #{estado}!" }
    mensagens.each { |msg| puts msg }
  end
end

# Main
maestro = Maestro.new
maestro.adicionar_musico(Pianista.new("Kousei", "Piano"))
maestro.adicionar_musico(Violinista.new("Kaori", "Violino"))

print "Nome da peça a ser tocada: "
peca = gets.chomp
maestro.iniciar_ensaio(peca)

print "Novo estado dos músicos: "
estado = gets.chomp
maestro.mudar_foco(estado)