# Dados de exemplo para conhecer o sistema: ruby bin/rails db:seed
# Cria uma conta de demonstração. Pode rodar mais de uma vez.

# Uma conta de demonstração não pode existir em produção.
return if Rails.env.production?

email = "demo@exemplo.com"

usuario = Usuario.find_by(email: email)

if usuario.nil?
  # A senha não fica no código: vem de SENHA_DEMO ou é sorteada.
  senha = ENV["SENHA_DEMO"].presence || SecureRandom.alphanumeric(12)
  usuario = Usuario.create!(email: email, password: senha)
  puts "Conta de demonstração: #{email} / #{senha}"
else
  puts "A conta #{email} já existe."
end

return if usuario.lancamentos.exists?

# [ categoria, tipo, descrição, dia do mês, valor ]
modelo = [
  [ "Salário", "entrada", "Salário", 5, "5200.00" ],
  [ "Trabalhos extras", "entrada", "Serviço avulso", 20, "650.00" ],
  [ "Moradia", "saida", "Aluguel", 10, "1600.00" ],
  [ "Mercado", "saida", "Compra do mês", 8, "780.40" ],
  [ "Mercado", "saida", "Feira", 22, "145.90" ],
  [ "Contas da casa", "saida", "Energia e água", 15, "312.75" ],
  [ "Transporte", "saida", "Combustível", 12, "280.00" ],
  [ "Lazer", "saida", "Cinema e jantar", 18, "190.00" ]
]

hoje = Date.current

Usuario.transaction do
  # Os últimos 6 meses, sem datas no futuro.
  6.times do |atras|
    mes = hoje.beginning_of_month.prev_month(atras)

    modelo.each do |nome, tipo, descricao, dia, valor|
      # O serviço avulso não acontece todo mês.
      next if descricao == "Serviço avulso" && atras.odd?

      categoria = usuario.categorias.find_or_create_by!(nome: nome, tipo: tipo)
      data = [ mes.change(day: dia), hoje ].min
      # Pequena variação para os gráficos não ficarem iguais.
      variacao = tipo == "saida" && descricao != "Aluguel" ? 1 + (atras % 3) * BigDecimal("0.07") : 1

      usuario.lancamentos.create!(categoria: categoria, descricao: descricao, data: data, valor: (BigDecimal(valor) * variacao).round(2))
    end
  end
end

puts "#{usuario.lancamentos.count} lançamentos de exemplo criados."
