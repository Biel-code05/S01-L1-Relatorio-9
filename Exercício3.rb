class MicroondasUnidade
  def aquecer_por
    puts "Zzzt... o microondas está aquecendo!"
  end
end

class DMail
  attr_reader :conteudo, :hora_envio

  def initialize(conteudo, hora_envio)
    @conteudo = conteudo
    @hora_envio = hora_envio
  end

  def to_s
    "[#{@hora_envio}] #{@conteudo}"
  end
end

class TelefoneDeMicroondas
  def initialize
    @unidade = MicroondasUnidade.new
    @dmails = []
  end

  def enviar_dmail
    print "Conteúdo do D-Mail: "
    conteudo = gets.chomp
    print "Hora de envio (ex: 10:30): "
    hora = gets.chomp

    @unidade.aquecer_por
    dmail = DMail.new(conteudo, hora)
    @dmails << dmail

    puts "D-Mail enviado!"
  end

  def listar_dmails(horario_corte)
    selecionados = @dmails.select { |d| d.hora_envio > horario_corte }
    puts "=== D-Mails após #{horario_corte} ==="
    selecionados.each { |d| puts d }
  end
end

# Main
telefone = TelefoneDeMicroondas.new
telefone.enviar_dmail
telefone.enviar_dmail
print "Filtrar D-Mails após (hora ex: 09:00): "
hora = gets.chomp
telefone.listar_dmails(hora)